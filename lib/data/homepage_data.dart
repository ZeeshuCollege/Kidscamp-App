import '../domain/models/homepage_node.dart';

const List<HomepageNode> homepageSections = <HomepageNode>[
  HomepageContainer(
    paddingLeft: 50,
    paddingRight: 50,
    paddingTop: 0,
    paddingBottom: 0,
    children: <HomepageNode>[
      HomepageBanner(
        src: 'https://assets.myntassets.com/assets/images/2026/DECEMBER/4/25f5739b3d0a4ca1a4e25719807952a2.jpg',
        targetCategory: 'men',
        ratio: '960*504',
      ),
      HomepageBanner(
        src: 'https://assets.myntassets.com/assets/images/2026/DECEMBER/4/18fb11887f2c47fb80df29c14caf9588.jpg',
        targetCategory: 'women',
        ratio: '960*504',
      ),
    ],
  ),
  HomepageContainer(
    paddingLeft: 50,
    paddingRight: 50,
    paddingTop: 0,
    paddingBottom: 0,
    children: <HomepageNode>[
      HomepageBanner(
        src: 'https://assets.myntassets.com/assets/images/2026/DECEMBER/3/e289350fdca147809efe81a1c24dc897.jpg',
        targetCategory: 'beauty',
        ratio: '327*100',
      ),
      HomepageBanner(
        src: 'https://assets.myntassets.com/assets/images/2026/DECEMBER/3/babc0669477f4d66b0d254fc7c8a4638.jpg',
        targetCategory: 'men',
        ratio: '327*100',
      ),
      HomepageBanner(
        src: 'https://assets.myntassets.com/assets/images/2026/DECEMBER/3/1296f26c783e4448bbbc6b0cbce91c9f.jpg',
        targetCategory: 'men',
        ratio: '327*100',
      ),
    ],
  ),
  HomepageContainer(
    paddingLeft: 50,
    paddingRight: 50,
    paddingTop: 0,
    paddingBottom: 0,
    children: <HomepageNode>[
      HomepageBanner(
        src: 'https://assets.myntassets.com/assets/images/2026/DECEMBER/3/b777303ae269476994831a6bbc0bc671.gif',
        targetCategory: 'women',
        ratio: '980*100',
      ),
    ],
  ),
  HomepageContainer(
    paddingLeft: 50,
    paddingRight: 50,
    paddingTop: 0,
    paddingBottom: 4,
    children: <HomepageNode>[
      HomepageContainer(
        paddingLeft: 50,
        paddingRight: 50,
        paddingTop: 0,
        paddingBottom: 0,
        children: <HomepageNode>[
          HomepageBanner(
            src: 'https://assets.myntassets.com/assets/images/2026/DECEMBER/3/258f64e235de4136b889b6a16ee884a6.jpg',
            targetCategory: 'women',
            ratio: '1920*200',
          ),
        ],
      ),
    ],
  ),
  HomepageCarousel(
    slides: <HomepageContainer>[
      HomepageContainer(
        paddingLeft: 30,
        paddingRight: 30,
        paddingTop: 0,
        paddingBottom: 0,
        children: <HomepageNode>[
          HomepageBanner(
            src: 'https://assets.myntassets.com/assets/images/2026/DECEMBER/1/ce2d04ee72ff491b9e1ecf15d83560a9.png',
            targetCategory: 'genz',
            ratio: '785*1030',
          ),
          HomepageBanner(
            src: 'https://assets.myntassets.com/assets/images/2026/DECEMBER/1/0b9e760874be4bf8a97eb04f6d2f5a53.png',
            targetCategory: 'men',
            ratio: '785*1030',
          ),
          HomepageBanner(
            src: 'https://assets.myntassets.com/assets/images/2026/DECEMBER/1/d6b1959c75674d57bca6691edee370c5.png',
            targetCategory: 'men',
            ratio: '785*1030',
          ),
          HomepageBanner(
            src: 'https://assets.myntassets.com/assets/images/2026/DECEMBER/1/22fcc069ad1b42748574966171da58ee.png',
            targetCategory: 'men',
            ratio: '785*1030',
          ),
          HomepageBanner(
            src: 'https://assets.myntassets.com/assets/images/2026/DECEMBER/1/b05cab3c7ef7469c9fb6c4d6ee75c513.png',
            targetCategory: 'women',
            ratio: '785*1030',
          ),
          HomepageBanner(
            src: 'https://assets.myntassets.com/assets/images/2026/DECEMBER/1/e7fff48d55b04ae6b4b3f02e69a8a6aa.png',
            targetCategory: 'men',
            ratio: '785*1030',
          ),
        ],
      ),
      HomepageContainer(
        paddingLeft: 30,
        paddingRight: 30,
        paddingTop: 0,
        paddingBottom: 0,
        children: <HomepageNode>[
          HomepageBanner(
            src: 'https://assets.myntassets.com/assets/images/2026/DECEMBER/1/682311b0c38646ae8fb26c1348d17282.png',
            targetCategory: 'men',
            ratio: '785*1030',
          ),
          HomepageBanner(
            src: 'https://assets.myntassets.com/assets/images/2026/DECEMBER/1/29a339d78a8c4b07b6135574267a80e3.png',
            targetCategory: 'genz',
            ratio: '785*1030',
          ),
          HomepageBanner(
            src: 'https://assets.myntassets.com/assets/images/2026/DECEMBER/2/7300edec79944401adbea85294f2b9e6.png',
            targetCategory: 'kids',
            ratio: '785*1030',
          ),
          HomepageBanner(
            src: 'https://assets.myntassets.com/assets/images/2026/DECEMBER/1/5cb5151a239f4e43a0fe777f7c198cbe.png',
            targetCategory: 'women',
            ratio: '785*1030',
          ),
          HomepageBanner(
            src: 'https://assets.myntassets.com/assets/images/2026/DECEMBER/1/30d1d54e834f46839a4405778d75370a.png',
            targetCategory: 'genz',
            ratio: '785*1030',
          ),
          HomepageBanner(
            src: 'https://assets.myntassets.com/assets/images/2026/DECEMBER/1/fab2b14df66d454dbe344ec6701514b6.png',
            targetCategory: 'genz',
            ratio: '785*1030',
          ),
        ],
      ),
      HomepageContainer(
        paddingLeft: 30,
        paddingRight: 30,
        paddingTop: 0,
        paddingBottom: 0,
        children: <HomepageNode>[
          HomepageBanner(
            src: 'https://assets.myntassets.com/assets/images/2026/DECEMBER/3/1f324fb761304bb3b5cc832dba9666b0.png',
            targetCategory: 'women',
            ratio: '785*1030',
          ),
          HomepageBanner(
            src: 'https://assets.myntassets.com/assets/images/2026/DECEMBER/3/6d39138dba6e48e78fa238ea1d436e05.png',
            targetCategory: 'men',
            ratio: '785*1030',
          ),
          HomepageBanner(
            src: 'https://assets.myntassets.com/assets/images/2026/DECEMBER/2/c0ea4aace0224df9b12bd6daca1f9210.png',
            targetCategory: 'home',
            ratio: '785*1030',
          ),
          HomepageBanner(
            src: 'https://assets.myntassets.com/assets/images/2026/DECEMBER/2/519261f8d1414221a722133ef315aed0.png',
            targetCategory: 'home',
            ratio: '785*1030',
          ),
          HomepageBanner(
            src: 'https://assets.myntassets.com/assets/images/2026/DECEMBER/2/97526317baf34f6fb2cdfb8ad34d4196.png',
            targetCategory: 'home',
            ratio: '785*1030',
          ),
          HomepageBanner(
            src: 'https://assets.myntassets.com/assets/images/2026/DECEMBER/1/7eff6d9926df43378873017c95ab1ea6.png',
            targetCategory: 'men',
            ratio: '785*1030',
          ),
        ],
      ),
      HomepageContainer(
        paddingLeft: 30,
        paddingRight: 30,
        paddingTop: 0,
        paddingBottom: 0,
        children: <HomepageNode>[
          HomepageBanner(
            src: 'https://assets.myntassets.com/assets/images/2026/DECEMBER/1/83c0109a95754d1993c17aa8212437d9.png',
            targetCategory: 'beauty',
            ratio: '785*1030',
          ),
          HomepageBanner(
            src: 'https://assets.myntassets.com/assets/images/2026/DECEMBER/1/554f3b2f74924de08e7d64f2251c86da.png',
            targetCategory: 'genz',
            ratio: '785*1030',
          ),
          HomepageBanner(
            src: 'https://assets.myntassets.com/assets/images/2026/DECEMBER/1/3f11e8fae0b24c8d9c65d77e8766b89f.png',
            targetCategory: 'women',
            ratio: '785*1030',
          ),
          HomepageBanner(
            src: 'https://assets.myntassets.com/assets/images/2026/DECEMBER/2/2e58f4f922d34b53aea80a44ba0cd7a0.png',
            targetCategory: 'men',
            ratio: '785*1030',
          ),
          HomepageBanner(
            src: 'https://assets.myntassets.com/assets/images/2026/DECEMBER/1/823e0f0bca7b4023ac34ea472c92b2ff.png',
            targetCategory: 'women',
            ratio: '785*1030',
          ),
          HomepageBanner(
            src: 'https://assets.myntassets.com/assets/images/2026/DECEMBER/1/0397575188db45bebe25ceac2b422774.png',
            targetCategory: 'women',
            ratio: '785*1030',
          ),
        ],
      ),
    ],
  ),
  HomepageContainer(
    paddingLeft: 50,
    paddingRight: 50,
    paddingTop: 0,
    paddingBottom: 0,
    children: <HomepageNode>[
      HomepageBanner(
        src: 'https://assets.myntassets.com/assets/images/2026/DECEMBER/3/e78812ed4c0d4c9bbddb760b18f4bd28.jpg',
        targetCategory: 'women',
        ratio: '1920*150',
      ),
    ],
  ),
  HomepageContainer(
    paddingLeft: 50,
    paddingRight: 50,
    paddingTop: 0,
    paddingBottom: 0,
    children: <HomepageNode>[
      HomepageBanner(
        src: 'https://assets.myntassets.com/assets/images/2026/DECEMBER/3/d3635384605f4763895001b1c6580df4.jpg',
        targetCategory: 'women',
        ratio: '320*418',
      ),
      HomepageBanner(
        src: 'https://assets.myntassets.com/assets/images/2026/DECEMBER/3/2bc58b1b65174043abc670a4ee03a33b.jpg',
        targetCategory: 'men',
        ratio: '320*418',
      ),
      HomepageBanner(
        src: 'https://assets.myntassets.com/assets/images/2026/DECEMBER/3/eaeb77dc04ab4afc9174e63710c332a4.jpg',
        targetCategory: 'men',
        ratio: '320*418',
      ),
      HomepageBanner(
        src: 'https://assets.myntassets.com/assets/images/2026/DECEMBER/3/11abf14e444545b186cd33caaa9da161.jpg',
        targetCategory: 'genz',
        ratio: '320*418',
      ),
      HomepageBanner(
        src: 'https://assets.myntassets.com/assets/images/2026/DECEMBER/3/fddedc5441844066856a239455cfaf33.jpg',
        targetCategory: 'genz',
        ratio: '320*418',
      ),
      HomepageBanner(
        src: 'https://assets.myntassets.com/assets/images/2026/DECEMBER/3/7a7ceb3d766f4229a8f10a20f13f9f5b.jpg',
        targetCategory: 'genz',
        ratio: '320*418',
      ),
    ],
  ),
  HomepageContainer(
    paddingLeft: 50,
    paddingRight: 50,
    paddingTop: 0,
    paddingBottom: 0,
    children: <HomepageNode>[
      HomepageBanner(
        src: 'https://assets.myntassets.com/assets/images/2026/DECEMBER/3/761a6f1e2ac54082a2ed609e9b9e975e.jpg',
        targetCategory: 'women',
        ratio: '320*418',
      ),
      HomepageBanner(
        src: 'https://assets.myntassets.com/assets/images/2026/DECEMBER/3/a522bb7999ce4cfcaf66b70f8458dbf6.jpg',
        targetCategory: 'men',
        ratio: '320*418',
      ),
      HomepageBanner(
        src: 'https://assets.myntassets.com/assets/images/2026/DECEMBER/3/78e6ed106f274a4281d3b615096597c3.jpg',
        targetCategory: 'women',
        ratio: '320*418',
      ),
      HomepageBanner(
        src: 'https://assets.myntassets.com/assets/images/2026/DECEMBER/3/dd4fef4a77644c6a80f505d00af89d70.jpg',
        targetCategory: 'women',
        ratio: '320*418',
      ),
      HomepageBanner(
        src: 'https://assets.myntassets.com/assets/images/2026/DECEMBER/3/499131eb8b2f432e8375ee0a67e7bc6e.jpg',
        targetCategory: 'beauty',
        ratio: '320*418',
      ),
      HomepageBanner(
        src: 'https://assets.myntassets.com/assets/images/2026/DECEMBER/3/b24753c70d7d4f68896490dfd2138908.jpg',
        targetCategory: 'beauty',
        ratio: '320*418',
      ),
    ],
  ),
  HomepageContainer(
    paddingLeft: 50,
    paddingRight: 50,
    paddingTop: 0,
    paddingBottom: 0,
    children: <HomepageNode>[
      HomepageBanner(
        src: 'https://assets.myntassets.com/assets/images/2026/DECEMBER/3/f44ba277d4294823a24a3f7fa1f4e9ad.jpg',
        targetCategory: 'kids',
        ratio: '320*418',
      ),
      HomepageBanner(
        src: 'https://assets.myntassets.com/assets/images/2026/DECEMBER/3/ff6f44afa5ed48808dfca3c627f095fd.jpg',
        targetCategory: 'men',
        ratio: '320*418',
      ),
      HomepageBanner(
        src: 'https://assets.myntassets.com/assets/images/2026/DECEMBER/3/cd09e3efe99f4b82932314efb5415584.jpg',
        targetCategory: 'women',
        ratio: '320*418',
      ),
      HomepageBanner(
        src: 'https://assets.myntassets.com/assets/images/2026/DECEMBER/3/5898a41b64704189989bc227a524d83e.jpg',
        targetCategory: 'men',
        ratio: '320*418',
      ),
      HomepageBanner(
        src: 'https://assets.myntassets.com/assets/images/2026/DECEMBER/3/6fa730ac39c647c393e2084d7b4d4cfa.jpg',
        targetCategory: 'men',
        ratio: '320*418',
      ),
      HomepageBanner(
        src: 'https://assets.myntassets.com/assets/images/2026/DECEMBER/3/599dc3a93a2c463b9ec2f50cfbb6ac18.jpg',
        targetCategory: 'men',
        ratio: '320*418',
      ),
    ],
  ),
  HomepageContainer(
    paddingLeft: 50,
    paddingRight: 50,
    paddingTop: 0,
    paddingBottom: 0,
    children: <HomepageNode>[
      HomepageBanner(
        src: 'https://assets.myntassets.com/assets/images/2026/DECEMBER/3/46ffd6ba76724c71a3697e64a1db637a.jpg',
        targetCategory: 'home',
        ratio: '320*418',
      ),
      HomepageBanner(
        src: 'https://assets.myntassets.com/assets/images/2026/DECEMBER/3/c72a35beb41b4dd1b1658333814c2f6c.jpg',
        targetCategory: 'women',
        ratio: '320*418',
      ),
      HomepageBanner(
        src: 'https://assets.myntassets.com/assets/images/2026/DECEMBER/3/0a708c77a6744b7283be847ea2ab57c5.jpg',
        targetCategory: 'women',
        ratio: '320*418',
      ),
      HomepageBanner(
        src: 'https://assets.myntassets.com/assets/images/2026/DECEMBER/3/f9db69233c4f4f14aeb7942d7918bf0f.jpg',
        targetCategory: 'women',
        ratio: '320*418',
      ),
      HomepageBanner(
        src: 'https://assets.myntassets.com/assets/images/2026/DECEMBER/3/4029a78f5ddf4278983bd3f6abbada65.jpg',
        targetCategory: 'women',
        ratio: '320*418',
      ),
      HomepageBanner(
        src: 'https://assets.myntassets.com/assets/images/2026/DECEMBER/3/0ebe64a2857b4f71b8cc22ced453f045.jpg',
        targetCategory: 'men',
        ratio: '320*418',
      ),
    ],
  ),
  HomepageContainer(
    paddingLeft: 50,
    paddingRight: 50,
    paddingTop: 0,
    paddingBottom: 0,
    children: <HomepageNode>[
      HomepageBanner(
        src: 'https://assets.myntassets.com/assets/images/2026/DECEMBER/3/c2af97fbf0f844c7a3878e84eb0bd344.jpg',
        targetCategory: 'women',
        ratio: '320*418',
      ),
      HomepageBanner(
        src: 'https://assets.myntassets.com/assets/images/2026/DECEMBER/3/94f74c02e0ca463d8de5db2602acbaf4.jpg',
        targetCategory: 'women',
        ratio: '320*418',
      ),
      HomepageBanner(
        src: 'https://assets.myntassets.com/assets/images/2026/DECEMBER/3/48995f0a05e943c8a4ca0a6962ead12e.jpg',
        targetCategory: 'men',
        ratio: '320*418',
      ),
      HomepageBanner(
        src: 'https://assets.myntassets.com/assets/images/2026/DECEMBER/3/85c3083181c6477994e08236e7d3448e.jpg',
        targetCategory: 'women',
        ratio: '320*418',
      ),
      HomepageBanner(
        src: 'https://assets.myntassets.com/assets/images/2026/DECEMBER/3/1bc826545d294a62a4c7cb3b08c21603.jpg',
        targetCategory: 'women',
        ratio: '320*418',
      ),
      HomepageBanner(
        src: 'https://assets.myntassets.com/assets/images/2026/DECEMBER/3/49e45a372d6f47ee8971ad6129e50037.jpg',
        targetCategory: 'genz',
        ratio: '320*418',
      ),
    ],
  ),
  HomepageContainer(
    paddingLeft: 50,
    paddingRight: 50,
    paddingTop: 0,
    paddingBottom: 0,
    children: <HomepageNode>[
      HomepageBanner(
        src: 'https://assets.myntassets.com/assets/images/2026/DECEMBER/3/523e2cbbd286468cbe0a851e0e183df0.jpg',
        targetCategory: 'home',
        ratio: '384*418',
      ),
      HomepageBanner(
        src: 'https://assets.myntassets.com/assets/images/2026/DECEMBER/3/d2e52103ef244fe6be0abc95efbd147c.jpg',
        targetCategory: 'home',
        ratio: '384*418',
      ),
      HomepageBanner(
        src: 'https://assets.myntassets.com/assets/images/2026/DECEMBER/3/8fee819e25cf4baa93db025623b8b920.jpg',
        targetCategory: 'home',
        ratio: '384*418',
      ),
      HomepageBanner(
        src: 'https://assets.myntassets.com/assets/images/2026/DECEMBER/3/488165d0ef4a4f2b9f347c5d413a83a3.jpg',
        targetCategory: 'women',
        ratio: '384*418',
      ),
      HomepageBanner(
        src: 'https://assets.myntassets.com/assets/images/2026/DECEMBER/3/c791f2d319b24b1f8b42b57ca23696d1.jpg',
        targetCategory: 'women',
        ratio: '384*418',
      ),
    ],
  ),
  HomepageContainer(
    paddingLeft: 50,
    paddingRight: 50,
    paddingTop: 0,
    paddingBottom: 0,
    children: <HomepageNode>[
      HomepageBanner(
        src: 'https://assets.myntassets.com/assets/images/2026/DECEMBER/3/b8a2a615b5024403a041f5b034be3a23.jpg',
        targetCategory: 'women',
        ratio: '1920*350',
      ),
    ],
  ),
];
