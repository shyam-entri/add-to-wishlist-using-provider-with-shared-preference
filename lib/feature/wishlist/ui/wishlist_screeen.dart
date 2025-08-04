import 'package:flutter/material.dart';
import 'package:local_storage_sample/feature/product_list/provider/wishlist_provider.dart';
import 'package:local_storage_sample/feature/wishlist/widgets/empty_wishlist_widget.dart';
import 'package:provider/provider.dart';

class WishlistScreeen extends StatelessWidget {
  const WishlistScreeen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Wishlist'), centerTitle: true),

      body: Consumer<WishlistProvider>(
        builder: (context, wishlistProvider, _) {
          if (wishlistProvider.wishlistItems.isEmpty) {
            return EmptyWishlistWidget();
          }

          return ListView.builder(
            itemCount: wishlistProvider.wishlistItems.length,
            itemBuilder: (context, index) {
              final products = wishlistProvider.wishlistItems[index];

              return Card(
                margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: ListTile(
                  contentPadding: EdgeInsets.symmetric(
                    vertical: 8,
                    horizontal: 16,
                  ),
                  leading: ClipRRect(
                    borderRadius: BorderRadiusGeometry.circular(8),
                    child: Image.network(
                      products.image,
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
                    products.name,
                    style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                  ),

                  subtitle: Text(
                    products.price.toStringAsFixed(2),
                    style: TextStyle(
                      color: Colors.green,
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  trailing: IconButton(
                    onPressed: () {
                      wishlistProvider.removeFromWishlist(products.id);

                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            '${products.name} removed from wishlist',
                          ),
                          duration: Duration(seconds: 2),
                          backgroundColor: Colors.orange,
                        ),
                      );
                    },
                    icon: Icon(Icons.delete, color: Colors.red),
                  ),
                  onTap: () {
                    wishlistProvider.removeFromWishlist(products.id);

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('${products.name} removed from wishlist'),
                        duration: Duration(seconds: 2),
                        backgroundColor: Colors.orange,
                      ),
                    );
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
