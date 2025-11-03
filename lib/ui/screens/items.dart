import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';
import 'package:taskapi/data/items_data.dart';
import 'package:taskapi/ui/custom_widgets/item_container.dart';
import 'package:taskapi/ui/screens/cart.dart';

class Items extends StatefulWidget {
  const Items({super.key});

  @override
  State<Items> createState() => _ItemsState();
}

class _ItemsState extends State<Items> {
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _feachdata();
    Future.microtask(() {
      Provider.of<ItemsDatas>(context, listen: false).loadSavedItems();
    });
  }

  @override
  Widget build(BuildContext context) {
    var itemProvider = Provider.of<ItemsDatas>(context);
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          actions: [
            Badge.count(count: itemProvider.cart.length),
            IconButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Cart()),
                );
              },
              icon: Icon(Icons.shopping_cart),
            ),
          ],
        ),
        body:
            _isLoading
                ? GridView.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                  ),
                  itemCount: 6,
                  itemBuilder: (BuildContext context, int index) {
                    return Shimmer.fromColors(
                      baseColor: Colors.grey[300]!,
                      highlightColor: Colors.grey[100]!,
                      child: Container(
                        margin: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: const Color.fromARGB(255, 250, 253, 255),
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    );
                  },
                )
                : Column(
                  children: [
                    TextField(
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        hintText: "Search",
                        prefixIcon: Icon(Icons.search),
                      ),
                      onChanged: (value) {
                        itemProvider.searchItems(value);
                      },
                    ),
                    Expanded(
                      child: GridView.builder(
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                            ),
                        itemCount: itemProvider.filteredItems.length,
                        itemBuilder: (BuildContext context, int index) {
                          return ItemContainer(
                            image: itemProvider.filteredItems[index]['image'],
                            category:
                                itemProvider.filteredItems[index]['category'],
                            price: double.parse(
                              itemProvider.filteredItems[index]['price']
                                  .toString(),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
      ),
    );
  }

  Future<void> _feachdata() async {
    try {
      final response = await http.get(
        Uri.parse('https://fakestoreapi.com/products'),
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);

        List<Map<String, dynamic>> loadedItems =
            List<Map<String, dynamic>>.from(data);

        Provider.of<ItemsDatas>(context, listen: false).setItems(loadedItems);
        setState(() {
          _isLoading = false;
        });
      } else {
        throw Exception("Failed to load items");
      }
    } catch (e) {
      debugPrint("Error fetching data: $e");
      setState(() {
        _isLoading = true;
      });
    }
  }
}
