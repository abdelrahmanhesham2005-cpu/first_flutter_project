import 'package:flutter/material.dart';
import 'ProductCard.dart';
import 'App_lang.dart';

//display grid  prouduct for the shopping screen
class ProductSection extends StatelessWidget {
  final List<dynamic> products;
  final ValueChanged<String>? onAddToCart;

  const ProductSection({
    super.key,
    required this.products,
    this.onAddToCart,
  });

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    if (products.isEmpty) {
      return Padding(
        padding: EdgeInsets.symmetric(vertical: 20),
        child: Center(child: Text(tr('noProducts'))),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          tr('ourProducts'),
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        SizedBox(
          height: screenHeight * 0.22,
          child: PageView.builder(
            itemCount: products.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.asset(
                    products[index]['image'].toString(),
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => const Center(
                      child: Icon(Icons.image_not_supported, size: 40),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 16),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: products.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 0.78,
          ),
          itemBuilder: (context, index) {
            final item = products[index];
            final String title = item['title']?.toString() ?? '';
            return ProductCard(
              title: title,
              price: item['price']?.toString() ?? '',
              imageUrl: item['image']?.toString() ?? 'assets/product1.jpg',
              details: item['details'],
              onAddToCart: () => onAddToCart?.call(title),
            );
          },
        ),
      ],
    );
  }
}
