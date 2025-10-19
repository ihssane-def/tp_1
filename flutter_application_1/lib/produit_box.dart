import 'package:flutter/material.dart';

class ProduitBox extends StatelessWidget {
  final String nomProduit;
  final bool isSelected;
  final VoidCallback onTap;

  const ProduitBox({
    super.key,
    required this.nomProduit,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 10),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected ? Colors.green[100] : Colors.blue[50],
          border: Border.all(
            color: isSelected ? Colors.green : Colors.blueAccent,
            width: 2,
          ),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text(
          nomProduit,
          style: const TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}
