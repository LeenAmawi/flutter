import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class CheckoutPage extends StatefulWidget {
  final List<Map<String, dynamic>> cart;

  const CheckoutPage({
    super.key,
    required this.cart,
  });

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  final _formKey = GlobalKey<FormState>();

  final fullNameController = TextEditingController();
  final addressController = TextEditingController();
  final phone1Controller = TextEditingController();
  final phone2Controller = TextEditingController();

  String city = 'Jenin';

  final List<String> cities = ['Ramallah', 'Nablus', 'Hebron', 'Bethlehem',
    'Gaza', 'Jenin', 'Tulkarm', 'Qalqilya', 'Salfit', 'Jericho', 'Tubas', 'Jerusalem',];

  double _parsePrice(dynamic price) {
    return double.tryParse(
      price.toString().replaceAll(RegExp(r'[^\d.]'), ''),
    ) ??
        0.0;
  }

  double _calcTotal() {
    double sum = 0;
    for (final item in widget.cart) {
      final price = _parsePrice(item['price']);
      final qty = item['quantity'] ?? 1;
      sum += price * qty;
    }
    return sum;
  }

  Future<void> _submitOrder() async {
    if (!_formKey.currentState!.validate()) return;

    final user = FirebaseAuth.instance.currentUser;

    try {
      await FirebaseFirestore.instance.collection('orders').add({
        'userId': user?.uid,
        'isGuest': user == null,
        'fullName': fullNameController.text.trim(),
        'city': city,
        'address': addressController.text.trim(),
        'phone1': phone1Controller.text.trim(),
        'phone2': phone2Controller.text.trim(),
        'total': _calcTotal(),
        'items': widget.cart,
        'createdAt': Timestamp.now(),
      });

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
         SnackBar(content: Text('Order placed successfully '),
          backgroundColor: Colors.green,
        ),);

      Navigator.pop(context);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Failed to place order\n$e'),
          backgroundColor: Colors.red,
        ),);
    }}

  Widget _field(String label, TextEditingController c,
      {bool optional = false}) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 6),
      child: TextFormField(controller: c,
        validator: (v) {
          if (!optional && (v == null || v.isEmpty)) {
            return 'Please enter $label';
          }
          return null;
        },
        decoration: InputDecoration(labelText: label,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
        ),),
    );}

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: EdgeInsets.all(20),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: SingleChildScrollView(
        child: Form(key: _formKey,
          child: Column(mainAxisSize: MainAxisSize.min,
            children: [
              Container(width: double.infinity,
                padding: EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.lime[900],
                  borderRadius:
                   BorderRadius.vertical(top: Radius.circular(16)),
                ),
                child:  Text('Checkout',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold),
                ),),
              _field('Full Name', fullNameController),

              Padding(padding:
               EdgeInsets.symmetric(horizontal: 20, vertical: 6),
                child: DropdownButtonFormField<String>(
                  value: city,
                  items: cities.map((c) => DropdownMenuItem(value: c, child: Text(c)),).toList(),

                  onChanged: (v) => setState(() => city = v!),
                  decoration: InputDecoration(labelText: 'City',
                    border: OutlineInputBorder(),
                  ),),),

              _field('Address', addressController),
              _field('Phone Number', phone1Controller),
              _field('Phone Number 2 (Optional)', phone2Controller,optional: true),

              SizedBox(height: 10),

              Text('Total: \$${_calcTotal().toStringAsFixed(2)}',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),

              SizedBox(height: 14),

              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Row(children: [
                    Expanded(
                      child: ElevatedButton(style: ElevatedButton.styleFrom(
                       backgroundColor: Colors.grey),
                        onPressed: () => Navigator.pop(context),
                        child:  Text('Cancel'),
                      ),),
                     SizedBox(width: 10),
                    Expanded(
                      child: ElevatedButton(
                      onPressed: _submitOrder,
                      child: Text('Confirm Order'),
                      ),),
                  ],),
              ),],
          ),),
      ),);
  }
}