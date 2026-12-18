import 'package:car_rent_client/src/features/authentication/data/auth_repository.dart';
import 'package:car_rent_client/src/features/authentication/presentation/auth_widgets.dart';
import 'package:car_rent_client/src/routing/app_router.dart';
import 'package:car_rent_client/src/theme/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  bool rememberMe = true;
  bool isLoading = false;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  Future<void> submit() async {
    if (!formKey.currentState!.validate()) return;
    setState(() => isLoading = true);
    try {
      await ref
          .read(authRepositoryProvider)
          .signIn(
            email: emailController.text.trim(),
            password: passwordController.text,
            rememberMe: rememberMe,
          );
    } catch (error) {
      if (mounted) showAuthMessage(context, authErrorMessage(error));
    } finally {
      if (mounted) setState(() => isLoading = false);
    }
  }

  Future<void> forgotPassword() async {
    final email = emailController.text.trim();
    if (validateEmail(email) != null) {
      showAuthMessage(context, 'Enter your email above first.');
      return;
    }
    try {
      await ref.read(authRepositoryProvider).sendPasswordReset(email);
      if (mounted) {
        showAuthMessage(context, 'A reset link has been sent to $email.');
      }
    } catch (error) {
      if (mounted) showAuthMessage(context, authErrorMessage(error));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: AuthScaffold(
        title: 'Welcome back',
        subtitle: 'Ready to hit the road.',
        fields: [
          AuthTextField(
            controller: emailController,
            hint: 'Email address',
            icon: Icons.mail_outline,
            keyboardType: TextInputType.emailAddress,
            validator: validateEmail,
          ),
          const SizedBox(height: 16),
          AuthTextField(
            controller: passwordController,
            hint: 'Password',
            icon: Icons.lock_outline,
            isPassword: true,
            textInputAction: TextInputAction.done,
            validator: validatePassword,
            onSubmitted: (_) => submit(),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              AuthCheckbox(
                value: rememberMe,
                onChanged: (value) => setState(() => rememberMe = value),
                label: Text(
                  'Remember me',
                  style: AppFonts.body(
                    color: context.colors.textPrimary,
                    fontSize: 14,
                  ),
                ),
              ),
              GestureDetector(
                onTap: forgotPassword,
                child: MouseRegion(
                  cursor: SystemMouseCursors.click,
                  child: Text(
                    'Forgot password?',
                    style: AppFonts.body(
                      color: context.colors.textPrimary,
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
        bottom: [
          AuthPrimaryButton(
            label: 'Continue',
            isLoading: isLoading,
            onPressed: submit,
          ),
          const AuthOrDivider(),
          AuthGoogleButton(
            label: 'Continue with Google',
            onPressed: () => showAuthMessage(context, 'Coming soon'),
          ),
          AuthSwitchLink(
            question: "Don't have an account?",
            action: 'Sign up',
            onTap: () => context.goNamed(AppRoute.signUp.name),
          ),
        ],
      ),
    );
  }
}
