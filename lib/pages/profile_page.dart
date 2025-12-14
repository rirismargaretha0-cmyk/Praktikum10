import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  static const routeName = '/profile'; // Definisi Named Route

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Halaman Profil'),
        automaticallyImplyLeading: false, // Nonaktifkan tombol back default
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text('Ini adalah Halaman Profil', style: TextStyle(fontSize: 24)),
            const SizedBox(height: 20),

            // Tombol untuk kembali ke Halaman Utama
            ElevatedButton(
              onPressed: () {
                // Menggunakan Navigator.pop() untuk kembali ke halaman sebelumnya (HomePage)
                Navigator.pop(context);
              },
              child: const Text('Back ke Halaman Utama'),
            ),
          ],
        ),
      ),
    );
  }
}