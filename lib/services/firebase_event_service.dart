import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently/models/event_model.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FirebaseEventService {
  static final _db = FirebaseFirestore.instance;
  static String get uid {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) throw StateError('Please log in first');
    return user.uid;
  }

  static CollectionReference<Map<String, dynamic>> get _events => _db.collection('events');
  static Stream<List<EventModel>> watchEvents() => _events.orderBy('dateTime')
      .snapshots().map((snapshot) => snapshot.docs.map(EventModel.fromDoc).toList());
  static Stream<EventModel?> watchEvent(String id) => _events.doc(id).snapshots()
      .map((doc) => doc.exists ? EventModel.fromDoc(doc) : null);

  static Future<String> create({required String title, required String description,
    required String category, required DateTime dateTime}) async {
    final doc = _events.doc();
    await doc.set(EventModel(id: doc.id, ownerId: uid, title: title,
      description: description, category: category, dateTime: dateTime).toMap());
    return doc.id;
  }

  static Future<void> update(EventModel event) async {
    if (event.ownerId != uid) throw StateError('Only the creator can edit this event');
    await _events.doc(event.id).update({
      'title': event.title, 'description': event.description,
      'category': event.category, 'dateTime': Timestamp.fromDate(event.dateTime),
    });
  }

  static Future<void> delete(EventModel event) async {
    if (event.ownerId != uid) throw StateError('Only the creator can delete this event');
    await _events.doc(event.id).delete();
  }

  static DocumentReference<Map<String, dynamic>> get _favoritesDoc =>
      _db.collection('users').doc(uid).collection('preferences').doc('favorites');

  static Stream<Set<String>> watchFavorites() => _favoritesDoc.snapshots().map((doc) =>
      Set<String>.from((doc.data()?['eventIds'] as List<dynamic>?) ?? []));

  static Future<void> toggleFavorite(String id, bool currentlyFavorite) =>
      _favoritesDoc.set({'eventIds': currentlyFavorite
        ? FieldValue.arrayRemove([id]) : FieldValue.arrayUnion([id])}, SetOptions(merge: true));
}
