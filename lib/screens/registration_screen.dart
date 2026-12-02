import 'package:lab_01/app_routes.dart';
import 'package:lab_01/widgets/app_text_field.dart';
import 'package:lab_01/widgets/auth_layout.dart';
import 'package:lab_01/widgets/primary_button.dart';
import 'package:material_ui/material_ui.dart';

/// Registration screen (static, no real registration).
class RegistrationScreen extends StatelessWidget {
  /// Creates the screen.
  const RegistrationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AuthLayout(
      title: 'Реєстрація',
      subtitle: 'Створіть акаунт CatFeeder',
      children: <Widget>[
        const AppTextField(label: 'Імʼя', icon: Icons.person_outline),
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
        const AppTextField(
          label: 'Повторіть пароль',
          icon: Icons.lock_outline,
          obscureText: true,
        ),
        PrimaryButton(
          label: 'Зареєструватися',
          onPressed: () => AppRoutes.replaceAll(context, AppRoutes.dashboard),
        ),
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Вже є акаунт? Увійти'),
        ),
      ],
    );
  }
}
