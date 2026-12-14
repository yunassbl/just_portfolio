import 'package:flutter/material.dart';
import 'package:just_portfolio/app/app.dart';
import 'package:just_portfolio/app/startup.dart';
import 'package:just_portfolio/app/startup_stub.dart'
    if (dart.library.js_interop) 'package:just_portfolio/app/startup_web.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  final loading = waitForCover();
  const app = AppBrandSite();
  runApp(loading == null ? app : Startup(loading: loading, child: app));
}
