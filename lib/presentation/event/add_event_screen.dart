import 'package:evently/common/app_text_style.dart';
import 'package:evently/presentation/home/widgets/category_item.dart';
import 'package:evently/themes/appcolors.dart';
import 'package:flutter/material.dart';
import 'package:evently/models/event_model.dart';
import 'package:evently/services/firebase_event_service.dart';

class AddEventScreen extends StatefulWidget {
  const AddEventScreen({super.key, this.event});

  final EventModel? event;

  static const String routeName = '/addEventScreen';

  @override
  State<AddEventScreen> createState() => _AddEventScreenState();
}

class _AddEventScreenState extends State<AddEventScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  DateTime? _date;
  TimeOfDay? _time;
  String _category = 'Book club';
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final event = widget.event;
    if (event != null) {
      _titleController.text = event.title;
      _descriptionController.text = event.description;
      _category = event.category == 'Book Club' ? 'Book club' : event.category;
      _date = event.dateTime;
      _time = TimeOfDay.fromDateTime(event.dateTime);
    }
  }

  static const _categories = <String>[
    'Book club', 'Sport', 'Birthday', 'Meeting', 'Exhibition',
  ];

  IconData _icon(String category) {
    switch (category) {
      case 'Sport': return Icons.directions_bike_outlined;
      case 'Birthday': return Icons.cake_outlined;
      case 'Meeting': return Icons.groups_outlined;
      case 'Exhibition': return Icons.museum_outlined;
      default: return Icons.menu_book_outlined;
    }
  }

  // Original category illustrations exported from the supplied Figma PDF.
  String _bannerPath(String category, bool dark) {
    final name = switch (category) {
      'Book club' => 'book_club',
      'Sport' => 'sport',
      'Birthday' => 'birthday',
      'Meeting' => 'meeting',
      _ => 'exhibition',
    };
    return 'assets/images/events/${name}_${dark ? 'dark' : 'light'}.png';
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _chooseDate() async {
    final now = DateTime.now();
    final date = await showDatePicker(
      context: context,
      initialDate: _date ?? now,
      firstDate: DateTime(now.year - 1),
      lastDate: DateTime(now.year + 10),
    );
    if (date != null && mounted) setState(() => _date = date);
  }

  Future<void> _chooseTime() async {
    final time = await showTimePicker(
      context: context,
      initialTime: _time ?? TimeOfDay.now(),
    );
    if (time != null && mounted) setState(() => _time = time);
  }

  Future<void> _submit() async {
    if (_saving || !_formKey.currentState!.validate()) return;
    if (_date == null || _time == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please choose an event date and time')));
      return;
    }
    setState(() => _saving = true);
    try {
      final dateTime = DateTime(_date!.year, _date!.month, _date!.day,
        _time!.hour, _time!.minute);
      if (widget.event == null) {
        await FirebaseEventService.create(title: _titleController.text.trim(),
          description: _descriptionController.text.trim(),
          category: _category == 'Book club' ? 'Book Club' : _category,
          dateTime: dateTime);
      } else {
        final original = widget.event!;
        await FirebaseEventService.update(EventModel(id: original.id,
          ownerId: original.ownerId, title: _titleController.text.trim(),
          description: _descriptionController.text.trim(),
          category: _category == 'Book club' ? 'Book Club' : _category,
          dateTime: dateTime));
      }
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text(widget.event == null ? 'Event created' : 'Event updated')));
      Navigator.of(context).pop();
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('$error')));
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final foreground = dark ? AppColors.darktextColor : AppColors.lighttextColor;
    final muted = foreground.withValues(alpha: 0.7);
    final dateText = _date == null
        ? 'Choose date'
        : '${_date!.day}/${_date!.month}/${_date!.year}';
    final timeText = _time == null ? 'Choose time' : _time!.format(context);

    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.all(10),
          child: IconButton(
            padding: EdgeInsets.zero,
            onPressed: () => Navigator.of(context).pop(),
            icon: const Icon(Icons.arrow_back_ios_new, size: 18),
            style: IconButton.styleFrom(
              side: const BorderSide(color: AppColors.primaryColor),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
          ),
        ),
        title: Text(widget.event == null ? 'Add event' : 'Edit event', style: AppTextStyle.stylew60016(color: foreground)),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: [
                Expanded(
                  child: ListView(
                    children: [
                      Container(
                        height: 190,
                        width: double.infinity,
                        clipBehavior: Clip.antiAlias,
                        decoration: BoxDecoration(
                          border: Border.all(color: AppColors.primaryColor),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Image.asset(
                          _bannerPath(_category, dark),
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Center(
                            child: Text(
                              _category,
                              style: AppTextStyle.stylew70022(color: foreground),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      SizedBox(
                        height: 43,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: _categories.length,
                          itemBuilder: (context, index) {
                            final category = _categories[index];
                            return CategoryItem(
                              title: category,
                              icon: _icon(category),
                              selected: _category == category,
                              onTap: () => setState(() => _category = category),
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text('Title', style: AppTextStyle.stylew60016(color: foreground)),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: _titleController,
                        style: AppTextStyle.stylew40014(color: foreground),
                        decoration: _inputDecoration('Event Title', muted),
                        validator: (value) => value == null || value.trim().isEmpty
                            ? 'Event title is required'
                            : null,
                      ),
                      const SizedBox(height: 14),
                      Text('Description', style: AppTextStyle.stylew60016(color: foreground)),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: _descriptionController,
                        maxLines: 5,
                        minLines: 5,
                        style: AppTextStyle.stylew40014(color: foreground),
                        decoration: _inputDecoration('Event Description....', muted),
                        validator: (value) => value == null || value.trim().isEmpty
                            ? 'Event description is required'
                            : null,
                      ),
                      const SizedBox(height: 16),
                      _pickerRow(Icons.calendar_month_outlined, 'Event Date', dateText, _chooseDate, foreground),
                      const SizedBox(height: 12),
                      _pickerRow(Icons.access_time, 'Event Time', timeText, _chooseTime, foreground),
                      const SizedBox(height: 12),
                    ],
                  ),
                ),
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: FilledButton(
                    onPressed: _saving ? null : _submit,
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.primaryColor,
                      foregroundColor: AppColors.darktextColor,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    child: _saving ? const CircularProgressIndicator() : Text(widget.event == null ? 'Add event' : 'Update event', style: AppTextStyle.stylew60016(color: AppColors.darktextColor)),
                  ),
                ),
                const SizedBox(height: 8),
              ],
            ),
          ),
        ),
      ),
    );
  }

  InputDecoration _inputDecoration(String hint, Color muted) {
    return InputDecoration(
      hintText: hint,
      hintStyle: AppTextStyle.stylew40014(color: muted),
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppColors.primaryColor),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppColors.primaryColor, width: 1.5),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppColors.errorcolor),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppColors.errorcolor),
      ),
    );
  }

  Widget _pickerRow(IconData icon, String title, String value, VoidCallback onTap, Color foreground) {
    return Row(
      children: [
        Icon(icon, color: AppColors.primaryColor, size: 20),
        const SizedBox(width: 8),
        Text(title, style: AppTextStyle.stylew60014(color: foreground)),
        const Spacer(),
        InkWell(
          onTap: onTap,
          child: Text(
            value,
            style: AppTextStyle.stylew40014(color: AppColors.primaryColor).copyWith(
              decoration: TextDecoration.underline,
              decorationColor: AppColors.primaryColor,
            ),
          ),
        ),
      ],
    );
  }
}
