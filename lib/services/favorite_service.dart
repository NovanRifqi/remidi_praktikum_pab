import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FavoriteService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  String? get _uid => _auth.currentUser?.uid;

  CollectionReference get _favoritesRef =>
      _firestore.collection('users').doc(_uid).collection('favorites');

  Future<void> addFavorite(int id, String title) async {
    if (_uid == null) return;
    await _favoritesRef.doc(id.toString()).set({
      'id': id,
      'title': title,
      'savedAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> removeFavorite(int id) async {
    if (_uid == null) return;
    await _favoritesRef.doc(id.toString()).delete();
  }

  Stream<List<Map<String, dynamic>>> getFavoritesStream() {
    if (_uid == null) return Stream.value([]);
    return _favoritesRef
        .orderBy('savedAt', descending: true)
        .snapshots()
        .map((snap) =>
            snap.docs.map((d) => d.data() as Map<String, dynamic>).toList());
  }

  Future<bool> isFavorite(int id) async {
    if (_uid == null) return false;
    final doc = await _favoritesRef.doc(id.toString()).get();
    return doc.exists;
  }
}
