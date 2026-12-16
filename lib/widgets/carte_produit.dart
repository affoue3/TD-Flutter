import 'package:flutter/material.dart';

import '../models/product.dart';

class CarteProduit extends StatelessWidget {
  const CarteProduit({super.key, required this.produit, this.onTap});

  final Product produit;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        onTap: onTap,
        title: Text(produit.title, maxLines: 2, overflow: TextOverflow.ellipsis),
        subtitle: Text('${produit.category} - Note : ${produit.rate}'),
        trailing: Text('${produit.price.toStringAsFixed(2)} €'),
      ),
    );
  }
}
