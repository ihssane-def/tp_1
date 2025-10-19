import 'package:flutter/material.dart';
import 'produit_box.dart';
import 'add_produit.dart';

class ProduitsList extends StatefulWidget {
  const ProduitsList({super.key});

  @override
  State<ProduitsList> createState() => _ProduitsListState();
}

class _ProduitsListState extends State<ProduitsList> {
  List<String> liste = [
    "Produit 1",
    "Produit 2",
    "Produit 3",
  ];

  final TextEditingController _controller = TextEditingController();

  int? selectedIndex; // index du produit sélectionné

  void _addProduit(String nom) {
    setState(() {
      liste.add(nom);
    });
  }

  void _deleteProduit() {
    if (selectedIndex != null) {
      setState(() {
        liste.removeAt(selectedIndex!);
        selectedIndex = null;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Produit supprimé')),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Aucun produit sélectionné')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Liste des produits'),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete),
            onPressed: _deleteProduit,
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: liste.length,
        itemBuilder: (context, index) {
          return ProduitBox(
            nomProduit: liste[index],
            isSelected: selectedIndex == index,
            onTap: () {
              setState(() {
                selectedIndex = index;
              });
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showDialog(
            context: context,
            builder: (_) => AddProduit(
              controller: _controller,
              onAdd: () {
                if (_controller.text.trim().isNotEmpty) {
                  _addProduit(_controller.text.trim());
                  _controller.clear();
                }
              },
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
