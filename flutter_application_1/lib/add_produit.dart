import 'package:flutter/material.dart';

class AddProduit extends StatelessWidget {
  final TextEditingController controller;
  final VoidCallback onAdd;

  const AddProduit({
    super.key,
    required this.controller,
    required this.onAdd,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Ajouter un produit'),
      content: TextField(
        controller: controller,
        decoration: const InputDecoration(
          labelText: 'Nom du produit',
          border: OutlineInputBorder(),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.pop(context);
          },
          child: const Text('Annuler'),
        ),
        ElevatedButton(
          onPressed: () {
            onAdd();
            Navigator.pop(context);
          },
          child: const Text('Ajouter'),
        ),
      ],
    );
  }
}
