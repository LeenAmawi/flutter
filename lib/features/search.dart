import 'dart:async';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:untitled3/app_state.dart';

class Search extends StatefulWidget {
  const Search({super.key});

  @override
  State<Search> createState() => _SearchState();
}

class _SearchState extends State<Search> {
  final _controller = TextEditingController();
  Timer? _debounce;
  String _q = '';

  @override
  void dispose() {
    _debounce?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _onChanged(String v) {
    _debounce?.cancel();
    _debounce = Timer(Duration(milliseconds: 250), () {
      setState(() => _q = v.trim().toLowerCase());
    });
  }

  Query<Map<String, dynamic>> _query() {
    final col = FirebaseFirestore.instance.collection('products');

    if (_q.isEmpty) {
      return col.limit(0);
    }

    return col
        .orderBy('nameLower')
        .startAt([_q])
        .endAt(['$_q\uf8ff'])
        .limit(8);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        TextFormField(
          controller: _controller,
          onChanged: _onChanged,
          decoration: InputDecoration(
            filled: true,
            fillColor: Colors.white,
            hintText: 'Sip & Style',
            hintStyle:TextStyle(fontSize: 16, color: Colors.grey),
            suffixIcon: Icon(Icons.search, color: Colors.grey),
            contentPadding:
            EdgeInsets.only(right: 0, left: 12, top: 12, bottom: 12),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide.none,
            ),
          ),
        ),

        if (_q.isNotEmpty)
          Container(
            margin: EdgeInsets.only(top: 6),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.08),
                  blurRadius: 10,
                  spreadRadius: 2,
                ),
              ],
            ),
            child: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
              stream: _query().snapshots(),
              builder: (context, snap) {
                if (snap.connectionState == ConnectionState.waiting) {
                  return Padding(
                    padding: EdgeInsets.all(12),
                    child: Row(
                      children: [
                        SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                        SizedBox(width: 10),
                        Text('Searching...'),
                      ],
                    ),
                  );
                }

                if (snap.hasError) {
                  return Padding(
                    padding: EdgeInsets.all(12),
                    child: Text('Search error: ${snap.error}'),
                  );
                }

                final docs = snap.data?.docs ?? [];
                if (docs.isEmpty) {
                  return  Padding(
                    padding: EdgeInsets.all(12),
                    child: Text('No results'),
                  );
                }

                return ListView.separated(
                  shrinkWrap: true,
                  physics:NeverScrollableScrollPhysics(),
                  itemCount: docs.length,
                  separatorBuilder: (_, __) => Divider(height: 1, color: Colors.grey.shade200),
                  itemBuilder: (context, i) {
                    final d = docs[i];
                    final data = d.data();

                    final id = d.id;
                    final name = (data['name'] ?? '').toString();
                    final imageUrl = (data['imageUrl'] ?? '').toString();
                    final price = data['price'];

                    final product = <String, dynamic>{
                      'id': id,
                      'name': name,
                      'price': 'Price: $price\$',
                      'imageUrl': imageUrl,
                    };

                    return ListTile(
                      dense: true,
                      leading: ClipRRect(
                        borderRadius: BorderRadius.circular(6),
                        child: imageUrl.startsWith('http')
                            ? Image.network(imageUrl, width: 40, height: 40, fit: BoxFit.cover)
                            : Image.asset(imageUrl, width: 40, height: 40, fit: BoxFit.cover),
                      ),
                      title: Text(name, style:TextStyle(fontSize: 14)),
                      subtitle: Text('Price: $price\$', style:TextStyle(fontSize: 12)),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                        ///////////////////////////favorite///////////
                          ValueListenableBuilder<List<Map<String, dynamic>>>(
                            valueListenable: AppState.favorites,
                            builder: (context, favs, _) {
                              final isFav = favs.any((p) => (p['id'] ?? p['name']) == id);
                              return IconButton(
                                icon: Icon(
                                  isFav ? Icons.favorite : Icons.favorite_border,
                                  color: Colors.red,
                                  size: 20,
                                ),
                                onPressed: () async {
                                  await AppState.toggleFavorite(product);
                                },
                              );
                            },
                          ),

                         ////////////////////////////////cart////////////////////
                          IconButton(
                            icon:Icon(Icons.shopping_cart, size: 20),
                            onPressed: () {
                              AppState.addToCart(context, {
                             ...product,
                                'quantity': 1,
                              });
                            },
                          ),
                        ],
                      ),
                      onTap: () {
                        _controller.text = name;
                        setState(() => _q = '');
                      },);
                  },);
              },),
          ),],);
  }
}
