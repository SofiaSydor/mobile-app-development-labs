import 'package:lab_01/core/app_routes.dart';
import 'package:lab_01/core/theme/app_theme.dart';
import 'package:lab_01/domain/exceptions/auth_exception.dart';
import 'package:lab_01/domain/repositories/auth_repository.dart';
import 'package:lab_01/domain/validators/validators.dart';
import 'package:lab_01/features/common/app_message.dart';
import 'package:lab_01/features/common/app_text_field.dart';
import 'package:lab_01/features/common/auth_layout.dart';
import 'package:lab_01/features/common/primary_button.dart';
import 'package:material_ui/material_ui.dart';

/// Registration screen: checks the form and creates a new user.
class RegistrationScreen extends StatefulWidget {
  /// Creates the screen.
  const RegistrationScreen({required this.authRepository, super.key});

  /// Contract for authorization, the screen does not know the storage.
  final IAuthRepository authRepository;

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _name = TextEditingController();
  final TextEditingController _email = TextEditingController();
  final TextEditingController _password = TextEditingController();
  final TextEditingController _confirm = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _password.dispose();
    _confirm.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }
    setState(() => _isLoading = true);
    try {
      await widget.authRepository.register(
        name: _name.text,
        email: _email.text,
        password: _password.text,
      );
      if (!mounted) {
        return;
      }
      AppRoutes.replaceAll(context, AppRoutes.dashboard);
    } on AuthException catch (error) {
      if (!mounted) {
        return;
      }
      setState(() => _isLoading = false);
      showAppMessage(context, error.message);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AuthLayout(
      title: 'Реєстрація',
      subtitle: 'Створіть акаунт CatFeeder',
      children: <Widget>[
        Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: AppSpacing.medium,
            children: <Widget>[
              AppTextField(
                label: 'Імʼя',
                icon: Icons.person_outline,
                controller: _name,
                validator: Validators.name,
              ),
              AppTextField(
                label: 'Електронна пошта',
                icon: Icons.email_outlined,
                controller: _email,
                validator: Validators.email,
                keyboardType: TextInputType.emailAddress,
              ),
              AppTextField(
                label: 'Пароль',
                icon: Icons.lock_outline,
                controller: _password,
                validator: Validators.password,
                obscureText: true,
              ),
              AppTextField(
                label: 'Повторіть пароль',
                icon: Icons.lock_outline,
                controller: _confirm,
                validator: (String? value) =>
                    Validators.confirmPassword(value, _password.text),
                obscureText: true,
              ),
            ],
          ),
        ),
        PrimaryButton(
          label: 'Зареєструватися',
          onPressed: _submit,
          isLoading: _isLoading,
        ),
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Вже є акаунт? Увійти'),
        ),
      ],
    );
  }
}
