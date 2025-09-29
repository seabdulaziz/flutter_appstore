import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/product_provider.dart';

class CategoryScreen extends StatelessWidget {
  const CategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final prov = Provider.of<ProductProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Categories')),
      body: prov.categories.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
        itemCount: prov.categories.length + 1,
        itemBuilder: (context, i) {
          if (i == 0) {
            return ListTile(
              title: const Text('All'),
              onTap: () {
                prov.clearFilter();
                Navigator.pop(context);
              },
            );
          }
          final cat = prov.categories[i - 1];
          return ListTile(
            title: Text(cat),
            onTap: () {
              prov.filterByCategory(cat);
              Navigator.pop(context);
            },
          );
        },
      ),
    );
  }
}
