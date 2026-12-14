import 'package:flutter/widgets.dart';

/// Lay out the real content while the web cover is up. This lets CanvasKit
/// discover missing glyphs without consuming the entry animation delays.
class Startup extends StatelessWidget {
  const Startup({super.key, required this.loading, required this.child});

  final Future<void> loading;
  final Widget child;

  static bool isReady(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<_Ready>()?.ready ?? true;

  @override
  Widget build(BuildContext context) => FutureBuilder<void>(
    future: loading,
    builder: (context, snapshot) => _Ready(
      ready: snapshot.connectionState == ConnectionState.done,
      child: child,
    ),
  );
}

class _Ready extends InheritedWidget {
  const _Ready({required this.ready, required super.child});

  final bool ready;

  @override
  bool updateShouldNotify(_Ready oldWidget) => oldWidget.ready != ready;
}
