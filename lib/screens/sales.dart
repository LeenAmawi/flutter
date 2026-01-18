import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'home.dart';

import 'package:untitled3/app_state.dart';

class SalesPage extends StatelessWidget {
  const SalesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: buildAppBar(context),
      body: Padding(
        padding:EdgeInsets.all(12),
        child: Column(
          children: [
            //////////////////////R1/////////////////////////////
            Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children:[
                SaleCard(
                  title: 'Glass Cup',
                  price: 4.99,
                  imagePath: 'assets/sales1.jpeg',
                ),
                SaleCard(
                  title: 'Disney Cup',
                  price: 9.50,
                  imagePath: 'assets/sales2.jpeg',
                ),
              ],
            ),
            SizedBox(height: 20),

            //////////////////R2//////////////////////////////////////////////////
            Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children:[
                SaleCard(
                  title: 'Glass Cup',
                  price: 12.00,
                  imagePath: 'assets/sales3.jpeg',
                ),
                SaleCard(
                  title: 'Ceramic Cup',
                  price: 5.75,
                  imagePath: 'assets/sales4.jpeg',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class SaleCard extends StatefulWidget {
  final String title;
  final double price;
  final String imagePath;

  const SaleCard({
    super.key,
    required this.title,
    required this.price,
    required this.imagePath,
  });

  @override
  State<SaleCard> createState() => _SaleCardState();
}

class _SaleCardState extends State<SaleCard> {
  int quantity = 1;

  String get _id => '${widget.title}__${widget.imagePath}';

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 170,
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.lime[900]!, width: 1.2),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: [
          //////////////////////////////////favourites///////////////////////////
          Align(
            alignment: Alignment.topRight,
            child: ValueListenableBuilder<List<Map<String, dynamic>>>(
              valueListenable: AppState.favorites,
              builder: (context, favorites, _) {
                final fav = favorites.any((p) => (p['id'] ?? p['name']) == _id);

                return IconButton(
                  icon: Icon(
                    fav ? Icons.favorite : Icons.favorite_border,
                    color: Colors.red,
                  ),
                  onPressed: () async {
                    await AppState.toggleFavorite({
                      'id': _id,
                      'name': widget.title,
                      'price': 'Price: ${widget.price}\$',
                      'imageUrl': widget.imagePath,
                    });
                  },
                );
              },
            ),
          ),

          //////////////////////////title/////////////////////////////////////////
          Text(
            widget.title,
            style: GoogleFonts.eduSaBeginner(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Colors.lime[900],
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 6),

          /////////////////////////////////image////////////////////////////////////
          Image.asset(
            widget.imagePath,
            height: 120,
            fit: BoxFit.cover,
            width: 120,
          ),
          SizedBox(height: 6),

          ///////////////////////////////limited quantity/////////////////////////////
          Text('Limited quantity',
            style: TextStyle(fontSize: 11, color: Colors.red[700]),
          ),
           SizedBox(height: 6),

          ///////////////////////////Price///////////////////////////////
          Text('Price: ${widget.price}\$'),

          //////////////////////////////////quantity///////////////////////////////
          Row(mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                icon: Icon(Icons.remove, size: 18),
                onPressed: () {
                  if (quantity > 1) {
                    setState(() => quantity--);
                  }
                },
              ),
              Text(quantity.toString()),
              IconButton(
                icon:Icon(Icons.add, size: 18),
                onPressed: () {
                  setState(() => quantity++);
                },
              ),
            ],
          ),

          ////////////////////cart//////////////////////////////////////////////
          ElevatedButton.icon(
            onPressed: () {
              AppState.addToCart(context, {
                'id': _id,
                'name': widget.title,
                'price': 'Price: ${widget.price}\$',
                'imageUrl': widget.imagePath,
                'quantity': quantity,
              });
            },
            icon:Icon(Icons.shopping_cart, size: 16),
            label:Text('Add to Cart'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.lime[900],
              foregroundColor: Colors.white,
              padding:EdgeInsets.symmetric(horizontal: 20, vertical: 9),
              minimumSize:Size(80, 32),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              textStyle:TextStyle(fontSize: 14),
            ),),
        ],),
    );
  }
}
