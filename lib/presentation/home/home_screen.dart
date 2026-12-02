import 'package:evently/services/firebase_event_service.dart';
import 'package:evently/models/event_model.dart';
import 'package:evently/common/app_text_style.dart';
import 'package:evently/presentation/event/add_event_screen.dart';
import 'package:evently/presentation/favorite/favorite_screen.dart';
import 'package:evently/presentation/home/widgets/home_tab.dart';
import 'package:evently/presentation/profile/profile_screen.dart';
import 'package:evently/themes/appcolors.dart';
import 'package:evently/themes/theme_controller.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, required this.themeController});
  static const String routeName = 'HomeScreen';
  final ThemeController themeController;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedTab = 0;
  Future<void> toggleFavorite(String id, Set<String> favorites) async {
    try {
      await FirebaseEventService.toggleFavorite(id, favorites.contains(id));
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('$error')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final textColor = dark ? AppColors.darktextColor : AppColors.lighttextColor;
    return StreamBuilder<List<EventModel>>(
      stream: FirebaseEventService.watchEvents(),
      builder: (context, eventSnapshot) {
        if (eventSnapshot.hasError) return Scaffold(body: Center(child: Text('Events error: ${eventSnapshot.error}')));
        if (!eventSnapshot.hasData) return const Scaffold(body: Center(child: CircularProgressIndicator()));
        final events = eventSnapshot.data!;
        return StreamBuilder<Set<String>>(
          stream: FirebaseEventService.watchFavorites(),
          builder: (context, favoriteSnapshot) {
            if (favoriteSnapshot.hasError) return Scaffold(body: Center(child: Text('Favorites error: ${favoriteSnapshot.error}')));
            final favorites = favoriteSnapshot.data ?? <String>{};
            final tabs = [
              HomeTab(events: events, favorites: favorites,
                onFavoriteTap: (id) => toggleFavorite(id, favorites),
                onThemeTap: () => widget.themeController.changeTheme(!widget.themeController.isDark)),
              FavoriteScreen(events: events, favorites: favorites,
                onFavoriteTap: (id) => toggleFavorite(id, favorites)),
              ProfileScreen(themeController: widget.themeController),
            ];
    return Scaffold(
      body: IndexedStack(index: selectedTab, children: tabs),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primaryColor,
        foregroundColor: Colors.white,
        shape: const CircleBorder(),
        onPressed: () => Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => const AddEventScreen()),
        ),
        child: const Icon(Icons.add),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedTab,
        onTap: (index) => setState(() => selectedTab = index),
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        selectedItemColor: AppColors.primaryColor,
        unselectedItemColor: textColor,
        selectedLabelStyle: AppTextStyle.stylew40014(color: AppColors.primaryColor),
        unselectedLabelStyle: AppTextStyle.stylew40014(color: textColor),
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), activeIcon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.favorite_border), activeIcon: Icon(Icons.favorite), label: 'Favorite'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), activeIcon: Icon(Icons.person), label: 'profile'),
        ],
      ),
    );
          },
        );
      },
    );
  }
}
