import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class AppState {
  static final ValueNotifier<List<Map<String, dynamic>>> favorites =
  ValueNotifier<List<Map<String, dynamic>>>([]);

  static final List<Map<String, dynamic>> cart = [];

  static StreamSubscription<QuerySnapshot<Map<String, dynamic>>>? _favSub;
  static String? _boundUid;

  static String _keyOf(Map<String, dynamic> item) {
    final id = item['id'];
    if (id != null && id.toString().trim().isNotEmpty) return id.toString();
    return (item['name'] ?? '').toString();
  }

  static void bindFavoritesListener() {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      _favSub?.cancel();
      _favSub = null;
      _boundUid = null;
      favorites.value = [];
      return;
    }

    if (_boundUid == user.uid && _favSub != null) return;

    _favSub?.cancel();
    _boundUid = user.uid;

    final favRef = FirebaseFirestore.instance
        .collection('users')
        .doc(user.uid)
        .collection('favorites');

    _favSub = favRef.orderBy('createdAt', descending: true).snapshots().listen(
          (snap) {
        favorites.value = snap.docs.map((d) => d.data()).toList();
      },
    );
  }

  static Future<void> toggleFavorite(Map<String, dynamic> product) async {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      final list = List<Map<String, dynamic>>.from(favorites.value);
      final key = _keyOf(product);
      final exists = list.any((p) => _keyOf(p) == key);
      if (exists) {
        list.removeWhere((p) => _keyOf(p) == key);
      } else {
        list.add(product);
      }
      favorites.value = list;
      return;
    }

    final key = _keyOf(product);
    final docRef = FirebaseFirestore.instance
        .collection('users')
        .doc(user.uid)
        .collection('favorites')
        .doc(key);

    final doc = await docRef.get();

    if (doc.exists) {
      await docRef.delete();
    } else {
      await docRef.set({
        'id': key,
        'name': product['name'] ?? '',
        'price': product['price'] ?? '',
        'imageUrl': product['imageUrl'] ?? product['image'] ?? '',
        'createdAt': FieldValue.serverTimestamp(),
      });
    }
  }

  static void addToCart(BuildContext context, Map<String, dynamic> item) {
    final key = _keyOf(item);
    final qtyToAdd = (item['quantity'] ?? 1) as int;

    final index = cart.indexWhere((x) => _keyOf(x) == key);

    if (index != -1) {
      final currentQty = (cart[index]['quantity'] ?? 1) as int;
      cart[index]['quantity'] = currentQty + qtyToAdd;
    } else {
      item['quantity'] = qtyToAdd;
      cart.add(item);
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("${item['name']} added to cart!")),
    );
  }

  static void removeFromCartByKey(String key) {
    cart.removeWhere((x) => _keyOf(x) == key);
  }

  static void clearCart() {
    cart.clear();
  }
}
