import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // ---------- PROFILE ----------
  Stream<DocumentSnapshot<Map<String, dynamic>>> userProfileStream(String uid) {
    return _firestore.collection('users').doc(uid).snapshots();
  }

  /// Pakai set + merge: true supaya kalau dokumen user belum ada
  /// (misal akun lama / dibuat manual di Firebase Console),
  /// dokumen otomatis dibuat tanpa menimpa field lain yang sudah ada.
  Future<void> updateUserProfile({
    required String uid,
    required String name,
    required String instagram,
  }) async {
    await _firestore.collection('users').doc(uid).set({
      'name': name,
      'instagram': instagram,
    }, SetOptions(merge: true));
  }

  // ---------- FAVORITES ----------
  String _favDocId(String uid, String articleId) => '${uid}_$articleId';

  Future<bool> isFavorite(String uid, String articleId) async {
    final doc = await _firestore
        .collection('favorites')
        .doc(_favDocId(uid, articleId))
        .get();
    return doc.exists;
  }

  Stream<DocumentSnapshot<Map<String, dynamic>>> favoriteStatusStream(
    String uid,
    String articleId,
  ) {
    return _firestore
        .collection('favorites')
        .doc(_favDocId(uid, articleId))
        .snapshots();
  }

  Future<void> addFavorite({
    required String uid,
    required String articleId,
    required String title,
    required String imageUrl,
    required String newsSite,
  }) async {
    await _firestore
        .collection('favorites')
        .doc(_favDocId(uid, articleId))
        .set({
          'userId': uid,
          'articleId': articleId,
          'title': title,
          'imageUrl': imageUrl,
          'newsSite': newsSite,
          'addedAt': FieldValue.serverTimestamp(),
        });
  }

  Future<void> removeFavorite(String uid, String articleId) async {
    await _firestore
        .collection('favorites')
        .doc(_favDocId(uid, articleId))
        .delete();
  }

  /// Realtime list favorite milik user yang login (diurutkan terbaru di client
  /// agar tidak perlu composite index Firestore)
  Stream<List<Map<String, dynamic>>> favoritesStream(String uid) {
    return _firestore
        .collection('favorites')
        .where('userId', isEqualTo: uid)
        .snapshots()
        .map((snap) {
          final list = snap.docs.map((d) => d.data()).toList();
          list.sort((a, b) {
            final ta = a['addedAt'] as Timestamp?;
            final tb = b['addedAt'] as Timestamp?;
            if (ta == null || tb == null) return 0;
            return tb.compareTo(ta);
          });
          return list;
        });
  }
}
