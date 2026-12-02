import 'package:provider/provider.dart';
import 'package:evently/common/app_text_style.dart';
import 'package:evently/presentation/auth/login/login_screen.dart';
import 'package:evently/themes/appcolors.dart';
import 'package:evently/themes/theme_controller.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key, required this.themeController});

  static const String routeName = "/onboardingScreen";

  final ThemeController themeController;

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController pageController = PageController();

  int currentPage = 0;
  String selectedLanguage = "English";

  final List<String> images = [
    "assets/images/onboarding/personalize.png",
    "assets/images/onboarding/discover.png",
    "assets/images/onboarding/planning.png",
    "assets/images/onboarding/connect.png",
  ];

  final List<String> titles = [
    "Personalize Your Experience",
    "Find Events That Inspire You",
    "Effortless Event Planning",
    "Connect with Friends & Share Moments",
  ];

  final List<String> descriptions = [
    "Choose your preferred theme and language to get "
        "started with a comfortable, tailored experience "
        "that suits your style.",
    "Dive into a world of events crafted to fit your "
        "unique interests. Whether you're into live music, "
        "art workshops, professional networking, or simply "
        "discovering new experiences, we have something "
        "for everyone. Our curated recommendations will "
        "help you explore, connect, and make the most "
        "of every opportunity around you.",
    "Take the hassle out of organizing events with our "
        "all-in-one planning tools. From setting up "
        "invites and managing RSVPs to scheduling "
        "reminders and coordinating details, we've got "
        "you covered. Plan with ease and focus on what "
        "matters - creating an unforgettable experience "
        "for you and your guests.",
    "Make every event memorable by sharing the experience "
        "with others. Our platform lets you invite friends, "
        "keep everyone in the loop, and celebrate moments "
        "together. Capture and share the excitement with "
        "your network, so you can relive the highlights "
        "and cherish the memories.",
  ];

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  void nextPage() {
    if (currentPage < 3) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      finishOnboarding();
    }
  }

  Future<void> finishOnboarding() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setBool('onboardingCompleted', true);
    await prefs.setString('selectedLanguage', selectedLanguage);

    if (!mounted) return;

    Navigator.of(
      context,
    ).pushNamedAndRemoveUntil(LoginScreen.routeName, (route) => false);
  }

  @override
  Widget build(BuildContext context) {
    final isDark = context.watch<ThemeController>().isDark;

    final textColor = isDark
        ? AppColors.darktextColor
        : AppColors.lighttextColor;

    final primaryColor = AppColors.primaryColor;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Column(
            children: [
              // Header
              Row(
                children: [
                  if (currentPage > 0)
                    IconButton(
                      onPressed: () {
                        pageController.previousPage(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                        );
                      },
                      icon: Icon(
                        Icons.arrow_back_ios_new,
                        color: primaryColor,
                        size: 20,
                      ),
                    )
                  else
                    const SizedBox(width: 48),

                  Expanded(
                    child: Center(
                      child: Image.asset(
                        "assets/images/png/Evently.png",
                        width: 130,
                        height: 44,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),

                  currentPage > 0 && currentPage < 3
                      ? TextButton(
                          onPressed: finishOnboarding,
                          child: Text(
                            "Skip",
                            style: AppTextStyle.stylew60014(
                              color: primaryColor,
                            ),
                          ),
                        )
                      : const SizedBox(width: 48),
                ],
              ),

              const SizedBox(height: 20),

              // Pages
              Expanded(
                child: PageView.builder(
                  controller: pageController,
                  itemCount: 4,
                  onPageChanged: (index) {
                    setState(() {
                      currentPage = index;
                    });
                  },
                  itemBuilder: (context, index) {
                    return Column(
                      children: [
                        Expanded(
                          flex: 5,
                          child: Center(
                            child: Image.asset(
                              images[index],
                              width: double.infinity,
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),

                        if (index != 0)
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: List.generate(3, (dotIndex) {
                                final selected = dotIndex == index - 1;

                                return AnimatedContainer(
                                  duration: const Duration(milliseconds: 200),
                                  margin: const EdgeInsets.symmetric(
                                    horizontal: 3,
                                  ),
                                  width: selected ? 18 : 8,
                                  height: 8,
                                  decoration: BoxDecoration(
                                    color: selected
                                        ? primaryColor
                                        : Colors.grey.shade400,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                );
                              }),
                            ),
                          ),

                        Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            titles[index],
                            style: AppTextStyle.stylew70020(color: textColor),
                          ),
                        ),

                        const SizedBox(height: 12),

                        Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            descriptions[index],
                            style: AppTextStyle.stylew40014(color: textColor),
                          ),
                        ),

                        if (index == 0) ...[
                          const SizedBox(height: 20),
                          buildLanguageSelector(textColor),
                          const SizedBox(height: 16),
                          buildThemeSelector(textColor),
                        ],

                        const Spacer(flex: 1),
                      ],
                    );
                  },
                ),
              ),

              const SizedBox(height: 12),

              // Main button
              SizedBox(
                height: 52,
                width: double.infinity,
                child: FilledButton(
                  onPressed: nextPage,
                  style: FilledButton.styleFrom(
                    backgroundColor: primaryColor,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    currentPage == 0
                        ? "Let's start"
                        : currentPage == 3
                        ? "Get started"
                        : "Next",
                    style: AppTextStyle.stylew60016(color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildLanguageSelector(Color textColor) {
    return Row(
      children: [
        Text(
          "Language",
          style: AppTextStyle.stylew60016(color: AppColors.primaryColor),
        ),

        const Spacer(),

        languageButton("English"),
        const SizedBox(width: 8),
        languageButton("Arabic"),
      ],
    );
  }

  Widget languageButton(String language) {
    final selected = selectedLanguage == language;

    return InkWell(
      onTap: () {
        setState(() {
          selectedLanguage = language;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? AppColors.primaryColor : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: AppColors.primaryColor),
        ),
        child: Text(
          language,
          style: AppTextStyle.stylew60014(
            color: selected ? Colors.white : AppColors.primaryColor,
          ),
        ),
      ),
    );
  }

  Widget buildThemeSelector(Color textColor) {
    return Row(
      children: [
        Text(
          "Theme",
          style: AppTextStyle.stylew60016(color: AppColors.primaryColor),
        ),

        const Spacer(),

        themeButton(icon: Icons.light_mode_outlined, isDark: false),

        const SizedBox(width: 8),

        themeButton(icon: Icons.dark_mode_outlined, isDark: true),
      ],
    );
  }

  Widget themeButton({required IconData icon, required bool isDark}) {
    final selected = context.watch<ThemeController>().isDark == isDark;

    return InkWell(
      onTap: () async {
        await widget.themeController.changeTheme(isDark);
      },
      child: Container(
        width: 48,
        height: 36,
        decoration: BoxDecoration(
          color: selected ? AppColors.primaryColor : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: AppColors.primaryColor),
        ),
        child: Icon(
          icon,
          color: selected ? Colors.white : AppColors.primaryColor,
          size: 22,
        ),
      ),
    );
  }
}
