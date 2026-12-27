import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/meal_model.dart';

class FavoritesService {
  // Every user has their own list: users/{uid}/favorites/{mealId}
  CollectionReference<Map<String, dynamic>> get _favorites => FirebaseFirestore
      .instance
      .collection('users')
      .doc(FirebaseAuth.instance.currentUser!.uid)
      .collection('favorites');

  Future<void> signIn() async {
    await FirebaseAuth.instance.signInAnonymously();
  }

  Stream<List<Meal>> loadFavorites() {
    return _favorites.snapshots().map(
      (snapshot) =>
          snapshot.docs.map((doc) => Meal.fromJson(doc.data())).toList(),
    );
  }

  Future<void> addFavorite(Meal meal) async {
    await _favorites.doc(meal.id).set(meal.toJson());
  }

  Future<void> removeFavorite(Meal meal) async {
    await _favorites.doc(meal.id).delete();
  }
}
