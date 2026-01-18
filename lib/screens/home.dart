import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '/features/search.dart';

// ✅ نفس طريقة المشروع الجاهز
import 'package:untitled3/app_state.dart';
import 'package:untitled3/features/favorite.dart';
import 'package:untitled3/screens/cart.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final List<String> images = const [
    'assets/ph1.jpg',
    'assets/ph2.jpg',
    'assets/ph3.jpg',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: buildAppBar(context),
      body: SafeArea(
        child: Column(
          children: [
             SizedBox(height: 20),
             Padding(padding: EdgeInsets.symmetric(horizontal: 16),
              child: Text('Sip & Style - Taste the elegance',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16),
              ),
            ),
            SizedBox(height: 20),

            SizedBox(
              height: MediaQuery.of(context).size.height * 0.35,
              child: PageView.builder(
                itemCount: images.length,
                controller: PageController(viewportFraction: 0.9),
                itemBuilder: (context, index) {
                Padding(
               padding:  EdgeInsets.symmetric(horizontal: 8),
               child: ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: Image.asset(images[index], fit: BoxFit.cover),
                    ),
                  );
                },
              ),
            ),
           SizedBox(height: 20),

            GestureDetector(
              onTap: () => Navigator.pushNamed(context, '/all'),
              child: Container(
                width: MediaQuery.of(context).size.width * 0.8,
                height: 40,
                margin: EdgeInsets.symmetric(vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.lime[900],
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Center(
                  child: Text('Sip, relax, repeat',
                    style: GoogleFonts.eduSaBeginner(
                      fontSize: 18,
                      color: Colors.white,
                    ),),
                ),),
            ),

           SizedBox(height: 20),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      buildCategoryCard(context, 'Coffee', 'assets/coffee.png', '/coffee',),

                      buildCategoryCard(context, 'Cups', 'assets/cups.png', '/cups',),
                    ],
                  ),
                  SizedBox(height: 16),

                  Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      buildCategoryCard(context, 'Sales', 'assets/sal.png', '/sales',),

                      buildCategoryCard(context, 'Packages', 'assets/pack .png', '/packages',),
                    ],),
                ],),
            ),],
        ),),
    );
  }

  Widget buildCategoryCard(
      BuildContext context,
      String title,
      String imagePath,
      String route,
      ) {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, route),
      child: Container(
        width: MediaQuery.of(context).size.width * 0.43,
        height: 120,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.shade300,
              blurRadius: 5,
              spreadRadius: 2,
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(imagePath, height: 60),
            SizedBox(height: 8),
            Text(
              title,
              style: GoogleFonts.eduSaBeginner(
              fontSize: 18,
              color: Colors.lime[900],
              ),),
          ],),
      ),);
  }
}

////////////////////////////AppBar/////////////////////////////////////
PreferredSizeWidget buildAppBar(BuildContext context) {
  return AppBar(
    automaticallyImplyLeading: false,
    backgroundColor: Colors.lime[900],
    title: Row(
      children: [
        IconButton(
          icon: Icon(Icons.menu, color: Colors.white),
          onPressed: () {Navigator.push(context, MaterialPageRoute(builder: (_) => const CategoriesPage()),);
          },
        ),
        Expanded(child: Search()),
      ],
    ),
    actions: [
      ///////////////////////////////cart////////////////////////
      IconButton(
        icon:  Icon(Icons.shopping_cart, color: Colors.white),
        onPressed: () {
          Navigator.push(context, MaterialPageRoute(builder: (_) => CartPage(cart: AppState.cart),),);
        },
      ),

      /////////////////////favorites//////////////////////////////////////////
      IconButton(
        icon:Icon(Icons.favorite, color: Colors.white),
        onPressed: () {
          showDialog(
            context: context,
            barrierColor:Color.fromRGBO(0, 0, 0, 0.6),
            builder: (_) => FavoritesPage(
              favoritesNotifier: AppState.favorites,
              onRemove: (item) async {
                await AppState.toggleFavorite(item);
              },
            ),);
        },),
        ],);
}

/////////////////////////////////categories Pag//////////////////////////
class CategoriesPage extends StatelessWidget {
  const CategoriesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Center(
          child: Text('Sip & Style Collections',
            style: GoogleFonts.pacifico(fontSize: 20, color: Colors.white),
          ),
        ),
        backgroundColor: Colors.lime[900],
      ),
      body: ListView(
        padding:  EdgeInsets.all(20),
        children: [
          ElevatedButton(
            onPressed: () => Navigator.pushReplacementNamed(context, '/home'),
            child: Icon(Icons.home),
          ),
           SizedBox(height: 30),

          ElevatedButton(
            onPressed: () => Navigator.pushNamed(context, '/cups'),
            child: Text('Cups', style: GoogleFonts.eduSaBeginner(fontSize: 18)),
          ),
          SizedBox(height: 30),

          ElevatedButton(
            onPressed: () => Navigator.pushNamed(context, '/coffee'),
            child:
            Text('Coffee', style: GoogleFonts.eduSaBeginner(fontSize: 18)),
          ),
          SizedBox(height: 30),

          ElevatedButton(
            onPressed: () => Navigator.pushNamed(context, '/packages'),
            child:
            Text('Packages', style: GoogleFonts.eduSaBeginner(fontSize: 18)),
          ),
           SizedBox(height: 30),

          ElevatedButton(
            onPressed: () => Navigator.pushNamed(context, '/sales'),
            child: Text('Sales', style: GoogleFonts.eduSaBeginner(fontSize: 18)),
          ),
          SizedBox(height: 30),

          ElevatedButton(
            onPressed: () => Navigator.pushNamed(context, '/Accessories'),
            child: Text('Accessories',
              style: GoogleFonts.eduSaBeginner(fontSize: 18),
            ),
          ),
          SizedBox(height: 30),

          ElevatedButton(
            onPressed: () => Navigator.pushNamed(context, "/What's New"),
            child: Text("What's New",
              style: GoogleFonts.eduSaBeginner(fontSize: 18),
            ),
          ),
          SizedBox(height: 30),

          //////////////account setting button////////////////////////////////////
          ElevatedButton.icon(
            onPressed: () => Navigator.pushNamed(context, '/account'),
            icon: Icon(Icons.person),
            label: Text('Account Settings',
              style: GoogleFonts.eduSaBeginner(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          SizedBox(height: 30),
        ],
      ),
    );
  }
}
