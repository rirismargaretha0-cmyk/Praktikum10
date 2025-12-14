import 'package:flutter/material.dart';
import 'pages/home_page.dart';
import 'pages/profile_page.dart';
import 'pages/settings_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aplikasi Praktikum Flutter',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      // 1. Definisikan Named Routes
      initialRoute: '/',
      routes: {
        '/': (context) => const MainTabBarScreen(), // Rute utama berisi Tab Bar
        HomePage.routeName: (context) => HomePage(), // '/home' - Dihapus karena HomePage sudah di Tab Bar
        ProfilePage.routeName: (context) => ProfilePage(), // '/profile'
        SettingsPage.routeName: (context) => SettingsPage(), // '/settings'
      },
    );
  }
}

// 2. Implementasi Tab Bar (TabView)
class MainTabBarScreen extends StatelessWidget {
  const MainTabBarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // DefaultTabController mengelola status Tab Bar
    return DefaultTabController(
      length: 3, // Jumlah tab (HomePage, ProfilePage, SettingsPage)
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Aplikasi Navigasi & Tab Bar'),
          bottom: const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.home), text: 'Utama'),
              Tab(icon: Icon(Icons.person), text: 'Profil'),
              Tab(icon: Icon(Icons.settings), text: 'Pengaturan'),
            ],
          ),
        ),
        body: TabBarView(
          children: <Widget>[
            // 3. Konten dari setiap Tab
            HomePage(),
            ProfilePage(),
            SettingsPage(),
          ],
        ),
      ),
    );
  }
}