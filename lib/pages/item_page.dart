import 'package:flutter/material.dart';
import '../models/item.dart';

class ItemPage extends StatelessWidget {
  const ItemPage({super.key});

  @override
  Widget build(BuildContext context) {
    final itemArgs = ModalRoute.of(context)!.settings.arguments as Item;

    return Scaffold(
      appBar: AppBar(
        title: Text(itemArgs.name),
        backgroundColor: Colors.lightBlue,
      ), // AppBar
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  itemArgs.image,
                  width: 220,
                  height: 220,
                  fit: BoxFit.cover,
                ), // Image.asset
              ), // ClipRRect
            ), // Center
            const SizedBox(height: 20),
            Text(
              "Rp ${itemArgs.price}",
              style: const TextStyle(
                fontSize: 22,
                color: Colors.blue,
                fontWeight: FontWeight.w700,
              ), // TextStyle
            ), // Text
            const SizedBox(height: 10),
            Row(
              children: [
                const Icon(Icons.star, color: Colors.amber),
                Text("${itemArgs.rating}"),
              ], // Row
            ), // Row
            const SizedBox(height: 10),
            Text("Stok: ${itemArgs.stock}"),
            const SizedBox(height: 20),
            const Text(
              "Deskripsi Produk:",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ), // Text
            const SizedBox(height: 10),
            const Text(
              "Produk ini merupakan kebutuhan Anda sehari-hari.",
            ), // Text
            const SizedBox(height: 30),
            Center(
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("Kembali"),
              ), // ElevatedButton
            ), // Center
          ], // Column
        ), // Padding
      ), // Scaffold
    );
  }
}