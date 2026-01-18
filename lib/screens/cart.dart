import 'package:flutter/material.dart';
import 'package:untitled3/app_state.dart';
import 'package:untitled3/features/checkout.dart';

class CartPage extends StatefulWidget {
  final List<Map<String, dynamic>> cart;

  const CartPage({super.key, required this.cart});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  @override
  Widget build(BuildContext context) {
    final total = _calcTotal();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.lime[900],
        title:  Text('Your Cart'),
        actions: [
          if (widget.cart.isNotEmpty)
            IconButton(
              icon:  Icon(Icons.delete_forever),
              onPressed: _confirmClearCart,
            ),
        ],
      ),
      body: widget.cart.isEmpty ? _emptyCart() : Column(
        children: [
          Expanded(child: _cartList()),
          _totalSection(total),
        ],),
    );}

  Widget _emptyCart() {
    return Center(
      child: Column(mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.shopping_cart_outlined,
              size: 60, color: Colors.grey.shade400),
          SizedBox(height: 16),
          Text('Your cart is empty',
              style: TextStyle(fontSize: 18, color: Colors.grey.shade600)),
        ],
      ),
    );
  }

  Widget _cartList() {
    return ListView.builder(
      itemCount: widget.cart.length,
      itemBuilder: (context, index) {
        final item = widget.cart[index];

        final image = (item['imageUrl'] ?? item['image'] ?? '').toString();
        final name = (item['name'] ?? '').toString();
        final priceText = (item['price'] ?? '').toString();
        final qty = (item['quantity'] ?? 1) as int;

        final unitPrice = _parsePrice(priceText);
        final subtotal = unitPrice * qty;

        return Card(margin:  EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          child: ListTile(
            leading: image.startsWith('http')
                ? Image.network(image,
                width: 55, height: 55, fit: BoxFit.cover)
                : Image.asset(image,
                width: 55, height: 55, fit: BoxFit.cover),
            title: Text(name),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(priceText),
                Text('Subtotal: ${subtotal.toStringAsFixed(2)}\$'),
              ],
            ),
            trailing: Column(
              children: [
                Row(mainAxisSize: MainAxisSize.min,
                  children: [IconButton(
                      icon:  Icon(Icons.remove, size: 18),
                      onPressed: () => _decrease(index),
                    ),
                    Text('$qty'),
                    IconButton(icon:  Icon(Icons.add, size: 18),
                      onPressed: () => _increase(index),
                    ),],),
                IconButton(
                  icon: Icon(Icons.delete, color: Colors.red.shade400),
                  onPressed: () => _removeItem(index),
                ),],),
          ),);
      },);
  }

  Widget _totalSection(double total) {
    return Container(
      padding:  EdgeInsets.all(14),
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: Colors.grey.shade300)),
      ),
      child: Column(
        children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Total',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              Text('${total.toStringAsFixed(2)}\$',
                  style: TextStyle(
                      fontSize: 16, fontWeight: FontWeight.bold)),
            ],
          ),
         SizedBox(height: 12),
          SizedBox(width: double.infinity,
            child: ElevatedButton(style: ElevatedButton.styleFrom(
                backgroundColor: Colors.lime[900],
                padding: EdgeInsets.symmetric(vertical: 14),
              ),
              onPressed: _openCheckout,
              child:  Text('Checkout',
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
            ),),
        ],),
    );}

  void _openCheckout() {
    showDialog(context: context,
      barrierDismissible: false,
      builder: (_) => CheckoutPage(cart: widget.cart),
    );}

  double _calcTotal() {
    double sum = 0;
    for (final item in widget.cart) {
      sum += _parsePrice(item['price']) * ((item['quantity'] ?? 1) as int);
    }
    return sum;
  }

  double _parsePrice(dynamic price) {
    return double.tryParse(
      price.toString().replaceAll(RegExp(r'[^\d.]'), ''),
    ) ?? 0.0;
  }

  void _increase(int index) {
    setState(() {
      widget.cart[index]['quantity'] =
          ((widget.cart[index]['quantity'] ?? 1) as int) + 1;
    });
  }

  void _decrease(int index) {
    setState(() {
      final qty = widget.cart[index]['quantity'] ?? 1;
      if (qty <= 1) {
        widget.cart.removeAt(index);
      } else {
        widget.cart[index]['quantity'] = qty - 1;
      }
    });
  }

  void _removeItem(int index) {
    setState(() => widget.cart.removeAt(index));
  }

  void _confirmClearCart() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title:  Text('Clear Cart'),
        content:  Text('Remove all items from cart?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child:  Text('Cancel'),
          ),
          TextButton(onPressed: () {
              AppState.clearCart();
              setState(() {});
              Navigator.pop(context);
            },
            child: Text('Clear', style: TextStyle(color: Colors.red)),
          ),],
      ),);
  }
}