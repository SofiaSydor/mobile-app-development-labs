import 'package:lab_01/core/theme/app_theme.dart';
import 'package:material_ui/material_ui.dart';

/// Places [children] in several columns, depending on the free width.
class ResponsiveWrap extends StatelessWidget {
  /// Creates the layout.
  const ResponsiveWrap({
    required this.children,
    this.minItemWidth = 280,
    super.key,
  });

  /// Elements to place.
  final List<Widget> children;

  /// Minimal width of one element.
  final double minItemWidth;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        const double gap = AppSpacing.medium;
        final int fit = ((constraints.maxWidth + gap) / (minItemWidth + gap))
            .floor();
        final int columns = fit < 1 ? 1 : fit;
        final double itemWidth =
            (constraints.maxWidth - gap * (columns - 1)) / columns;
        return Wrap(
          spacing: gap,
          runSpacing: gap,
          children: <Widget>[
            for (final Widget child in children)
              SizedBox(width: itemWidth, child: child),
          ],
        );
      },
    );
  }
}
