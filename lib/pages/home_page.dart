import 'package:flutter/material.dart';
import '../widgets/buttom_nav.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0;

  final List<Widget> _pages = const [
    Center(child: Text("Home Page")),
    Center(child: Text("Tagihan Page")),
    Center(child: Text("Notifikasi Page")),
    Center(child: Text("Riwayat Page")),
    Center(child: Text("Profil Page")),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNav(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
      ),
    );
  }
}