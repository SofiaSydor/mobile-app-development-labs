import 'package:lab_01/app_routes.dart';
import 'package:lab_01/widgets/app_text_field.dart';
import 'package:lab_01/widgets/auth_layout.dart';
import 'package:lab_01/widgets/primary_button.dart';
import 'package:material_ui/material_ui.dart';

/// Login screen (static, no real authorization).
class LoginScreen extends StatelessWidget {
  /// Creates the screen.
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AuthLayout(
      title: 'CatFeeder',
      subtitle: 'Увійдіть до свого акаунта',
      children: <Widget>[
        const AppTextField(
          label: 'Електронна пошта',
          icon: Icons.email_outlined,
          keyboardType: TextInputType.emailAddress,
        ),
        const AppTextField(
          label: 'Пароль',
          icon: Icons.lock_outline,
          obscureText: true,
        ),
        PrimaryButton(
          label: 'Увійти',
          onPressed: () => AppRoutes.replaceAll(context, AppRoutes.dashboard),
        ),
        TextButton(
          onPressed: () =>
              Navigator.pushNamed<void>(context, AppRoutes.register),
          child: const Text('Немає акаунта? Зареєструватися'),
        ),
      ],
    );
  }
}
