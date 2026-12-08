import 'package:lab_01/core/theme/app_theme.dart';
import 'package:material_ui/material_ui.dart';

/// Common frame for the login and registration screens.
class AuthLayout extends StatelessWidget {
  /// Creates the frame with a title, a subtitle and the form [children].
  const AuthLayout({
    required this.title,
    required this.subtitle,
    required this.children,
    super.key,
  });

  /// Big heading.
  final String title;

  /// Text under the heading.
  final String subtitle;

  /// Form and buttons.
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(AppSpacing.large),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: AppSpacing.medium,
                children: <Widget>[
                  Icon(
                    Icons.pets,
                    size: 64,
                    color: theme.colorScheme.primary,
                  ),
                  Text(
                    title,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.headlineMedium,
                  ),
                  Text(subtitle, textAlign: TextAlign.center),
                  ...children,
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
