import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const ProfilePage(),
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F2F7),
      bottomNavigationBar: _bottomBar(),
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 10),
            _header(),
            const SizedBox(height: 20),
            _avatar(),
            const SizedBox(height: 10),
            const Text(
              "Rohit Tota",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const Text(
              "Designer\nLos Angeles, LA",
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.black54),
            ),
            const SizedBox(height: 20),
            _stats(),
            const SizedBox(height: 20),
            _tabIcons(),
            const SizedBox(height: 15),
            _gallery(),
          ],
        ),
      ),
    );
  }

  Widget _header() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: const [
          Icon(Icons.menu, size: 28),
          Icon(Icons.more_horiz, size: 28),
        ],
      ),
    );
  }

  Widget _avatar() {
    return const CircleAvatar(
      radius: 55,
      backgroundImage: NetworkImage(
        "https://images.pexels.com/photos/614810/pexels-photo-614810.jpeg",
      ),
    );
  }

  Widget _stats() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: const [
        _statItem(value: "44", label: "Following"),
        _statItem(value: "4", label: "Followers"),
        _statItem(value: "0", label: "Likes"),
      ],
    );
  }

  Widget _tabIcons() {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Icon(Icons.grid_view_rounded, size: 32, color: Colors.black54),
        Icon(Icons.favorite_border, size: 32, color: Colors.black26),
        Icon(Icons.lock_outline, size: 32, color: Colors.black26),
      ],
    );
  }

  Widget _gallery() {
    return Expanded(
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                "Gallery",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),
            ),
            const SizedBox(height: 10),

            // Imagen grande superior
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.network(
                  "https://images.pexels.com/photos/460672/pexels-photo-460672.jpeg",
                  height: 170,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 15),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _smallImg(
                      "https://images.pexels.com/photos/50675/eiffel-tower-park-paris-france-50675.jpeg"),
                  _smallImg(
                      "https://images.pexels.com/photos/462355/pexels-photo-462355.jpeg"),
                  _smallImg(
                      "https://images.pexels.com/photos/417074/pexels-photo-417074.jpeg"),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
  Widget _smallImg(String url) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(15),
      child: Image.network(url, height: 90, width: 90, fit: BoxFit.cover),
    );
  }
  Widget _bottomBar() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: const BoxDecoration(
        color: Color(0xFF0E3A66),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(25),
          topRight: Radius.circular(25),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: const [
          Icon(Icons.home, color: Colors.white, size: 30),
          Icon(Icons.search, color: Colors.white, size: 30),
          Icon(Icons.add_box_outlined, color: Colors.white, size: 30),
          Icon(Icons.email_outlined, color: Colors.white, size: 30),
          Icon(Icons.person_outline, color: Colors.white, size: 30),
        ],
      ),
    );
  }
}

class _statItem extends StatelessWidget {
  final String value;
  final String label;

  const _statItem({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(value, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        Text(label, style: const TextStyle(color: Colors.black54)),
      ],
    );
  }
}