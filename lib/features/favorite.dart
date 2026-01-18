import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:untitled3/app_state.dart';

class FavoritesPage extends StatelessWidget {
  final ValueNotifier<List<Map<String, dynamic>>> favoritesNotifier;
  final Function(Map<String, dynamic>) onRemove;

  const FavoritesPage({
    super.key,
    required this.favoritesNotifier,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<List<Map<String, dynamic>>>(
      valueListenable: favoritesNotifier,
      builder: (context, favorites, _) {
        return Dialog(
     backgroundColor:Color.fromARGB(0, 121, 39, 39),
      insetPadding: EdgeInsets.all(19),
      child: Stack(
      clipBehavior: Clip.none,
       children: [
     Container(
     decoration: BoxDecoration(
     color: Colors.white,
     borderRadius: BorderRadius.circular(16),
     ),
     child: Column(
     mainAxisSize: MainAxisSize.min,
     children: [
    ///////////////////////////header//////////////////////////////
     Container(
     width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: 7),
      decoration: BoxDecoration(
       color: Colors.lime[900],
       borderRadius: BorderRadius.only(
       topLeft: Radius.circular(16),
       topRight: Radius.circular(16),
        ),
        ),
        child: Center(
        child: Text('My Favorites',
         style: GoogleFonts.alegreya(
         fontSize: 16,
         color: Colors.white,
         fontWeight: FontWeight.bold,
          ),
          ),
          ),
           ),

           SizedBox(height: 12),

            //////////////////////////favorites list/////////////////////////////////
          favorites.isEmpty ? Padding(
          padding: EdgeInsets.all(20),
          child: Text('No favorites yet!',
          style: TextStyle(
          color: Color.fromARGB(122, 85, 79, 79),
            fontSize: 16,
            ),
               ),
           ) : ListView.builder(
             shrinkWrap: true,
             itemCount: favorites.length,
             itemBuilder: (context, index) {
             final item = favorites[index];

              final image = (item['imageUrl'] ?? item['image'] ?? '').toString();
             final name = (item['name'] ?? '').toString();
              final price = (item['price'] ?? '').toString();

              final key = (item['id'] ?? item['name']).toString();

              return Padding(
              padding: EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 8,
              ),
              child: Row(
              children: [
               ///////////////////////product image//////////////////////////////
              ClipRRect(
               borderRadius: BorderRadius.circular(10),
                child: image.startsWith('http') ? Image.network(
                image,
                width: 55,
                 height: 55,
                  fit: BoxFit.cover,
                  ) : Image.asset(
                    image,
                   width: 55,
                   height: 55,
                    fit: BoxFit.cover,
                     ),
                      ),

                     SizedBox(width: 12),

                     ///////////////////////////product details//////////////////////
                      Expanded(
                       child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                      Text( name,
                      style: GoogleFonts.alegreya(
                       fontSize: 14,
                        fontWeight: FontWeight.bold,
                         ),
                         ),
                         SizedBox(height: 4),
                        Text(
                          _formatPriceToShekel(price),
                           style: TextStyle(
                            fontSize: 13,
                              color: Colors.green[700],
                             ),
                             ),
                              ],
                              ),
                              ),

                        SizedBox(width: 10),

                        ////////////////////add to cart/////////////////////////
                       GestureDetector(
                       onTap: () {
                       AppState.addToCart(context, {
                        'id': key,
                         'name': name,
                         'price': price,
                          'imageUrl': image,
                           'quantity': 1,
                            });
                            },
                            child: Icon(
                            Icons.shopping_cart,
                             color: Colors.green[700],
                              size: 26,
                             ),
                              ),

                             SizedBox(width: 10),

                      ///////////////////////delete///////////////////////////
                    GestureDetector(
                     onTap: () {
                     onRemove(item);

                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('$name removed from favorites!'),),);
                                },
                        child: Icon(
                         Icons.delete,
                        color: Color.fromARGB(255, 160, 33, 33),
                         size: 26,
                         ),),
                            ],),
                        );
                      },
                    ),

       SizedBox(height: 10),
                  ],
                ),
              ),

              ///////////////////////close icon////////////////////////////
              Positioned(
                top: -10,
                right: -8,
                child: GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child:CircleAvatar(
                    radius: 10,
                    backgroundColor: Color.fromARGB(255, 148, 26, 26),
                    child: Icon(Icons.close, size: 14, color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  String _formatPriceToShekel(String priceText) {
    final cleaned = priceText
        .replaceAll('Price:', '')
        .replaceAll('\$', '')
        .replaceAll('₪', '')
        .trim();

    final numVal = double.tryParse(cleaned);
    if (numVal == null) return priceText;
    return '${numVal.toStringAsFixed(2)} ₪';
  }
}
