import 'package:evently/models/event_model.dart';
import 'package:evently/services/firebase_event_service.dart';
import 'package:evently/presentation/event/add_event_screen.dart';
import 'package:evently/common/app_text_style.dart';
import 'package:evently/presentation/home/widgets/event_card.dart';
import 'package:evently/themes/appcolors.dart';
import 'package:flutter/material.dart';

/// Figma Event Details UI. Event editing/deleting will be connected with Firestore.
class EventDetailsScreen extends StatelessWidget {
  const EventDetailsScreen({super.key, required this.event});

  final EventModel event;

  Future<void> _delete(BuildContext context, EventModel current) async {
    final confirmed = await showDialog<bool>(context: context, builder: (dialogContext) => AlertDialog(
      title: const Text('Delete event?'),
      content: const Text('This action cannot be undone.'),
      actions: [
        TextButton(onPressed: () => Navigator.pop(dialogContext, false), child: const Text('Cancel')),
        TextButton(onPressed: () => Navigator.pop(dialogContext, true), child: const Text('Delete')),
      ],
    ));
    if (confirmed != true || !context.mounted) return;
    try {
      await FirebaseEventService.delete(current);
      if (context.mounted) Navigator.of(context).pop();
    } catch (error) {
      if (context.mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('$error')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<EventModel?>(
      stream: FirebaseEventService.watchEvent(event.id),
      builder: (context, snapshot) {
        if (snapshot.hasError) return Scaffold(body: Center(child: Text('Event error: ${snapshot.error}')));
        if (snapshot.connectionState == ConnectionState.waiting) return const Scaffold(body: Center(child: CircularProgressIndicator()));
        if (snapshot.data == null) return const Scaffold(body: Center(child: Text('Event not found')));
        return _buildDetails(context, snapshot.data!);
      },
    );
  }

  Widget _buildDetails(BuildContext context, EventModel event) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final textColor = dark ? AppColors.darktextColor : AppColors.lighttextColor;
    final surface = dark ? AppColors.darkbgColor : Colors.white;
    final border = Border.all(color: AppColors.primaryColor, width: 1);
    final date = event.date;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        surfaceTintColor: Colors.transparent,
        centerTitle: true,
        title: Text('Event details', style: AppTextStyle.stylew60016(color: textColor)),
        leading: Padding(
          padding: const EdgeInsets.all(8),
          child: OutlinedButton(
            onPressed: () => Navigator.pop(context),
            style: OutlinedButton.styleFrom(
              padding: EdgeInsets.zero,
              side: const BorderSide(color: AppColors.primaryColor),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
            child: const Icon(Icons.arrow_back_ios_new, color: AppColors.primaryColor, size: 18),
          ),
        ),
        actions: [
          IconButton(
            tooltip: 'Edit event',
            onPressed: event.ownerId == FirebaseEventService.uid ? () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => AddEventScreen(event: event))) : null,
            icon: const Icon(Icons.edit_outlined, color: AppColors.primaryColor),
          ),
          IconButton(
            tooltip: 'Delete event',
            onPressed: event.ownerId == FirebaseEventService.uid ? () => _delete(context, event) : null,
            icon: const Icon(Icons.delete_outline, color: AppColors.errorcolor),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: AspectRatio(
                  aspectRatio: 1.75,
                  child: Image.asset(
                    event.imagePath(dark: dark),
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      alignment: Alignment.center,
                      decoration: BoxDecoration(color: surface, border: border),
                      child: Text(event.category,
                        style: AppTextStyle.stylew70022(color: textColor)),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 18),
              Text(event.title, style: AppTextStyle.stylew60016(color: textColor)),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: surface,
                  borderRadius: BorderRadius.circular(14),
                  border: dark ? border : null,
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Theme.of(context).scaffoldBackgroundColor,
                        borderRadius: BorderRadius.circular(8),
                        border: border,
                      ),
                      child: const Icon(Icons.calendar_month_outlined,
                          color: AppColors.primaryColor),
                    ),
                    const SizedBox(width: 14),
                    Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(date, style: AppTextStyle.stylew60014(color: AppColors.primaryColor)),
                      const SizedBox(height: 4),
                      Text(TimeOfDay.fromDateTime(event.dateTime).format(context), style: AppTextStyle.stylew40014(color: textColor)),
                    ]),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              Text('Description', style: AppTextStyle.stylew60016(color: textColor)),
              const SizedBox(height: 8),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: surface,
                  borderRadius: BorderRadius.circular(14),
                  border: dark ? border : null,
                ),
                child: Text(event.description, style: AppTextStyle.stylew40014(color: textColor)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _pending(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }
}
