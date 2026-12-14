import 'dart:js_interop';

import 'package:flutter/widgets.dart';

@JS('portfolioStartup')
external _Cover? get _cover;

extension type _Cover(JSObject _) implements JSObject {
  external JSPromise<JSAny?> get done;
  external int get received;
  external void check(int painted);
}

Future<void>? waitForCover() {
  final cover = _cover;
  if (cover == null) return null;
  final binding = WidgetsBinding.instance;
  void fontsChanged() {
    // Multiple subsets can arrive in one batch. Only acknowledge the bytes
    // present at the notification, after Flutter has laid out the new glyphs.
    final received = cover.received;
    binding.addPostFrameCallback((_) => cover.check(received));
    binding.ensureVisualUpdate();
  }

  final fonts = PaintingBinding.instance.systemFonts;
  fonts.addListener(fontsChanged);
  binding.addPostFrameCallback((_) => cover.check(0));
  return cover.done.toDart.whenComplete(
    () => fonts.removeListener(fontsChanged),
  );
}
