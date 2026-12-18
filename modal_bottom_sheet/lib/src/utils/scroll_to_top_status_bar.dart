import 'package:flutter/material.dart';

typedef StatusBarGestureDetectorCallback = void Function(BuildContext context);

/// Scrolls the sheet to the top when the status bar is tapped.
///
/// A layer of the sheet itself, not an `OverlayPortal`: on iOS the portal's
/// semantics node can wipe the accessibility tree (Flutter 3.47,
/// `AccessibilityBridge::GetOrCreateObject`), which leaves VoiceOver with an
/// empty app until a restart.
class StatusBarGestureDetector extends StatelessWidget {
  const StatusBarGestureDetector({
    super.key,
    required this.child,
    required this.onTap,
  });

  final Widget child;

  final StatusBarGestureDetectorCallback onTap;

  @override
  Widget build(BuildContext context) {
    final view = View.of(context);
    return Stack(
      fit: StackFit.passthrough,
      children: [
        child,
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          height: view.padding.top / view.devicePixelRatio,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => onTap(context),
            // iOS accessibility automatically adds scroll-to-top to the clock in the status bar
            excludeFromSemantics: true,
          ),
        ),
      ],
    );
  }
}
