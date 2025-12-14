import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  static const routeName = '/home'; // Definisi Named Route

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          const Text('Halaman Utama (HomePage)', style: TextStyle(fontSize: 24)),
          const SizedBox(height: 20),
          
          // Navigasi menggunakan Named Routes
          ElevatedButton(
            onPressed: () {
              // Menggunakan Navigator.pushNamed untuk navigasi ke ProfilePage
              Navigator.pushNamed(context, '/profile');
            },
            child: const Text('Ke Halaman Profil'),
          ),

          const SizedBox(height: 10),

          // Navigasi menggunakan Named Routes
          ElevatedButton(
            onPressed: () {
              // Menggunakan Navigator.pushNamed untuk navigasi ke SettingsPage
              Navigator.pushNamed(context, '/settings');
            },
            child: const Text('Ke Halaman Pengaturan'),
          ),
        ],
      ),
    );
  }
}