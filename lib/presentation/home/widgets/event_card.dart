import 'package:evently/common/app_text_style.dart';
import 'package:evently/themes/appcolors.dart';
import 'package:flutter/material.dart';

import 'package:evently/models/event_model.dart';

extension EventCardDisplay on EventModel {
  String get date => '${dateTime.day} ${const ['Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'][dateTime.month - 1]}';
  String imagePath({required bool dark}) =>
    'assets/images/events/${category.toLowerCase().replaceAll(' ', '_')}_${dark ? 'dark' : 'light'}.png';
}

class EventCard extends StatelessWidget {
  const EventCard({super.key, required this.event, required this.isFavorite, required this.onFavoriteTap, this.onTap});
  final EventModel event;
  final bool isFavorite;
  final VoidCallback onFavoriteTap;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final textColor = dark ? AppColors.darktextColor : AppColors.lighttextColor;
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          height: 190,
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.primaryColor),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Stack(children: [
            Positioned.fill(child: ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: Image.asset(event.imagePath(dark: dark), fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Center(
                  child: Text(event.category, textAlign: TextAlign.center,
                    style: AppTextStyle.stylew70022(color: textColor)),
                ),
              ),
            )),
            Positioned(top: 8, left: 8, child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 8),
              decoration: BoxDecoration(
                color: Theme.of(context).scaffoldBackgroundColor,
                border: Border.all(color: AppColors.primaryColor),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(event.date, style: AppTextStyle.stylew60014(color: AppColors.primaryColor)),
            )),
            Positioned(left: 7, right: 7, bottom: 7, child: Container(
              constraints: const BoxConstraints(minHeight: 42),
              padding: const EdgeInsets.only(left: 9, top: 5, bottom: 5, right: 5),
              decoration: BoxDecoration(
                color: Theme.of(context).scaffoldBackgroundColor,
                border: Border.all(color: AppColors.primaryColor),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(children: [
                Expanded(child: Text(event.description, maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyle.stylew40014(color: textColor))),
                IconButton(
                  constraints: const BoxConstraints(minWidth: 34, minHeight: 34),
                  padding: EdgeInsets.zero,
                  onPressed: onFavoriteTap,
                  icon: Icon(isFavorite ? Icons.favorite : Icons.favorite_border,
                    color: AppColors.primaryColor),
                ),
              ]),
            )),
          ]),
        ),
      ),
    );
  }
}
