import 'package:evently/common/app_text_style.dart';
import 'package:evently/themes/appcolors.dart';
import 'package:flutter/material.dart';

class CategoryItem extends StatelessWidget {
  const CategoryItem({super.key, required this.title, required this.icon, required this.selected, required this.onTap});
  final String title;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final textColor = dark ? AppColors.darktextColor : AppColors.lighttextColor;
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
          decoration: BoxDecoration(
            color: selected ? AppColors.primaryColor : Colors.transparent,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppColors.primaryColor),
          ),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            Icon(icon, size: 19, color: selected ? Colors.white : AppColors.primaryColor),
            const SizedBox(width: 7),
            Text(title, style: AppTextStyle.stylew60014(color: selected ? Colors.white : textColor)),
          ]),
        ),
      ),
    );
  }
}
