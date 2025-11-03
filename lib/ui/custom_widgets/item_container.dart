import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:taskapi/data/items_data.dart';

class ItemContainer extends StatefulWidget {
  const ItemContainer({
    super.key,
    required this.image,
    required this.category,
    required this.price,
  });

  final String image;
  final String category;
  final double price;

  @override
  State<ItemContainer> createState() => _ItemContainerState();
}

class _ItemContainerState extends State<ItemContainer> {
  @override
  Widget build(BuildContext context) {
    var itemProvider = Provider.of<ItemsDatas>(context);
    final currentItem = {
      'image': widget.image,
      'category': widget.category,
      'price': widget.price,
    };

    var isInCart = itemProvider.cart.any(
      (item) =>
          item['image'] == widget.image &&
          item['category'] == widget.category &&
          item['price'] == widget.price,
    );

    return Stack(
      children: [
        Padding(
          padding: const EdgeInsets.all(50),
          child: Container(
            width: 120,
            height: 150,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              image: DecorationImage(
                image: NetworkImage(widget.image),
                fit: BoxFit.contain,
              ),
            ),
          ),
        ),
        Positioned(
          top: 8,
          right: 8,
          child: IconButton(
            onPressed: () {
              if (isInCart == true) {
                itemProvider.removeItem(currentItem);
                setState(() {
                  isInCart = false;
                });
              } else {
                itemProvider.addItem(currentItem);
                setState(() {
                  isInCart = true;
                });
              }
            },
            icon: Icon(isInCart ? Icons.delete : Icons.shopping_cart),
          ),
        ),
        Positioned(
          bottom: 12,
          left: 12,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.category,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '${widget.price}',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
