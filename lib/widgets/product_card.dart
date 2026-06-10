import 'package:flutter/material.dart';
import '../models/product.dart';

class ProductCard extends StatelessWidget {
  final Product product;

  const ProductCard({
    super.key,
    required this.product,
  });

  double get discountPrice {
    return product.price -
        (product.price * product.discountPercent / 100);
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(10),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                SizedBox(
                  width: 120,
                  height: 120,
                  child: Image.asset(
                    product.image,
                    fit: BoxFit.contain,
                  ),
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: Column(
                    crossAxisAlignment:
                    CrossAxisAlignment.start,

                    children: [

                      Text(
                        product.name,
                        maxLines: 2,
                        overflow:
                        TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontWeight:
                          FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),

                      const SizedBox(height: 8),

                      Row(
                        children: [

                          const SizedBox(width: 4),
                          Text(
                            product.starNumber
                                .toString(),
                          ),
                        ],
                      ),

                      const SizedBox(height: 8),

                      Text(
                        "${product.price.toInt()} đ",
                        style: const TextStyle(
                          color: Colors.grey,
                          decoration:
                          TextDecoration
                              .lineThrough,
                        ),
                      ),

                      Text(
                        "${discountPrice.toInt()} đ",
                        style: const TextStyle(
                          color: Colors.red,
                          fontWeight:
                          FontWeight.bold,
                          fontSize: 20,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          Positioned(
            top: 0,
            right: 0,
            child: Container(
              padding:
              const EdgeInsets.symmetric(
                horizontal: 8,
                vertical: 4,
              ),
              color: Colors.red,
              child: Text(
                "-${product.discountPercent}%",
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}