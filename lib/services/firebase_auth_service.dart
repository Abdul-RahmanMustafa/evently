//login
//register
//forget password
//google login
//get user info

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently/models/user_model.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FirebaseAuthService {
  static Future<UserModel?> login(UserModel user) async {
    try {
      UserCredential credential = await FirebaseAuth.instance
          .signInWithEmailAndPassword(
        email: user.email,
        password: user.password!,
      );
      UserModel? userData = await _getUserInfo(credential.user!.uid);
      return userData;
    } on FirebaseAuthException catch (e) {
      String errorMessage = _getFriendlyMessage(e.code);
      throw errorMessage;
    } catch (e) {
      String errorMessage = "Something went wrong: $e";
      throw errorMessage;
    }
  }

  static Future<void> register(UserModel user) async {
    try {
      UserCredential credential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(
        email: user.email,
        password: user.password!,
      );
      user.id = credential.user?.uid;
      await _createUser(user);
    } on FirebaseAuthException catch (e) {
      String errorMessage = _getFriendlyMessage(e.code);
      throw errorMessage;
    } catch (e) {
      String errorMessage = "Registration failed: $e";
      throw errorMessage;
    }
  }

  static CollectionReference<UserModel> getUsersCollection() =>
      FirebaseFirestore.instance
          .collection('users')
          .withConverter<UserModel>(
        fromFirestore: (snapshot, option) =>
            UserModel.fromJson(snapshot.data() ?? {}),
        toFirestore: (value, option) => value.toJson(),
      );

  static Future _createUser(UserModel user) async {
    CollectionReference<UserModel> collection = getUsersCollection();

    DocumentReference doc = collection.doc(user.id);
    await doc.set(user);
  }

  static Future<UserModel?> _getUserInfo(String id) async {
    CollectionReference<UserModel> collection = getUsersCollection();
    DocumentReference<UserModel> doc = collection.doc(id);
    DocumentSnapshot<UserModel> snapshot = await doc.get();

    return snapshot.data();
  }

  static String _getFriendlyMessage(String code) {
    switch (code) {
      case 'user-not-found':
        return 'No user found with this email.';
      case 'wrong-password':
        return 'Wrong password provided.';
      case 'invalid-email':
        return 'The email address is invalid.';
      case 'email-already-in-use':
        return 'This email is already registered.';
      case 'weak-password':
        return 'Password is too weak (at least 6 characters).';
      case 'operation-not-allowed':
        return 'Email/password sign-in is not enabled in Firebase.';
      default:
        return 'Authentication failed ($code). Please try again.';
    }
  }
}