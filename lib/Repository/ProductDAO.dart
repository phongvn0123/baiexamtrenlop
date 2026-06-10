import '../models/product.dart';

class ProductDAO {
  final List<Product> products = [
    Product(
      id: 1,
      name: "Logitech G300S",
      price: 300000,
      discountPercent: 20,
      starNumber: 4.5,
      image: "assets/imagine/so5.jpg",
    ),
    Product(
      id: 2,
      name: "Logitech G102",
      price: 450000,
      discountPercent: 10,
      starNumber: 4.7,
      image: "assets/imagine/so6.jpg",
    ),
  ];

  List<Product> getAllProduct() {
    return products;
  }

  List<Product> findProductByName(String keyword) {
    return products.where((p) {
      return p.name
          .toLowerCase()
          .contains(keyword.toLowerCase());
    }).toList();
  }
}