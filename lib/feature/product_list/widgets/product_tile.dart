import 'package:flutter/material.dart';
import 'package:local_storage_sample/feature/product_list/model/product_model.dart';
import 'package:local_storage_sample/feature/product_list/provider/wishlist_provider.dart';
import 'package:provider/provider.dart';

class ProductTile extends StatelessWidget {
  final ProductModel productModel;

  const ProductTile({super.key, required this.productModel});

  @override
  Widget build(BuildContext context) {
    return Consumer<WishlistProvider>(
      builder: (context, wishlistProvider, _) {
        final isWishlisted = wishlistProvider.isInWishlist(productModel.id);

        return Card(
          margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: ListTile(
            contentPadding: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
            leading: ClipRRect(
              borderRadius: BorderRadiusGeometry.circular(8),
              child: Image.network(
                productModel.image,
                height: 60.0,
                width: 60.0,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    height: 60.0,
                    width: 60.0,
                    color: Colors.grey[300],
                    child: Icon(Icons.image, color: Colors.grey[600]),
                  );
                },
              ),
            ),

            title: Text(
              productModel.name,
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
            ),

            subtitle: Text(
              '\$${productModel.price.toStringAsFixed(2)}',
              style: TextStyle(
                color: Colors.green,
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),
            ),

            trailing: IconButton(
              onPressed: () {
                wishlistProvider.toggleWishlistItem(productModel);

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      isWishlisted
                          ? '${productModel.name} removed from wishlist'
                          : '${productModel.name} added to wishlist',
                    ),
                    duration: Duration(seconds: 2),
                    backgroundColor: isWishlisted
                        ? Colors.orange
                        : Colors.green,
                  ),
                );
              },
              icon: Icon(
                isWishlisted ? Icons.favorite : Icons.favorite_border,
                color: isWishlisted ? Colors.red : null,
              ),
            ),
          ),
        );
      },
    );
  }
}
