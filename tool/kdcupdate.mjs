import fs from 'node:fs';
import path from 'node:path';
import http from 'node:http';
import os from 'node:os';
import { execSync, spawn } from 'node:child_process';
import { fileURLToPath } from 'node:url';

const __filename = fileURLToPath(import.meta.url);
const __dirname = path.dirname(__filename);
const projectRoot = path.resolve(__dirname, '..');
const manifestPath = path.join(__dirname, 'update_manifest.json');
const apkPath = path.join(projectRoot, 'kidscamp.apk');
const pubspecPath = path.join(projectRoot, 'pubspec.yaml');
const PORT = 4777;

function getLanIps() {
  const nets = os.networkInterfaces();
  const ips = [];
  for (const name of Object.keys(nets)) {
    for (const net of nets[name] || []) {
      if (net.family === 'IPv4' && !net.internal) {
        ips.push(net.address);
      }
    }
  }
  return ips;
}

function readManifest() {
  try {
    if (fs.existsSync(manifestPath)) {
      return JSON.parse(fs.readFileSync(manifestPath, 'utf8'));
    }
  } catch {}
  return {
    version: '1.0.0',
    buildNumber: 1,
    mandatory: false,
    hasNewApk: false,
    releaseNotes: 'KidsCamp shopping experience improvements & stability fixes.',
    apkUrl: '/kidscamp.apk',
    publishedAt: new Date().toISOString(),
  };
}

function writeManifest(m) {
  fs.writeFileSync(manifestPath, JSON.stringify(m, null, 2));
}

function bumpVersion(currentManifest, { notes, hasNewApk }) {
  const nextBuild = (Number(currentManifest.buildNumber) || 1) + 1;
  const nextVersion = `1.0.${nextBuild - 1}`;
  const updated = {
    version: nextVersion,
    buildNumber: nextBuild,
    mandatory: true,
    hasNewApk: Boolean(hasNewApk),
    releaseNotes:
      notes ||
      'New mandatory KidsCamp update with performance & security improvements. Your account, bag, and wishlist stay preserved.',
    apkUrl: '/kidscamp.apk',
    publishedAt: new Date().toISOString(),
  };
  writeManifest(updated);
  return updated;
}

function updatePubspecVersion(version, buildNumber) {
  const raw = fs.readFileSync(pubspecPath, 'utf8');
  const updated = raw.replace(
    /^version:\s*.*$/m,
    `version: ${version}+${buildNumber}`,
  );
  fs.writeFileSync(pubspecPath, updated);
}

function setupAdbReverse() {
  try {
    const out = execSync('adb devices', { encoding: 'utf8', stdio: ['ignore', 'pipe', 'ignore'] });
    const lines = out
      .split(/\r?\n/)
      .map((l) => l.trim())
      .filter((l) => l && !l.startsWith('List of devices') && l.endsWith('device'));
    if (lines.length > 0) {
      execSync(`adb reverse tcp:${PORT} tcp:${PORT}`, { stdio: 'ignore' });
      return `Active (${lines.length} device${lines.length > 1 ? 's' : ''})`;
    }
  } catch {}
  return 'No USB device detected (emulator uses 10.0.2.2, Chrome/iOS use localhost)';
}

function httpRequest(method, urlPath, body) {
  return new Promise((resolve, reject) => {
    const payload = body ? JSON.stringify(body) : null;
    const req = http.request(
      {
        hostname: '127.0.0.1',
        port: PORT,
        path: urlPath,
        method,
        timeout: 1500,
        headers: payload
          ? {
              'Content-Type': 'application/json',
              'Content-Length': Buffer.byteLength(payload),
            }
          : {},
      },
      (res) => {
        let data = '';
        res.on('data', (chunk) => (data += chunk));
        res.on('end', () => resolve({ status: res.statusCode, body: data }));
      },
    );
    req.on('error', reject);
    req.on('timeout', () => {
      req.destroy(new Error('timeout'));
    });
    if (payload) req.write(payload);
    req.end();
  });
}

function runServer() {
  const server = http.createServer((req, res) => {
    res.setHeader('Access-Control-Allow-Origin', '*');
    res.setHeader('Access-Control-Allow-Methods', 'GET, POST, OPTIONS');
    res.setHeader('Access-Control-Allow-Headers', 'Content-Type');

    if (req.method === 'OPTIONS') {
      res.writeHead(204);
      res.end();
      return;
    }

    const urlPath = (req.url || '/').split('?')[0];

    if (req.method === 'GET' && urlPath === '/api/update.json') {
      const m = readManifest();
      res.writeHead(200, {
        'Content-Type': 'application/json',
        'Cache-Control': 'no-store',
      });
      res.end(JSON.stringify(m));
      return;
    }

    if (req.method === 'GET' && urlPath === '/kidscamp.apk') {
      if (!fs.existsSync(apkPath)) {
        res.writeHead(404, { 'Content-Type': 'text/plain' });
        res.end('kidscamp.apk not found');
        return;
      }
      const stat = fs.statSync(apkPath);
      res.writeHead(200, {
        'Content-Type': 'application/vnd.android.package-archive',
        'Content-Length': stat.size,
        'Content-Disposition': 'attachment; filename="kidscamp.apk"',
      });
      fs.createReadStream(apkPath).pipe(res);
      return;
    }

    if (req.method === 'POST' && urlPath === '/api/trigger-update') {
      let body = '';
      req.on('data', (c) => (body += c));
      req.on('end', () => {
        let parsed = {};
        try {
          parsed = body ? JSON.parse(body) : {};
        } catch {}
        const current = readManifest();
        const updated = bumpVersion(current, {
          notes: parsed.notes,
          hasNewApk: parsed.hasNewApk,
        });
        res.writeHead(200, { 'Content-Type': 'application/json' });
        res.end(JSON.stringify(updated));
      });
      return;
    }

    if (req.method === 'POST' && urlPath === '/api/shutdown') {
      res.writeHead(200, { 'Content-Type': 'application/json' });
      res.end(JSON.stringify({ stopped: true }));
      setTimeout(() => server.close(() => process.exit(0)), 100);
      return;
    }

    res.writeHead(404, { 'Content-Type': 'text/plain' });
    res.end('KidsCamp Update Server');
  });

  server.listen(PORT, '0.0.0.0', () => {
    // Ready
  });
}

async function waitForServer(timeoutMs = 3000) {
  const start = Date.now();
  while (Date.now() - start < timeoutMs) {
    try {
      const res = await httpRequest('GET', '/api/update.json');
      if (res.status === 200) return true;
    } catch {}
    await new Promise((r) => setTimeout(r, 150));
  }
  return false;
}

async function main() {
  const args = process.argv.slice(2);

  if (args.includes('--serve')) {
    runServer();
    return;
  }

  if (args.includes('--stop')) {
    try {
      await httpRequest('POST', '/api/shutdown');
      console.log('[kdcupdate] Update server stopped.');
    } catch {
      console.log('[kdcupdate] Update server is not running.');
    }
    return;
  }

  if (args.includes('--reset')) {
    const reset = {
      version: '1.0.0',
      buildNumber: 1,
      mandatory: false,
      hasNewApk: false,
      releaseNotes: 'Up to date.',
      apkUrl: '/kidscamp.apk',
      publishedAt: new Date().toISOString(),
    };
    writeManifest(reset);
    console.log('[kdcupdate] Update manifest reset to v1.0.0+1 (mandatory: false).');
    return;
  }

  if (args.includes('--status')) {
    const m = readManifest();
    let running = false;
    try {
      const r = await httpRequest('GET', '/api/update.json');
      running = r.status === 200;
    } catch {}
    console.log('[kdcupdate] Server running:', running);
    console.log('[kdcupdate] Manifest:', JSON.stringify(m, null, 2));
    console.log('[kdcupdate] LAN IPs:', getLanIps().map((ip) => `http://${ip}:${PORT}`).join(', ') || 'none');
    return;
  }

  let notes = null;
  const notesIdx = args.indexOf('--notes');
  if (notesIdx !== -1 && args[notesIdx + 1]) {
    notes = args[notesIdx + 1];
  }

  const shouldBuildApk = args.includes('--build');
  let manifest;

  if (shouldBuildApk) {
    const prev = readManifest();
    manifest = bumpVersion(prev, { notes, hasNewApk: true });
    updatePubspecVersion(manifest.version, manifest.buildNumber);
    console.log(`[kdcupdate] Building APK for v${manifest.version}+${manifest.buildNumber}...`);
    execSync(
      'flutter build apk --release --target-platform android-arm64 --obfuscate --split-debug-info=build/app/outputs/symbols',
      { cwd: projectRoot, stdio: 'inherit' },
    );
    const builtApk = path.join(projectRoot, 'build', 'app', 'outputs', 'flutter-apk', 'app-release.apk');
    if (fs.existsSync(builtApk)) {
      fs.copyFileSync(builtApk, apkPath);
      fs.unlinkSync(builtApk);
    }
  }

  let serverAlreadyUp = false;
  try {
    const r = await httpRequest('GET', '/api/update.json');
    serverAlreadyUp = r.status === 200;
  } catch {}

  if (serverAlreadyUp) {
    if (!shouldBuildApk) {
      const res = await httpRequest('POST', '/api/trigger-update', {
        notes,
        hasNewApk: false,
      });
      manifest = JSON.parse(res.body);
    }
  } else {
    if (!shouldBuildApk) {
      manifest = bumpVersion(readManifest(), { notes, hasNewApk: false });
    }
    const child = spawn(process.execPath, [__filename, '--serve'], {
      cwd: projectRoot,
      detached: true,
      windowsHide: true,
      stdio: 'ignore',
    });
    child.unref();
    const ok = await waitForServer();
    if (!ok) {
      console.error('[kdcupdate] Failed to start update server on port', PORT);
      process.exit(1);
    }
  }

  const adbStatus = setupAdbReverse();
  const lanUrls = getLanIps().map((ip) => `http://${ip}:${PORT}`);

  console.log('');
  console.log('====================================================');
  console.log('  KidsCamp Mandatory Update Published!');
  console.log(`  Version      : v${manifest.version} (Build ${manifest.buildNumber})`);
  console.log(`  Mandatory    : ${manifest.mandatory}`);
  console.log(`  APK Rebuild  : ${manifest.hasNewApk ? 'Yes (kidscamp.apk updated)' : 'Instant OTA update'}`);
  console.log(`  Local Server : http://127.0.0.1:${PORT}`);
  if (lanUrls.length > 0) {
    console.log(`  LAN Server   : ${lanUrls.join(', ')}`);
  }
  console.log(`  Android ADB  : ${adbStatus}`);
  console.log('====================================================');
  console.log('The mandatory update popup will appear automatically in the KidsCamp app.');
}

main().catch((err) => {
  console.error('[kdcupdate] Error:', err.message);
  process.exit(1);
});
