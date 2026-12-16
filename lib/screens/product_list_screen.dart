import 'package:flutter/material.dart';

import '../models/product.dart';
import '../services/product_api.dart';
import '../widgets/carte_produit.dart';
import '../widgets/ecran_erreur.dart';

class ProductListScreen extends StatefulWidget {
  const ProductListScreen({super.key});

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  final _api = ProductApi();
  late Future<List<Product>> _future;

  @override
  void initState() {
    super.initState();
    _future = _api.fetchAll();
  }

  void _recharger() {
    setState(() => _future = _api.fetchAll());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Boutique')),
      body: FutureBuilder<List<Product>>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return EcranErreur(
              message: 'Impossible de charger les produits.\n${snapshot.error}',
              onReessayer: _recharger,
            );
          }
          final produits = snapshot.data ?? [];
          if (produits.isEmpty) {
            return const Center(child: Text('Aucun produit'));
          }
          return RefreshIndicator(
            onRefresh: () async => _recharger(),
            child: ListView.builder(
              itemCount: produits.length,
              itemBuilder: (_, i) => CarteProduit(produit: produits[i]),
            ),
          );
        },
      ),
    );
  }
}
