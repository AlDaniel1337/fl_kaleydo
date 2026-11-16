import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:material_ui/material_ui.dart';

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
  ScrollController? _internalController;

  ScrollController get _effectiveController {
    if (widget.controller != null) return widget.controller!;
    return _internalController ??= ScrollController();
  }

  @override
  void dispose() {
    _internalController?.dispose();
    super.dispose();
  }

  /// Verifica que el ScrollController esté correctamente adjunto a un widget desplazable.
  /// Lanza un error en modo debug si no es así.
  void _verifyControllerAttachment() {
    // kDebugMode asegura que esta revisión NUNCA se ejecute en la app compilada (release)
    if (!kDebugMode || !widget.showScrollbar) return;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      if (!_effectiveController.hasClients) {
        final usingExternal = widget.controller != null;
        throw FlutterError.fromParts([
          ErrorSummary('ScrollWrapper: El ScrollController no está conectado a ningún widget desplazable.'),
          ErrorDescription(
            usingExternal
                ? 'Pasaste un "controller" externo a ScrollWrapper, pero olvidaste pasárselo también al ListView/GridView hijo.'
                : 'No pasaste un "controller" a ScrollWrapper, pero el hijo (ListView/GridView) no tiene "primary: true" para tomar el controlador interno.',
          ),
          ErrorHint(
            usingExternal
                ? 'Solución: Agrega "controller: tuController" en tu ListView o GridView.'
                : 'Solución: Agrega "primary: true" en tu ListView/GridView, o pasa el mismo ScrollController a ambos.',
          ),
        ]);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    _verifyControllerAttachment();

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