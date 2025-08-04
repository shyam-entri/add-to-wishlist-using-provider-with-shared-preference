import 'package:flutter/material.dart';

class EmptyWishlistWidget extends StatelessWidget {
  const EmptyWishlistWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: double.maxFinite,
      width: double.maxFinite,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.network(
            'https://printmont.com/img/no_wish_list.png',
            height: 250,
            fit: BoxFit.cover,
          ),

          SizedBox(height: 10),

          Text(
            "Add items to your wishlist to see them here",
            style: TextStyle(fontSize: 16, color: Colors.grey),
          ),
        ],
      ),
    );
  }
}
