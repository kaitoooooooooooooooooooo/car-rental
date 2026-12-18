import 'package:car_rent_client/src/features/authentication/data/auth_repository.dart';
import 'package:car_rent_client/src/features/authentication/presentation/auth_widgets.dart';
import 'package:car_rent_client/src/routing/app_router.dart';
import 'package:car_rent_client/src/theme/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class SignUpScreen extends ConsumerStatefulWidget {
  const SignUpScreen({super.key});

  @override
  ConsumerState<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends ConsumerState<SignUpScreen> {
  final formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmController = TextEditingController();
  bool acceptedTerms = true;
  bool isLoading = false;

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmController.dispose();
    super.dispose();
  }

  Future<void> submit() async {
    if (!formKey.currentState!.validate()) return;
    if (!acceptedTerms) {
      showAuthMessage(context, 'Please accept the Terms & Privacy Policy.');
      return;
    }
    setState(() => isLoading = true);
    try {
      await ref
          .read(authRepositoryProvider)
          .signUp(
            fullName: nameController.text.trim(),
            email: emailController.text.trim(),
            password: passwordController.text,
          );
    } catch (error) {
      if (mounted) showAuthMessage(context, authErrorMessage(error));
    } finally {
      if (mounted) setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: AuthScaffold(
        title: 'Create an account',
        subtitle: 'Join Rivano and hit the road.',
        fields: [
          AuthTextField(
            controller: nameController,
            hint: 'Full name',
            icon: Icons.person_outline,
            keyboardType: TextInputType.name,
            validator: (value) => (value?.trim().isEmpty ?? true)
                ? 'Please enter your name.'
                : null,
          ),
          const SizedBox(height: 16),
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
            validator: validatePassword,
          ),
          const SizedBox(height: 16),
          AuthTextField(
            controller: confirmController,
            hint: 'Confirm password',
            icon: Icons.lock_outline,
            isPassword: true,
            textInputAction: TextInputAction.done,
            validator: (value) => value != passwordController.text
                ? 'Passwords do not match.'
                : null,
            onSubmitted: (_) => submit(),
          ),
          const SizedBox(height: 20),
          Align(
            alignment: Alignment.centerLeft,
            child: AuthCheckbox(
              value: acceptedTerms,
              onChanged: (value) => setState(() => acceptedTerms = value),
              label: Text.rich(
                TextSpan(
                  text: 'I agree to the ',
                  style: AppFonts.body(
                    color: context.colors.textPrimary,
                    fontSize: 14,
                  ),
                  children: [
                    TextSpan(
                      text: 'Terms & Privacy Policy',
                      style: AppFonts.body(
                        color: context.colors.textPrimary,
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
        bottom: [
          AuthPrimaryButton(
            label: 'Create account',
            isLoading: isLoading,
            onPressed: submit,
          ),
          const AuthOrDivider(),
          AuthGoogleButton(
            label: 'Sign up with Google',
            onPressed: () => showAuthMessage(context, 'Coming soon'),
          ),
          AuthSwitchLink(
            question: 'Already have an account?',
            action: 'Log in',
            onTap: () => context.goNamed(AppRoute.login.name),
          ),
        ],
      ),
    );
  }
}
