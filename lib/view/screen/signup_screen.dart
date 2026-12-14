
import 'package:final_project_nti/utilites/app_colors.dart';
import 'package:final_project_nti/view/screen/library_app/components/auth_header.dart';
import 'package:final_project_nti/view/screen/library_app/components/auth_switch_text.dart';
import 'package:final_project_nti/view/screen/library_app/components/custom_button.dart';
import 'package:final_project_nti/view/screen/library_app/components/custom_text_field.dart';
import 'package:final_project_nti/view_model/auth_view_model.dart';
import 'package:flutter/material.dart';

class SignupScreen extends StatefulWidget {
  final AuthViewModel viewModel;

  const SignupScreen({
    super.key,
    required this.viewModel,
  });

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  Future<void> onCreatePressed() async {
    bool success = await widget.viewModel.signup(
      nameController.text,
      emailController.text,
      passwordController.text,
    );

    if (success && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Account created! Please sign in."),
        ),
      );

      Navigator.pop(context);
    }
  }

  void goToLogin() {
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    var viewModel = widget.viewModel;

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
                      title: "Create Account ✨",
                      subtitle:
                          "Join us and start your reading journey today",
                    ),
                    const SizedBox(height: 30),
                    CustomTextField(
                      label: "Full Name",
                      hint: "e.g. Ahmed Mohamed",
                      controller: nameController,
                      errorText: viewModel.nameError,
                    ),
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
                      text: "Create Account",
                      isLoading: viewModel.isLoading,
                      onPressed: onCreatePressed,
                    ),
                    const SizedBox(height: 24),
                    AuthSwitchText(
                      text: "Already have an account?  ",
                      actionText: "Sign In",
                      onTap: goToLogin,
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
