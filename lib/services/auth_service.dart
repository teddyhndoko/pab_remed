import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // ===========================
  // REGISTER
  // ===========================
  Future<UserCredential> register({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      UserCredential credential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      await _firestore.collection("users").doc(credential.user!.uid).set({
        "uid": credential.user!.uid,
        "name": name,
        "email": email,
        "instagram": "@space_user",
        "photo": "https://cdn-icons-png.flaticon.com/512/3135/3135715.png",
        "createdAt": Timestamp.now(),
      });

      return credential;
    } on FirebaseAuthException catch (e) {
      throw Exception(e.message);
    }
  }

  // ===========================
  // LOGIN
  // ===========================
  Future<UserCredential> login({
    required String email,
    required String password,
  }) async {
    try {
      UserCredential credential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      final prefs = await SharedPreferences.getInstance();

      await prefs.setBool("isLogin", true);

      return credential;
    } on FirebaseAuthException catch (e) {
      throw Exception(e.message);
    }
  }

  // ===========================
  // RESET PASSWORD
  // ===========================
  Future<void> resetPassword(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email);
    } on FirebaseAuthException catch (e) {
      throw Exception(e.message);
    }
  }

  // ===========================
  // LOGOUT
  // ===========================
  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.clear();

    await _auth.signOut();
  }

  // ===========================
  // CURRENT USER
  // ===========================
  User? get currentUser => _auth.currentUser;

  // ===========================
  // GET USER DATA
  // ===========================
  Future<DocumentSnapshot<Map<String, dynamic>>> getUserData() async {
    return await _firestore
        .collection("users")
        .doc(_auth.currentUser!.uid)
        .get();
  }
}
