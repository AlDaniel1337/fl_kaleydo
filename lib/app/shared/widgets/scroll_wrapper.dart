import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

class ScrollWrapper extends StatefulWidget {
  const ScrollWrapper({
    super.key,
    required this.child,
    this.showScrollbar = true,
    this.controller,
    this.scrollbarThickness = 6.0,
    this.scrollbarRadius = const Radius.circular(8),
  });

  final Widget child;
  final bool showScrollbar;
  final ScrollController? controller;
  final double scrollbarThickness;
  final Radius scrollbarRadius;

  @override
  State<ScrollWrapper> createState() => _ScrollWrapperState();
}

class _ScrollWrapperState extends State<ScrollWrapper> {
  late final ScrollController _internalController;

  ScrollController get _effectiveController =>
      widget.controller ?? _internalController;

  @override
  void initState() {
    super.initState();
    _internalController = ScrollController();
  }

  @override
  void dispose() {
    _internalController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Widget content = ScrollConfiguration(
      behavior: ScrollConfiguration.of(context).copyWith(
        dragDevices: {
          PointerDeviceKind.touch,
          PointerDeviceKind.mouse,
          PointerDeviceKind.trackpad,
        },
        // Aplica AlwaysScrollableScrollPhysics automáticamente a todos los hijos
        physics: const AlwaysScrollableScrollPhysics(
          parent: BouncingScrollPhysics(),
        ),
      ),
      child: widget.child,
    );

    if (widget.showScrollbar) {
      content = Scrollbar(
        controller: _effectiveController,
        thumbVisibility: true,
        interactive: true,
        thickness: widget.scrollbarThickness,
        radius: widget.scrollbarRadius,
        child: content,
      );
    }

    // Inyecta el controlador al GridView/ListView hijo automáticamente
    return PrimaryScrollController(
      controller: _effectiveController,
      child: content,
    );
  }
}