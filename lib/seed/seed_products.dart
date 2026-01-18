import 'package:cloud_firestore/cloud_firestore.dart';

class SeedProducts {
  static final List<Map<String, dynamic>> products = [
    // Sales
    {'id': 'Glass Cup__assets/sales1.jpeg', 'name': 'Glass Cup', 'price': 4.99, 'imageUrl': 'assets/sales1.jpeg'},
    {'id': 'Disney Cup__assets/sales2.jpeg', 'name': 'Disney Cup', 'price': 9.50, 'imageUrl': 'assets/sales2.jpeg'},
    {'id': 'Glass Cup__assets/sales3.jpeg', 'name': 'Glass Cup', 'price': 12.00, 'imageUrl': 'assets/sales3.jpeg'},
    {'id': 'Ceramic Cup__assets/sales4.jpeg', 'name': 'Ceramic Cup', 'price': 5.75, 'imageUrl': 'assets/sales4.jpeg'},

    // Coffee
    {'id': 'Royal Roast Bundle__assets/coffee1.jpeg', 'name': 'Royal Roast Bundle', 'price': 7.00, 'imageUrl': 'assets/coffee1.jpeg'},
    {'id': 'Brew & Smile Package__assets/coffee2.jpeg', 'name': 'Brew & Smile Package', 'price': 10.00, 'imageUrl': 'assets/coffee2.jpeg'},
    {'id': 'Morning Starter Pack__assets/coffee3.jpeg', 'name': 'Morning Starter Pack', 'price': 5.50, 'imageUrl': 'assets/coffee3.jpeg'},
    {'id': 'Daily Coffee Pack__assets/coffee4.jpeg', 'name': 'Daily Coffee Pack', 'price': 4.50, 'imageUrl': 'assets/coffee4.jpeg'},

    // Packages
    {'id': 'Elite Brew Set__assets/packages1.jpeg', 'name': 'Elite Brew Set', 'price': 18.99, 'imageUrl': 'assets/packages1.jpeg'},
    {'id': 'Sweet Brew Cups__assets/packages2.jpeg', 'name': 'Sweet Brew Cups', 'price': 20.00, 'imageUrl': 'assets/packages2.jpeg'},
    {'id': 'Warm Moments Set__assets/packages3.jpeg', 'name': 'Warm Moments Set', 'price': 19.00, 'imageUrl': 'assets/packages3.jpeg'},
    {'id': 'Cozy Coffee Collection__assets/packages4.jpeg', 'name': 'Cozy Coffee Collection', 'price': 30.00, 'imageUrl': 'assets/packages4.jpeg'},

    // Stanley
    {'id': 'Stanley Classic Tumbler__assets/stanley1.jpeg', 'name': 'Stanley Classic Tumbler', 'price': 18.99, 'imageUrl': 'assets/stanley1.jpeg'},
    {'id': 'Stanley Thermal Tumbler__assets/stanley2.jpeg', 'name': 'Stanley Thermal Tumbler', 'price': 20.00, 'imageUrl': 'assets/stanley2.jpeg'},
    {'id': 'Stanley Minimal Style Cup__assets/stanley3.jpeg', 'name': 'Stanley Minimal Style Cup', 'price': 19.00, 'imageUrl': 'assets/stanley3.jpeg'},
    {'id': 'Stanley Outdoor Drink Cup__assets/stanley4.jpeg', 'name': 'Stanley Outdoor Drink Cup', 'price': 30.00, 'imageUrl': 'assets/stanley4.jpeg'},

    // Disney cups
    {'id': 'Disney Magic Ceramic Cup__assets/diseny1.jpeg', 'name': 'Disney Magic Ceramic Cup', 'price': 18.99, 'imageUrl': 'assets/diseny1.jpeg'},
    {'id': 'Disney Pop Art Cup__assets/diseny2.jpeg', 'name': 'Disney Pop Art Cup', 'price': 20.00, 'imageUrl': 'assets/diseny2.jpeg'},
    {'id': 'Happy Disney Moments Mug__assets/diseny3.jpeg', 'name': 'Happy Disney Moments Mug', 'price': 19.00, 'imageUrl': 'assets/diseny3.jpeg'},
    {'id': 'Timeless Disney Cup__assets/diseny4.jpeg', 'name': 'Timeless Disney Cup', 'price': 30.00, 'imageUrl': 'assets/diseny4.jpeg'},

    // Ceramic cups
    {'id': 'Minimalist Ceramic Cup__assets/ceramic1.jpeg', 'name': 'Minimalist Ceramic Cup', 'price': 18.99, 'imageUrl': 'assets/ceramic1.jpeg'},
    {'id': 'Handmade Look Ceramic Cup__assets/ceramic2.jpeg', 'name': 'Handmade Look Ceramic Cup', 'price': 20.00, 'imageUrl': 'assets/ceramic2.jpeg'},
    {'id': 'Pure Style Ceramic Cup__assets/ceramic3.jpeg', 'name': 'Pure Style Ceramic Cup', 'price': 19.00, 'imageUrl': 'assets/ceramic3.jpeg'},
    {'id': 'Timeless Ceramic Mug__assets/ceramic4.jpeg', 'name': 'Timeless Ceramic Mug', 'price': 30.00, 'imageUrl': 'assets/ceramic4.jpeg'},

    // What’s New
    {'id': 'Noble Sip__assets/WIN1.jpeg', 'name': 'Noble Sip', 'price': 10.99, 'imageUrl': 'assets/WIN1.jpeg'},
    {'id': 'Happy Mug__assets/WIN2.jpeg', 'name': 'Happy Mug', 'price': 14.00, 'imageUrl': 'assets/WIN2.jpeg'},
    {'id': 'Cozy Moments Mug__assets/WIN3.jpeg', 'name': 'Cozy Moments Mug', 'price': 11.50, 'imageUrl': 'assets/WIN3.jpeg'},
    {'id': 'Daily Roast__assets/WIZ4.jpeg', 'name': 'Daily Roast', 'price': 6.50, 'imageUrl': 'assets/WIZ4.jpeg'},

    // Accessories
    {'id': 'Eco Glass Sip__assets/accessories1.jpeg', 'name': 'Eco Glass Sip', 'price': 1.99, 'imageUrl': 'assets/accessories1.jpeg'},
    {'id': 'Sip Charm__assets/accessories2.jpeg', 'name': 'Sip Charm', 'price': 3.50, 'imageUrl': 'assets/accessories2.jpeg'},
    {'id': 'GlassMix Spoon__assets/accessories3.jpeg', 'name': 'GlassMix Spoon', 'price': 2.00, 'imageUrl': 'assets/accessories3.jpeg'},
    {'id': 'Crystal Sip Coaster__assets/accessories4.jpeg', 'name': 'Crystal Sip Coaster', 'price': 3.75, 'imageUrl': 'assets/accessories4.jpeg'},
    {'id': 'Pure Glass Base__assets/accessories5.jpeg', 'name': 'Pure Glass Base', 'price': 4.00, 'imageUrl': 'assets/accessories5.jpeg'},
    {'id': 'Elegant Sip Plate__assets/accessories6.jpeg', 'name': 'Elegant Sip Plate', 'price': 3.75, 'imageUrl': 'assets/accessories6.jpeg'},
    {'id': 'Calm Brew Cloth__assets/accessories7.jpeg', 'name': 'Calm Brew Cloth', 'price': 2.00, 'imageUrl': 'assets/accessories7.jpeg'},
    {'id': 'BrewWood Base__assets/accessories8.jpeg', 'name': 'BrewWood Base', 'price': 7.75, 'imageUrl': 'assets/accessories8.jpeg'},
  ];

  static Future<void> seedToFirestore() async {
    final col = FirebaseFirestore.instance.collection('products');
    final batch = FirebaseFirestore.instance.batch();

    for (final p in products) {
      final id = p['id'] as String;
      final name = p['name'] as String;

      final docRef = col.doc(id);
      batch.set(docRef, {
        'name': name,
        'nameLower': name.toLowerCase(),
        'price': p['price'],
        'imageUrl': p['imageUrl'],
        'createdAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));
    }

    await batch.commit();
  }
}
