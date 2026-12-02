import 'package:evently/models/event_model.dart';
import 'package:evently/common/app_text_style.dart';
import 'package:evently/presentation/event/event_details_screen.dart';
import 'package:evently/presentation/home/widgets/category_item.dart';
import 'package:evently/presentation/home/widgets/event_card.dart';
import 'package:evently/themes/appcolors.dart';
import 'package:flutter/material.dart';

class HomeTab extends StatefulWidget {
  const HomeTab({super.key, required this.events, required this.favorites, required this.onFavoriteTap, required this.onThemeTap});
  final List<EventModel> events;
  final Set<String> favorites;
  final ValueChanged<String> onFavoriteTap;
  final VoidCallback onThemeTap;

  @override
  State<HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends State<HomeTab> {
  String selectedCategory = 'All';
  static const categories = <(String, IconData)>[
    ('All', Icons.grid_view_rounded),
    ('Sport', Icons.directions_bike_outlined),
    ('Birthday', Icons.cake_outlined),
    ('Book Club', Icons.menu_book_outlined),
    ('Meeting', Icons.groups_outlined),
    ('Exhibition', Icons.museum_outlined),
  ];

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final textColor = dark ? AppColors.darktextColor : AppColors.lighttextColor;
    final shown = widget.events.where((e) => selectedCategory == 'All' || e.category == selectedCategory).toList();
    return SafeArea(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Padding(
        padding: const EdgeInsets.fromLTRB(16, 24, 16, 20),
        child: Row(children: [
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('Welcome Back ✨', style: AppTextStyle.stylew40014(color: textColor)),
            const SizedBox(height: 6),
            Text('Welcome to Evently', style: AppTextStyle.stylew60020(color: textColor)),
          ])),
          IconButton(onPressed: widget.onThemeTap,
            icon: Icon(dark ? Icons.dark_mode_outlined : Icons.light_mode_outlined,
              color: AppColors.primaryColor)),
          Container(padding: const EdgeInsets.all(9),
            decoration: BoxDecoration(color: AppColors.primaryColor, borderRadius: BorderRadius.circular(9)),
            child: Text('EN', style: AppTextStyle.stylew60014(color: Colors.white))),
        ]),
      ),
      SizedBox(height: 46, child: ListView.builder(
        padding: const EdgeInsets.only(left: 16),
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final item = categories[index];
          return CategoryItem(title: item.$1, icon: item.$2,
            selected: selectedCategory == item.$1,
            onTap: () => setState(() => selectedCategory = item.$1));
        },
      )),
      const SizedBox(height: 18),
      Expanded(child: shown.isEmpty
        ? Center(child: Text('No events in this category', style: AppTextStyle.stylew40016(color: textColor)))
        : ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: shown.length,
            itemBuilder: (context, index) {
              final event = shown[index];
              return EventCard(event: event,
                onTap: () => Navigator.of(context).push(MaterialPageRoute(
                  builder: (_) => EventDetailsScreen(event: event),
                )),
                isFavorite: widget.favorites.contains(event.id),
                onFavoriteTap: () => widget.onFavoriteTap(event.id));
            },
          )),
    ]));
  }
}
