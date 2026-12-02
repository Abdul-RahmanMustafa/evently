import 'package:provider/provider.dart';
import 'package:evently/common/app_text_style.dart';
import 'package:evently/presentation/auth/login/login_screen.dart';
import 'package:evently/themes/appcolors.dart';
import 'package:evently/themes/theme_controller.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key, required this.themeController});
  final ThemeController themeController;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final textColor = dark ? AppColors.darktextColor : AppColors.lighttextColor;
    final user = FirebaseAuth.instance.currentUser;
    final name = user?.displayName?.isNotEmpty == true ? user!.displayName! : 'Evently User';
    final email = user?.email ?? '';
    return SafeArea(child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(children: [
        const SizedBox(height: 50),
        CircleAvatar(radius: 49, backgroundColor: AppColors.primaryColor,
          child: Text('ROUTE', style: AppTextStyle.stylew70022(color: Colors.white))),
        const SizedBox(height: 20),
        Text(name, style: AppTextStyle.stylew60020(color: textColor)),
        const SizedBox(height: 5),
        Text(email, style: AppTextStyle.stylew40014(color: textColor)),
        const SizedBox(height: 32),
        _setting(context, 'Dark mode', trailing: Switch(
          value: context.watch<ThemeController>().isDark,
          activeColor: AppColors.primaryColor,
          onChanged: (value) => themeController.changeTheme(value),
        )),
        _setting(context, 'Language', trailing: const Icon(Icons.chevron_right, color: AppColors.primaryColor),
          onTap: () => ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Language settings will be added in a later step.')))),
        _setting(context, 'Logout', textColor: AppColors.errorcolor,
          trailing: const Icon(Icons.logout, color: AppColors.errorcolor),
          onTap: () async {
            await FirebaseAuth.instance.signOut();
            if (!context.mounted) return;
            Navigator.of(context).pushNamedAndRemoveUntil(LoginScreen.routeName, (_) => false);
          }),
      ]),
    ));
  }

  Widget _setting(BuildContext context, String title, {Widget? trailing, VoidCallback? onTap, Color? textColor}) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: ListTile(
        onTap: onTap,
        shape: RoundedRectangleBorder(side: const BorderSide(color: AppColors.primaryColor),
          borderRadius: BorderRadius.circular(14)),
        title: Text(title, style: AppTextStyle.stylew60016(color: textColor ??
          (dark ? AppColors.darktextColor : AppColors.lighttextColor))),
        trailing: trailing,
      ),
    );
  }
}
