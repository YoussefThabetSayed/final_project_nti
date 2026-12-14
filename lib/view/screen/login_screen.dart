
import 'package:final_project_nti/utilites/app_colors.dart';
import 'package:final_project_nti/utilites/theme_provider.dart';
import 'package:final_project_nti/view/screen/library_app/components/auth_header.dart';
import 'package:final_project_nti/view/screen/library_app/components/auth_switch_text.dart';
import 'package:final_project_nti/view/screen/library_app/components/custom_button.dart';
import 'package:final_project_nti/view/screen/library_app/components/custom_text_field.dart';
import 'package:final_project_nti/view/screen/library_app/library_screen.dart';
import 'package:final_project_nti/view/screen/signup_screen.dart';
import 'package:final_project_nti/view_model/auth_view_model.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  final ThemeProvider themeProvider;

  const LoginScreen({
    super.key,
    required this.themeProvider,
  });

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final AuthViewModel viewModel = AuthViewModel();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    viewModel.dispose();
    super.dispose();
  }

  Future<void> onLoginPressed() async {
    bool success = await viewModel.login(
      emailController.text,
      passwordController.text,
    );

    if (success && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            "Welcome back, ${viewModel.currentUser!.name}",
          ),
        ),
      );

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => LibraryScreen(
            themeProvider: widget.themeProvider,
          ),
        ),
      );
    }
  }

  void goToSignup() {
    viewModel.clearErrors();

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => SignupScreen(
          viewModel: viewModel,
        ),
      ),
    ).then((_) => viewModel.clearErrors());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ListenableBuilder(
              listenable: viewModel,
              builder: (context, child) {
                return Column(
                  children: [
                    const AuthHeader(
                      title: "Welcome Back 👋",
                      subtitle:
                          "Sign in to access your digital book library",
                    ),
                    const SizedBox(height: 30),
                    CustomTextField(
                      label: "Email Address",
                      hint: "student@nti.sci.eg",
                      controller: emailController,
                      keyboardType: TextInputType.emailAddress,
                      errorText: viewModel.emailError,
                    ),
                    CustomTextField(
                      label: "Password",
                      hint: "••••••••",
                      keyboardType: TextInputType.visiblePassword,
                      controller: passwordController,
                      obscureText: viewModel.hidePassword,
                      errorText: viewModel.passwordError,
                      suffixIcon: IconButton(
                        onPressed: viewModel.togglePassword,
                        icon: Icon(
                          viewModel.hidePassword
                              ? Icons.visibility_off_outlined
                              : Icons.visibility_outlined,
                          color: appHintColor,
                        ),
                      ),
                    ),
                    const SizedBox(height: 4),
                    CustomButton(
                      text: "Sign In",
                      isLoading: viewModel.isLoading,
                      onPressed: onLoginPressed,
                    ),
                    const SizedBox(height: 24),
                    AuthSwitchText(
                      text: "Don't have an account?  ",
                      actionText: "Sign Up",
                      onTap: goToSignup,
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
