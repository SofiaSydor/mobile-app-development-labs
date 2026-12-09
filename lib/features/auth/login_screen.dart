import 'package:lab_01/core/app_routes.dart';
import 'package:lab_01/core/theme/app_theme.dart';
import 'package:lab_01/domain/exceptions/auth_exception.dart';
import 'package:lab_01/domain/repositories/auth_repository.dart';
import 'package:lab_01/domain/services/network_service.dart';
import 'package:lab_01/domain/validators/validators.dart';
import 'package:lab_01/features/common/app_message.dart';
import 'package:lab_01/features/common/app_text_field.dart';
import 'package:lab_01/features/common/auth_layout.dart';
import 'package:lab_01/features/common/primary_button.dart';
import 'package:material_ui/material_ui.dart';

/// Login screen: checks the form and asks the repository to sign in.
class LoginScreen extends StatefulWidget {
  /// Creates the screen.
  const LoginScreen({
    required this.authRepository,
    required this.networkService,
    super.key,
  });

  /// Contract for authorization, the screen does not know the storage.
  final IAuthRepository authRepository;

  /// Contract for the network state, used to block the login offline.
  final INetworkService networkService;

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _email = TextEditingController();
  final TextEditingController _password = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }
    setState(() => _isLoading = true);
    final bool isOnline = await widget.networkService.isOnline();
    if (!mounted) {
      return;
    }
    if (!isOnline) {
      setState(() => _isLoading = false);
      showAppMessage(
        context,
        'Немає підключення до інтернету. Вхід неможливий.',
      );
      return;
    }
    try {
      await widget.authRepository.login(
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
      title: 'CatFeeder',
      subtitle: 'Увійдіть до свого акаунта',
      children: <Widget>[
        Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: AppSpacing.medium,
            children: <Widget>[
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
            ],
          ),
        ),
        PrimaryButton(
          label: 'Увійти',
          onPressed: _submit,
          isLoading: _isLoading,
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
