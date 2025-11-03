import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:taskapi/data/items_data.dart';
import 'package:taskapi/ui/custom_widgets/item_container.dart';

class Cart extends StatefulWidget {
  const Cart({super.key});

  @override
  State<Cart> createState() => _CartState();
}

class _CartState extends State<Cart> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      Provider.of<ItemsDatas>(context, listen: false).loadSavedItems();
    });
  }

  @override
  Widget build(BuildContext context) {
    var itemProvider = Provider.of<ItemsDatas>(context);
    return Scaffold(
      appBar: AppBar(),
      body: ListView.builder(
        itemCount: itemProvider.cart.length,
        itemBuilder: (BuildContext context, int index) {
          var item = itemProvider.cart[index];
          return Card(
            child: ListTile(
              leading: Image(
                image: NetworkImage(item['image']),
                fit: BoxFit.contain,
              ),
              title: Text(item['category']),
              subtitle: Text('\$${item['price']}'),
              trailing: IconButton(
                icon: Icon(Icons.remove_circle),
                onPressed: () {
                  itemProvider.removeItem(item);
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
