import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lab_01/core/app_routes.dart';
import 'package:lab_01/core/theme/app_theme.dart';
import 'package:lab_01/domain/validators/validators.dart';
import 'package:lab_01/features/common/app_message.dart';
import 'package:lab_01/features/common/app_text_field.dart';
import 'package:lab_01/features/common/auth_layout.dart';
import 'package:lab_01/features/common/primary_button.dart';
import 'package:lab_01/logic/auth/auth_cubit.dart';
import 'package:lab_01/logic/auth/auth_state.dart';
import 'package:material_ui/material_ui.dart';

/// Registration screen: checks the form and creates a new user.
class RegistrationScreen extends StatefulWidget {
  /// Creates the screen.
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _name = TextEditingController();
  final TextEditingController _email = TextEditingController();
  final TextEditingController _password = TextEditingController();
  final TextEditingController _confirm = TextEditingController();

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _password.dispose();
    _confirm.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      context.read<AuthCubit>().register(
        _name.text,
        _email.text,
        _password.text,
      );
    }
  }

  void _onState(BuildContext context, AuthState state) {
    if (state is AuthSuccess) {
      AppRoutes.replaceAll(context, AppRoutes.dashboard);
    } else if (state is AuthFailure) {
      showAppMessage(context, state.message);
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
        BlocConsumer<AuthCubit, AuthState>(
          listener: _onState,
          builder: (BuildContext context, AuthState state) => PrimaryButton(
            label: 'Зареєструватися',
            onPressed: _submit,
            isLoading: state is AuthLoading,
          ),
        ),
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Вже є акаунт? Увійти'),
        ),
      ],
    );
  }
}
