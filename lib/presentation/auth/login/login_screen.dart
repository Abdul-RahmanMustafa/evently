import 'package:evently/common/app_text_style.dart';
import 'package:evently/common/widgets/custom_text_form_filed.dart';
import 'package:evently/gen/assets.gen.dart';
import 'package:evently/models/user_model.dart';
import 'package:evently/presentation/auth/register/register_screen.dart';
import 'package:evently/presentation/home/home_screen.dart';
import 'package:evently/services/firebase_auth_service.dart';
import 'package:evently/themes/appcolors.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  static const String routeName = "/loginScreen";

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final GlobalKey<FormState> _formState = GlobalKey<FormState>();

  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  bool isloading = false;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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

                  Text("Login to Your Account"),

                  SizedBox(height: 20.0),

                  CustomTextFormFiled(
                    controller: emailController,
                    label: "Email",
                    prefixIcon: Assets.images.svg.email,
                    validator: (p0) {
                      if (p0 == null || p0.isEmpty) {
                        return "Email is required!";
                      }
                      return null;
                    },
                  ),

                  CustomTextFormFiled(
                    controller: passwordController,
                    label: "Password",
                    prefixIcon: Assets.images.svg.pass,
                    isPassword: true,
                    validator: (p0) {
                      if (p0 == null || p0.isEmpty) {
                        return "Password is required!";
                      } else if (p0.length < 6) {
                        return "Password must be at least 6 characters!";
                      }
                      return null;
                    },
                  ),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      InkWell(
                        onTap: () {},
                        child: Text(
                          "FORGET Password?",
                          style:
                              AppTextStyle.stylew70016(
                                color: AppColors.primaryColor,
                              ).copyWith(
                                decoration: TextDecoration.underline,
                                fontStyle: FontStyle.italic,
                                decorationColor: AppColors.primaryColor,
                              ),
                        ),
                      ),
                    ],
                  ),

                  Container(
                    margin: const EdgeInsets.symmetric(vertical: 24),
                    height: 56,
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: isloading
                          ? null
                          : () async {
                              bool isValid = _formState.currentState!
                                  .validate();

                              if (isValid) {
                                setState(() {
                                  isloading = true;
                                });

                                UserModel user = UserModel(
                                  email: emailController.text.trim(),
                                  password: passwordController.text,
                                );

                                try {
                                  UserModel? userData =
                                      await FirebaseAuthService.login(user);

                                  if (!mounted) return;

                                  if (userData != null) {
                                    Navigator.of(context).pushReplacementNamed(
                                      HomeScreen.routeName,
                                    );
                                  }
                                } on String catch (errorMessage) {
                                  if (!mounted) return;

                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(content: Text(errorMessage)),
                                  );
                                } catch (error) {
                                  if (!mounted) return;

                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(content: Text(error.toString())),
                                  );
                                } finally {
                                  if (mounted) {
                                    setState(() {
                                      isloading = false;
                                    });
                                  }
                                }
                              }
                            },
                      style: FilledButton.styleFrom(
                        backgroundColor: AppColors.primaryColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                      child: isloading
                          ? CircularProgressIndicator(color: Colors.white)
                          : Text("Login"),
                    ),
                  ),

                  RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(text: "Dont Have Acoount?"),

                        TextSpan(
                          text: "create Account",
                          style: Theme.of(context).textTheme.titleSmall!
                              .copyWith(
                                fontSize: 16,
                                color: AppColors.primaryColor,
                                decoration: TextDecoration.underline,
                                decorationColor: AppColors.primaryColor,
                              ),
                          recognizer: TapGestureRecognizer()
                            ..onTap = () {
                              Navigator.of(
                                context,
                              ).pushNamed(RegisterScreen.routeName);
                            },
                        ),
                      ],
                      style: Theme.of(
                        context,
                      ).textTheme.titleSmall!.copyWith(fontSize: 16),
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 24.0),
                    child: Row(
                      spacing: 16,
                      children: [
                        Expanded(
                          child: SizedBox(
                            width: 100,
                            child: Divider(color: AppColors.primaryColor),
                          ),
                        ),

                        Text("oR", style: AppTextStyle.stylew60016()),

                        Expanded(
                          child: SizedBox(
                            width: 100,
                            child: Divider(color: AppColors.primaryColor),
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(
                    height: 58,
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      icon: Image.asset(
                        Assets.images.png.google.path,
                        width: 25,
                        height: 25,
                      ),
                      onPressed: () {},
                      label: Text(
                        "Login With Google",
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

                  SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
