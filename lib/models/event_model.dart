import 'package:cloud_firestore/cloud_firestore.dart';

class EventModel {
  const EventModel({required this.id, required this.ownerId, required this.title,
    required this.description, required this.category, required this.dateTime});
  final String id, ownerId, title, description, category;
  final DateTime dateTime;

  factory EventModel.fromDoc(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data() ?? {};
    return EventModel(
      id: doc.id,
      ownerId: data['ownerId'] as String? ?? '',
      title: data['title'] as String? ?? '',
      description: data['description'] as String? ?? '',
      category: data['category'] as String? ?? 'Birthday',
      dateTime: (data['dateTime'] as Timestamp?)?.toDate() ?? DateTime.fromMillisecondsSinceEpoch(0),
    );
  }

  Map<String, dynamic> toMap() => {
    'ownerId': ownerId, 'title': title, 'description': description,
    'category': category, 'dateTime': Timestamp.fromDate(dateTime),
  };
}
