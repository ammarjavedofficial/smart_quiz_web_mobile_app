import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';

import '../../constants/app_colors.dart';
import '../../controllers/authentication_controller.dart';
import '../../services/router_service.dart';
import '../../widgets/text_formfield_widget.dart';
import '../../widgets/text_widget.dart';
import '../../widgets/elevated_button_widget.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final _formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthenticationController>();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 40),

                  TextWidget(
                    "Welcome Back",
                    bodyLarge: true,
                    fontWeight: FontWeight.w700,
                  ),

                  const SizedBox(height: 8),

                  TextWidget(
                    "Sign in to continue to SmartQuiz",
                    color: AppColors.textSecondary,
                  ),

                  const SizedBox(height: 24),

                  TextFormFieldWidget(
                    controller: emailController,
                    hintText: "Email",
                    isEmail: true,
                    validatortext: "email",
                    keyboardType: TextInputType.emailAddress,
                  ),

                  const SizedBox(height: 12),

                  TextFormFieldWidget(
                    controller: passwordController,
                    hintText: "Password",
                    isPassword: true,
                    obsecureText: !auth.showPassword,
                    validatortext: "password",
                    suffixIcon: IconButton(
                      onPressed: auth.togglePasswordVisibility,
                      icon: Icon(
                        auth.showPassword
                            ? Icons.visibility_off
                            : Icons.visibility,
                        color: AppColors.textMuted,
                      ),
                    ),
                  ),

                  const SizedBox(height: 12),

                  if (auth.errorMessage != null)
                    TextWidget(auth.errorMessage!, color: AppColors.error),

                  const SizedBox(height: 16),

                  ElevatedButtonWidget(
                    onTap: auth.isSigning
                        ? null
                        : () async {
                            if (_formKey.currentState!.validate()) {
                              final success = await auth.login(
                                email: emailController.text,
                                password: passwordController.text,
                              );

                             if (success && context.mounted) {
  auth.resetPasswordVisibility();
  context.go(AppRoutes.home);
}

                            }
                          },
                    title: auth.isSigning ? "Signing in..." : "Login",
                  ),

                  const SizedBox(height: 20),

                  SelectableText(
                    "Use: test@gmail.com / Test@123",
                    textAlign: TextAlign.center,
                    style: Theme.of(
                      context,
                    ).textTheme.bodySmall?.copyWith(color: AppColors.textMuted),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
