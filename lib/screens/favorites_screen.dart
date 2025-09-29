import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/product.dart';
import '../widgets/product_tile.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final favBox = Hive.box<Product>('favorites');

    return Scaffold(
      appBar: AppBar(title: const Text('Favorites')),
      body: ValueListenableBuilder(
        valueListenable: favBox.listenable(),
        builder: (context, Box<Product> box, _) {
          final favs = box.values.toList();
          if (favs.isEmpty) {
            return const Center(child: Text('No favorites yet'));
          }
          return ListView.builder(
            itemCount: favs.length,
            itemBuilder: (context, i) => ProductTile(product: favs[i]),
          );
        },
      ),
    );
  }
}
