import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:local_storage_sample/feature/product_list/model/product_model.dart';
import 'package:local_storage_sample/feature/product_list/provider/wishlist_provider.dart';
import 'package:local_storage_sample/feature/product_list/widgets/product_tile.dart';
import 'package:local_storage_sample/feature/wishlist/ui/wishlist_screeen.dart';
import 'package:provider/provider.dart';

class ProductListScreen extends StatelessWidget {
  const ProductListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Products'),
        centerTitle: true,
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.favorite)),
          Consumer<WishlistProvider>(
            builder: (context, wishlistProvider, _) {
              return Stack(
                children: [
                  IconButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => WishlistScreeen(),
                        ),
                      );
                    },
                    icon: Icon(CupertinoIcons.bag),
                  ),

                  if (wishlistProvider.wishlistCount > 0)
                    Positioned(
                      right: 8,
                      top: 2,
                      child: Container(
                        constraints: BoxConstraints(
                          minHeight: 16,
                          minWidth: 16,
                        ),
                        padding: EdgeInsets.all(5),
                        decoration: BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                        ),
                        child: Text(
                          '${wishlistProvider.wishlistCount}',
                          style: TextStyle(color: Colors.white, fontSize: 12),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
        ],
        automaticallyImplyLeading: false,
      ),

      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];
          return ProductTile(productModel: product);
        },
      ),
    );
  }
}
