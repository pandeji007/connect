import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:connect/models/user_model.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FirestoreService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<void> createUser(UserModel user) async {
    try {
      await _firestore.collection('user').doc(user.id).set(user.toMap());
    } catch (e) {
      throw Exception('Failed To Create User: ${e.toString()}');
    }
  }
}
