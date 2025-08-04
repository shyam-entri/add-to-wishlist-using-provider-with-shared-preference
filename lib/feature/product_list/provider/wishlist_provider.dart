import 'package:flutter/widgets.dart';
import 'package:local_storage_sample/feature/product_list/model/product_model.dart';

class WishlistProvider extends ChangeNotifier {
  final List<ProductModel> _wishlistItems = [];
  List<ProductModel> get wishlistItems => [..._wishlistItems];

  int get wishlistCount => _wishlistItems.length;

  // product is in wishlist
  bool isInWishlist(String productId) {
    return _wishlistItems.any((item) => item.id == productId);
  }

  // add to wishlist
  void toggleWishlistItem(ProductModel product) {
    if (isInWishlist(product.id)) {
      _wishlistItems.removeWhere((item) => item.id == product.id);
    } else {
      _wishlistItems.add(product);
    }
    notifyListeners();
  }

  // remove from wishlist
  void removeFromWishlist(String productId) {
    _wishlistItems.removeWhere((item) => item.id == productId);
    notifyListeners();
  }
}
