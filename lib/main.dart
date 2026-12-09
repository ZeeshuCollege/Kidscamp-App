import 'package:flutter/material.dart';
import 'app.dart';
import 'state/kidscamp_store.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final store = KidsCampStore();
  await store.hydrate();
  runApp(KidsCampApp(store: store));
}
