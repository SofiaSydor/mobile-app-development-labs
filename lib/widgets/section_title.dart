import 'package:material_ui/material_ui.dart';

/// Heading of a block of content.
class SectionTitle extends StatelessWidget {
  /// Creates the heading.
  const SectionTitle(this.title, {super.key});

  /// Text of the heading.
  final String title;

  @override
  Widget build(BuildContext context) {
    return Text(title, style: Theme.of(context).textTheme.titleLarge);
  }
}
