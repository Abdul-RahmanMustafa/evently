import 'package:evently/models/event_model.dart';
import 'package:evently/common/app_text_style.dart';
import 'package:evently/presentation/event/event_details_screen.dart';
import 'package:evently/presentation/home/widgets/event_card.dart';
import 'package:evently/themes/appcolors.dart';
import 'package:flutter/material.dart';

class FavoriteScreen extends StatefulWidget {
  const FavoriteScreen({super.key, required this.events, required this.favorites, required this.onFavoriteTap});
  final List<EventModel> events;
  final Set<String> favorites;
  final ValueChanged<String> onFavoriteTap;

  @override
  State<FavoriteScreen> createState() => _FavoriteScreenState();
}

class _FavoriteScreenState extends State<FavoriteScreen> {
  String query = '';
  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final textColor = dark ? AppColors.darktextColor : AppColors.lighttextColor;
    final shown = widget.events.where((e) => widget.favorites.contains(e.id) &&
      ('${e.category} ${e.description}').toLowerCase().contains(query.toLowerCase())).toList();
    return SafeArea(child: Column(children: [
      Padding(padding: const EdgeInsets.fromLTRB(16, 24, 16, 16),
        child: TextField(
          style: AppTextStyle.stylew40014(color: textColor),
          onChanged: (value) => setState(() => query = value),
          decoration: InputDecoration(
            hintText: 'Search for event',
            hintStyle: AppTextStyle.stylew40014(color: textColor),
            suffixIcon: const Icon(Icons.search, color: AppColors.primaryColor),
            enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(15),
              borderSide: const BorderSide(color: AppColors.primaryColor)),
            focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(15),
              borderSide: const BorderSide(color: AppColors.primaryColor)),
          ),
        ),
      ),
      Expanded(child: shown.isEmpty
        ? Center(child: Text('No favorite events yet', style: AppTextStyle.stylew40016(color: textColor)))
        : ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: shown.length,
            itemBuilder: (context, index) {
              final event = shown[index];
              return EventCard(event: event, isFavorite: true,
                onTap: () => Navigator.of(context).push(MaterialPageRoute(
                  builder: (_) => EventDetailsScreen(event: event),
                )),
                onFavoriteTap: () => widget.onFavoriteTap(event.id));
            },
          )),
    ]));
  }
}
