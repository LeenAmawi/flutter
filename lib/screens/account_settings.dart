import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import 'changePassword.dart';
import 'welcome.dart';

class AccountSettingsPage extends StatelessWidget {
  const AccountSettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.lime[900],
        title: Text('Account Settings',
          style: GoogleFonts.alegreya(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        iconTheme: IconThemeData(color: Colors.white),
      ),
      body: user == null ?Center(child: Text('No user logged in'))
          : StreamBuilder<DocumentSnapshot<Map<String, dynamic>>>(
        stream: FirebaseFirestore.instance.collection('users').doc(user.uid).snapshots(),
        builder: (context, snapshot) {
          final data = snapshot.data?.data() ?? {};
          final phone = (data['phone'] ?? '').toString();
          final birthdate = (data['birthdate'] ?? '').toString();

          return SingleChildScrollView(
            padding:EdgeInsets.all(16),
            child: Column(
              children: [
                _sectionCard(title: 'Profile',
                  children: [
                    ListTile(
                      leading: Icon(Icons.email),
                      title: Text('Email'),
                      subtitle: Text(user.email ?? '-'),
                    ),
                     Divider(),
                    ListTile(
                      leading: Icon(Icons.phone),
                      title: Text('Phone'),
                      subtitle: Text(phone.isEmpty ? 'Not set' : phone),
                      trailing: Icon(Icons.edit, color: Colors.lime[900]),
                      onTap: () async {
                        await _editPhone(context, user.uid, phone);
                      },
                    ),
                    Divider(),
                    ListTile(
                      leading:Icon(Icons.cake),
                      title:Text('Birthdate'),
                      subtitle: Text(birthdate.isEmpty ? 'Not set' : birthdate),
                      trailing:
                      Icon(Icons.edit, color: Colors.lime[900]),
                      onTap: () async {
                        await _pickBirthdate(
                            context, user.uid, birthdate);
                      },
                    ),
                  ],
                ),
                SizedBox(height: 16),

                _sectionCard(
                  title: 'Security',
                  children: [
                    ListTile(
                      leading: Icon(Icons.lock),
                      title: Text('Change Password'),
                      onTap: () {
                        Navigator.push(context, MaterialPageRoute(builder: (_) => ChangePasswordPage(),),
                        );
                      },
                    ),
                  ],
                ),
                 SizedBox(height: 16),


                _sectionCard(   // seed products to Firestore
                  title: 'Tools',
                  children: [
                    ListTile(
                      leading: Icon(Icons.cloud_upload,
                          color: Colors.lime[900]),
                      title: Text('Seed products to Firestore'),
                      subtitle: Text('Upload all app products to /products (one time)'),
                      onTap: () async {
                        try {
                          await _seedProductsToFirestore();

                          final snap = await FirebaseFirestore.instance.collection('products').get();

                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  'Products seeded Total: ${snap.size}',
                                ),
                              ),
                            );
                          }
                        } catch (e) {
                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('Seeding failed: $e'),),
                            );
                          }}
                      },
                    ),],
                ),
                SizedBox(height: 16),

                _sectionCard(title: 'Session',
                  children: [
                    ListTile(
                      leading:Icon(Icons.logout, color: Colors.red),
                      title: Text('Log out',
                        style: TextStyle(color: Colors.red),),

                      onTap: () async {
                        await FirebaseAuth.instance.signOut();
                        Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_) =>  WelcomePage()), (route) => false,);
                      },),
                  ],),
              ],),
          );},
      ),);
  }

  static Future<void> _seedProductsToFirestore() async {
    final col = FirebaseFirestore.instance.collection('products');
    final batch = FirebaseFirestore.instance.batch();

    final products = <Map<String, dynamic>>[
      // Sales
      {'id': 'glass_cup_sales1', 'name': 'Glass Cup', 'price': 4.99, 'imageUrl': 'assets/sales1.jpeg'},
      {'id': 'disney_cup_sales2', 'name': 'Disney Cup', 'price': 9.50, 'imageUrl': 'assets/sales2.jpeg'},
      {'id': 'glass_cup_sales3', 'name': 'Glass Cup', 'price': 12.00, 'imageUrl': 'assets/sales3.jpeg'},
      {'id': 'ceramic_cup_sales4', 'name': 'Ceramic Cup', 'price': 5.75, 'imageUrl': 'assets/sales4.jpeg'},

      // Coffee
      {'id': 'royal_roast_bundle', 'name': 'Royal Roast Bundle', 'price': 7.00, 'imageUrl': 'assets/coffee1.jpeg'},
      {'id': 'brew_smile_package', 'name': 'Brew & Smile Package', 'price': 10.00, 'imageUrl': 'assets/coffee2.jpeg'},
      {'id': 'morning_starter_pack', 'name': 'Morning Starter Pack', 'price': 5.50, 'imageUrl': 'assets/coffee3.jpeg'},
      {'id': 'daily_coffee_pack', 'name': 'Daily Coffee Pack', 'price': 4.50, 'imageUrl': 'assets/coffee4.jpeg'},

      // Packages
      {'id': 'elite_brew_set', 'name': 'Elite Brew Set', 'price': 18.99, 'imageUrl': 'assets/packages1.jpeg'},
      {'id': 'sweet_brew_cups', 'name': 'Sweet Brew Cups', 'price': 20.00, 'imageUrl': 'assets/packages2.jpeg'},
      {'id': 'warm_moments_set', 'name': 'Warm Moments Set', 'price': 19.00, 'imageUrl': 'assets/packages3.jpeg'},
      {'id': 'cozy_coffee_collection', 'name': 'Cozy Coffee Collection', 'price': 30.00, 'imageUrl': 'assets/packages4.jpeg'},

      // Stanley
      {'id': 'stanley_classic_tumbler', 'name': 'Stanley Classic Tumbler', 'price': 18.99, 'imageUrl': 'assets/stanley1.jpeg'},
      {'id': 'stanley_thermal_tumbler', 'name': 'Stanley Thermal Tumbler', 'price': 20.00, 'imageUrl': 'assets/stanley2.jpeg'},
      {'id': 'stanley_minimal_style_cup', 'name': 'Stanley Minimal Style Cup', 'price': 19.00, 'imageUrl': 'assets/stanley3.jpeg'},
      {'id': 'stanley_outdoor_drink_cup', 'name': 'Stanley Outdoor Drink Cup', 'price': 30.00, 'imageUrl': 'assets/stanley4.jpeg'},

      // Disney cups
      {'id': 'disney_magic_ceramic_cup', 'name': 'Disney Magic Ceramic Cup', 'price': 18.99, 'imageUrl': 'assets/diseny1.jpeg'},
      {'id': 'disney_pop_art_cup', 'name': 'Disney Pop Art Cup', 'price': 20.00, 'imageUrl': 'assets/diseny2.jpeg'},
      {'id': 'happy_disney_moments_mug', 'name': 'Happy Disney Moments Mug', 'price': 19.00, 'imageUrl': 'assets/diseny3.jpeg'},
      {'id': 'timeless_disney_cup', 'name': 'Timeless Disney Cup', 'price': 30.00, 'imageUrl': 'assets/diseny4.jpeg'},

      // Ceramic cups
      {'id': 'minimalist_ceramic_cup', 'name': 'Minimalist Ceramic Cup', 'price': 18.99, 'imageUrl': 'assets/ceramic1.jpeg'},
      {'id': 'handmade_look_ceramic_cup', 'name': 'Handmade Look Ceramic Cup', 'price': 20.00, 'imageUrl': 'assets/ceramic2.jpeg'},
      {'id': 'pure_style_ceramic_cup', 'name': 'Pure Style Ceramic Cup', 'price': 19.00, 'imageUrl': 'assets/ceramic3.jpeg'},
      {'id': 'timeless_ceramic_mug', 'name': 'Timeless Ceramic Mug', 'price': 30.00, 'imageUrl': 'assets/ceramic4.jpeg'},

      // What’s New
      {'id': 'noble_sip', 'name': 'Noble Sip', 'price': 10.99, 'imageUrl': 'assets/WIN1.jpeg'},
      {'id': 'happy_mug', 'name': 'Happy Mug', 'price': 14.00, 'imageUrl': 'assets/WIN2.jpeg'},
      {'id': 'cozy_moments_mug', 'name': 'Cozy Moments Mug', 'price': 11.50, 'imageUrl': 'assets/WIN3.jpeg'},
      {'id': 'daily_roast', 'name': 'Daily Roast', 'price': 6.50, 'imageUrl': 'assets/WIZ4.jpeg'},

      // Accessories
      {'id': 'eco_glass_sip', 'name': 'Eco Glass Sip', 'price': 1.99, 'imageUrl': 'assets/accessories1.jpeg'},
      {'id': 'sip_charm', 'name': 'Sip Charm', 'price': 3.50, 'imageUrl': 'assets/accessories2.jpeg'},
      {'id': 'glassmix_spoon', 'name': 'GlassMix Spoon', 'price': 2.00, 'imageUrl': 'assets/accessories3.jpeg'},
      {'id': 'crystal_sip_coaster', 'name': 'Crystal Sip Coaster', 'price': 3.75, 'imageUrl': 'assets/accessories4.jpeg'},
      {'id': 'pure_glass_base', 'name': 'Pure Glass Base', 'price': 4.00, 'imageUrl': 'assets/accessories5.jpeg'},
      {'id': 'elegant_sip_plate', 'name': 'Elegant Sip Plate', 'price': 3.75, 'imageUrl': 'assets/accessories6.jpeg'},
      {'id': 'calm_brew_cloth', 'name': 'Calm Brew Cloth', 'price': 2.00, 'imageUrl': 'assets/accessories7.jpeg'},
      {'id': 'brewwood_base', 'name': 'BrewWood Base', 'price': 7.75, 'imageUrl': 'assets/accessories8.jpeg'},
    ];

    for (final p in products) {
      final id = p['id'] as String;
      final name = p['name'] as String;

      batch.set(
        col.doc(id),
        {
          'name': name,
          'nameLower': name.toLowerCase(),
          'price': p['price'],
          'imageUrl': p['imageUrl'],
          'createdAt': FieldValue.serverTimestamp(),
        },
        SetOptions(merge: true),
      );
    }

    await batch.commit();
  }

  Future<void> _editPhone(
      BuildContext context, String uid, String current) async {
    final controller = TextEditingController(text: current);

    await showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          title:  Text('Edit Phone'),
          content: TextField(controller: controller,
            keyboardType: TextInputType.phone,
            decoration:  InputDecoration(hintText: 'Enter phone number',
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text('Cancel'),),
            ElevatedButton(
              onPressed: () async {
                final newPhone = controller.text.trim();

                await FirebaseFirestore.instance.collection('users').doc(uid).set(
                  {'phone': newPhone},
                  SetOptions(merge: true),
                );

                if (ctx.mounted) Navigator.pop(ctx);

                ScaffoldMessenger.of(context).showSnackBar(
                   SnackBar(content: Text('Phone updated')),
                );
              },
              child:Text('Save'),
            ),],
        );},
    );
  }

  Future<void> _pickBirthdate(
      BuildContext context,
      String uid,
      String current,
      ) async {
    DateTime initial = DateTime(2000, 1, 1);

    if (current.isNotEmpty) {
      try {
        final parts = current.split('-');
        if (parts.length == 3) {
          final y = int.parse(parts[0]);
          final m = int.parse(parts[1]);
          final d = int.parse(parts[2]);
          initial = DateTime(y, m, d);
        }
      } catch (_) {}
    }

    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(1900, 1, 1),
      lastDate: DateTime.now(),
    );

    if (picked == null) return;

    final yyyy = picked.year.toString().padLeft(4, '0');
    final mm = picked.month.toString().padLeft(2, '0');
    final dd = picked.day.toString().padLeft(2, '0');
    final formatted = '$yyyy-$mm-$dd';

    await FirebaseFirestore.instance.collection('users').doc(uid).set(
      {'birthdate': formatted},
      SetOptions(merge: true),
    );
    ScaffoldMessenger.of(context).showSnackBar(
       SnackBar(content: Text('Birthdate updated')),
    );
  }

  Widget _sectionCard({required String title, required List<Widget> children}) {
    return Card(elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(padding:  EdgeInsets.symmetric(vertical: 10),
        child: Column(
          children: [
            Padding(padding:EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              child: Align(alignment: Alignment.centerLeft,
                child: Text(title,
                  style: GoogleFonts.alegreya(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.lime[900],),
                ),),
            ),
            ...children,
          ],),
      ),);
  }
}
