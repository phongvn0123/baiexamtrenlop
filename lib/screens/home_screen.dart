import 'package:flutter/material.dart';
import '../Repository/ProductDAO.dart';
import '../widgets/app_footer.dart';
import '../widgets/app_header.dart';
import '../widgets/product_card.dart';
import '../widgets/search_widget.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final ProductDAO dao = ProductDAO();

  @override
  Widget build(BuildContext context) {

    final products = dao.getAllProduct();

    return Scaffold(

      appBar: const AppHeader(),

      body: Column(
        children: [

          SearchWidget(
            controller: TextEditingController(),
          ),

          Expanded(
            child: ListView.builder(
              itemCount: products.length,

              itemBuilder: (context, index) {
                return ProductCard(
                  product: products[index],
                );
              },
            ),
          ),
        ],
      ),

      bottomNavigationBar: AppFooter(
        currentIndex: 0,
        onTap: (index) {},
      ),
    );
  }
}

