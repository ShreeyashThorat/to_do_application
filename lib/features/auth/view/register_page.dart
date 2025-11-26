import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:to_do_application/core/utils/app_colors.dart';
import 'package:to_do_application/features/auth/providers/auth_providers.dart';
import 'package:to_do_application/features/auth/viewmodel/auth_viewmodel.dart';
import 'package:to_do_application/features/todo/view/task_page.dart';
import 'package:to_do_application/widgets/custom_elevated_btn.dart';
import 'package:to_do_application/widgets/custom_textfield.dart';
import 'package:to_do_application/widgets/loading_widgets.dart';

class RegisterPage extends ConsumerStatefulWidget {
  const RegisterPage({super.key});

  @override
  ConsumerState<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends ConsumerState<RegisterPage> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    ref.listen<AuthState>(authProvider, (previous, next) {
      if (next.isLoading && mounted) {
        LoadingWidgets.showLoading(context);
      }
      if (previous?.isLoading == true && next.isLoading == false) {
        if (mounted) Navigator.pop(context);
      }
      if (next.error != null && mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(next.error!)));
      }
      if (next.user != null && mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => TaskPage()),
        );
      }
    });
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: size.width * 0.05,
          vertical: 20,
        ),
        child: Form(
          key: formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(
                child: ListView(
                  children: [
                    SizedBox(height: 20),
                    Text(
                      "Sign Up",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primaryColor,
                      ),
                    ),
                    Text(
                      "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w300,
                        color: AppColors.textColor,
                      ),
                    ),
                    SizedBox(height: 20),
                    CustomTextFormField(
                      controller: emailController,
                      hintText: "Email Address",
                      filled: true,
                      fillColor: AppColors.lightGrey,
                      borderColor: AppColors.lightGrey,
                      inputType: TextInputType.emailAddress,
                      applyValidator: true,
                      validator: (value) {
                        if (value != null && value.trim().isNotEmpty) {
                          if (!validateEmail(value)) {
                            return "Please Enter Valid Email";
                          }
                        } else {
                          return "Please Enter Email Address";
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 10),
                    CustomTextFormField(
                      controller: passwordController,
                      hintText: "Password",
                      filled: true,
                      fillColor: AppColors.lightGrey,
                      borderColor: AppColors.lightGrey,
                      isObscure: true,
                      maxLines: 1,
                      applyValidator: true,
                      validator: (value) {
                        if (value != null && value.trim().isNotEmpty) {
                          if (!validatePassword(value)) {
                            return "Password must include uppercase, lowercase, number, special character, and minimum 8 characters.";
                          } else if (value.trim().length < 6) {
                            return "Password length should be greater than 6";
                          }
                        } else {
                          return "Please Enter Your Password";
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 30),
                  ],
                ),
              ),
              Column(
                children: [
                  RichText(
                    text: TextSpan(
                      children: <TextSpan>[
                        TextSpan(
                          text: "Already have an account? ",
                          style: const TextStyle(
                            fontSize: 14,
                            color: Colors.black,
                            fontWeight: FontWeight.w300,
                          ),
                          recognizer:
                              TapGestureRecognizer()..onTap = () async {},
                        ),
                        TextSpan(
                          text: 'Sign In',
                          style: TextStyle(
                            fontSize: 14,
                            color: AppColors.primaryColor,
                            fontWeight: FontWeight.w500,
                          ),
                          recognizer:
                              TapGestureRecognizer()
                                ..onTap = () async {
                                  Navigator.pop(context);
                                },
                        ),
                      ],
                    ),
                  ),
                  Consumer(
                    builder: (context, ref, child) {
                      final authVM = ref.read(authProvider.notifier);
                      return Container(
                        width: size.width,
                        padding: EdgeInsets.symmetric(vertical: 10),
                        child: CustomElevatedButton(
                          elevation: 0,
                          onPress: () {
                            if (formKey.currentState!.validate()) {
                              final String email = emailController.text.trim();
                              final String password =
                                  passwordController.text.trim();
                              authVM.register(email, password);
                            }
                          },
                          buttonContent: Text(
                            "Sign Up",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
