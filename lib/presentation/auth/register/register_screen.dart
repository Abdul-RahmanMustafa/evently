import 'package:evently/common/app_text_style.dart';
import 'package:evently/common/widgets/custom_text_form_filed.dart';
import 'package:evently/gen/assets.gen.dart';
import 'package:evently/models/user_model.dart';
import 'package:evently/services/firebase_auth_service.dart';
import 'package:evently/themes/appcolors.dart';
import 'package:flutter/material.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  static const String routeName = "/registerScreen";

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final GlobalKey<FormState> _formState = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController repasswordController = TextEditingController();
  final TextEditingController nameController = TextEditingController();

  bool _isLoading = false;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    repasswordController.dispose();
    nameController.dispose();
    super.dispose();
  }

  Future<void> _register() async {
    FocusScope.of(context).unfocus();

    final isValid = _formState.currentState?.validate() ?? false;
    if (!isValid) return;

    setState(() => _isLoading = true);

    try {
      final user = UserModel(
        email: emailController.text.trim(),
        password: passwordController.text,
        name: nameController.text.trim(),
      );

      await FirebaseAuthService.register(user);

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Account created successfully")),
      );

      // إذا أردت الانتقال بعد التسجيل:
      // Navigator.pushReplacementNamed(context, HomeScreen.routeName);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Registration failed: $e")),
      );
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          Localizations.localeOf(context).languageCode == 'ar'
              ? 'إنشاء حساب'
              : 'Register',
        ),
      ),
      body: SingleChildScrollView(
        child: SafeArea(
          child: Form(
            key: _formState,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    Assets.images.png.evently.path,
                    width: 136,
                    height: 186,
                  ),
                  const Text("Create your Account"),
                  const SizedBox(height: 20.0),
                  CustomTextFormFiled(
                    controller: nameController,
                    label: "Enter Your Name",
                    prefixIcon: Assets.images.svg.userSvg,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return "Name is required!";
                      }
                      return null;
                    },
                  ),
                  CustomTextFormFiled(
                    controller: emailController,
                    label: "Email",
                    prefixIcon: Assets.images.svg.email,
                    validator: (value) {
                      final trimmed = value?.trim() ?? '';
                      if (trimmed.isEmpty) {
                        return "Email is required!";
                      }
                      if (!trimmed.contains('@') || !trimmed.contains('.')) {
                        return "Enter a valid email address!";
                      }
                      return null;
                    },
                  ),
                  CustomTextFormFiled(
                    controller: passwordController,
                    label: "Password",
                    prefixIcon: Assets.images.svg.pass,
                    isPassword: true,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Password is required!";
                      }
                      if (value.length < 6) {
                        return "Password must be at least 6 characters!";
                      }
                      return null;
                    },
                  ),
                  CustomTextFormFiled(
                    controller: repasswordController,
                    label: "RE-Enter Password",
                    prefixIcon: Assets.images.svg.pass,
                    isPassword: true,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Please confirm your password!";
                      }
                      if (value != passwordController.text) {
                        return "Password is not match!";
                      }
                      return null;
                    },
                  ),
                  Container(
                    margin: const EdgeInsets.symmetric(vertical: 24),
                    height: 56,
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: _isLoading ? null : _register,
                      style: FilledButton.styleFrom(
                        backgroundColor: AppColors.primaryColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                      child: _isLoading
                          ? const SizedBox(
                        height: 22,
                        width: 22,
                        child: CircularProgressIndicator(
                          strokeWidth: 2.5,
                          color: Colors.white,
                        ),
                      )
                          : const Text("Sign Up"),
                    ),
                  ),
                  RichText(
                    text: TextSpan(
                      children: [
                        const TextSpan(text: "Already Have Account? "),
                        TextSpan(
                          text: "Login",
                          style: Theme.of(context).textTheme.titleSmall!.copyWith(
                            fontSize: 16,
                            color: AppColors.primaryColor,
                            decoration: TextDecoration.underline,
                            decorationColor: AppColors.primaryColor,
                          ),
                        ),
                      ],
                      style: Theme.of(context)
                          .textTheme
                          .titleSmall!
                          .copyWith(fontSize: 16),
                    ),
                  ),
                  const SizedBox(height: 24.0),
                  SizedBox(
                    height: 58,
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: () {},
                      icon: Image.asset(
                        Assets.images.png.google.path,
                        width: 25,
                        height: 25,
                      ),
                      label: Text(
                        "Sign Up  With Google",
                        style: AppTextStyle.stylew60020(
                          color: AppColors.primaryColor,
                        ),
                      ),
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(color: AppColors.primaryColor),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}