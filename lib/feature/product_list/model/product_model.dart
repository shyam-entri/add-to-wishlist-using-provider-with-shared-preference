class ProductModel {
  final String id;
  final String name;
  final String image;
  final double price;

  ProductModel({
    required this.id,
    required this.name,
    required this.image,
    required this.price,
  });
}

List<ProductModel> products = [
  ProductModel(
    id: '1',
    name: 'iPhone 14 Pro',
    image:
        'https://m.media-amazon.com/images/I/61XO4bORHUL._UF1000,1000_QL80_.jpg',
    price: 88000,
  ),
  ProductModel(
    id: '2',
    name: 'Samsung Galaxy S23 Ultra',
    image:
        'https://m.media-amazon.com/images/I/71goZuIha-L._UF1000,1000_QL80_.jpg',
    price: 130000,
  ),
  ProductModel(
    id: '3',
    name: 'MacBook Pro',
    image:
        'https://www.aptronixindia.com/media/catalog/product/m/a/macbook_pro_14-in_m3_silver_pure_front_open_screen__inen-1.jpg',
    price: 125000,
  ),
  ProductModel(
    id: '4',
    name: 'iPad Air',
    image:
        'https://images-cdn.ubuy.co.in/65ec3edfc866786ec21dcd94-2022-apple-10-9-inch-ipad-air-wi-fi-64gb.jpg',
    price: 60000,
  ),
  ProductModel(
    id: '5',
    name: 'AirPods Pro',
    image:
        'https://iplanet.one/cdn/shop/files/AirPods_Pro_2_PDP_Image_Position_1__en-IN.jpg?v=1727267590&width=1920',
    price: 20000,
  ),
  ProductModel(
    id: '6',
    name: 'Apple Watch',
    image:
        'https://www.apple.com/newsroom/images/product/watch/standard/Apple_watch-series7_hero_09142021_big.jpg.large.jpg',
    price: 60000,
  ),
  ProductModel(
    id: '7',
    name: 'Samsung Galaxy S23 Ultra',
    image:
        'https://m.media-amazon.com/images/I/71goZuIha-L._UF1000,1000_QL80_.jpg',
    price: 100000,
  ),
  ProductModel(
    id: '8',
    name: 'MacBook Pro',
    image:
        'https://www.aptronixindia.com/media/catalog/product/m/a/macbook_pro_14-in_m3_silver_pure_front_open_screen__inen-1.jpg',
    price: 155000,
  ),
];
