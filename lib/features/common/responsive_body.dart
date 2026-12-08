import 'package:material_ui/material_ui.dart';

/// Limits the content width, so it looks good on a tablet too.
class ResponsiveBody extends StatelessWidget {
  /// Creates the wrapper.
  const ResponsiveBody({
    required this.child,
    this.maxWidth = 600,
    super.key,
  });

  /// Content of the screen.
  final Widget child;

  /// Maximum width of the content.
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: child,
      ),
    );
  }
}
