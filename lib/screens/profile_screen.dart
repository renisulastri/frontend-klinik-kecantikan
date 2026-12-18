import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'login_screen.dart';

class ProfileScreen extends StatelessWidget {
  final String nama;

  const ProfileScreen({
    super.key,
    required this.nama,
  });

  Future<void> _logout(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('token');
    await prefs.remove('email');

    if (!context.mounted) return;

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (context) => const LoginScreen(),
      ),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profil Pengguna'),
        backgroundColor: const Color(0xFFF8BBD0),
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(25),
        child: Column(
          children: [
            const SizedBox(height: 25),
            const CircleAvatar(
              radius: 60,
              backgroundColor: Color(0xFFF8BBD0),
              child: Icon(
                Icons.person,
                size: 75,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              nama,
              style: const TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Pelanggan BeautyCare Clinic',
              style: TextStyle(
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 35),
            Card(
              child: ListTile(
                leading: const Icon(
                  Icons.person,
                  color: Colors.pink,
                ),
                title: const Text('Nama Lengkap'),
                subtitle: Text(nama),
              ),
            ),
            const Card(
              child: ListTile(
                leading: Icon(
                  Icons.spa,
                  color: Colors.pink,
                ),
                title: Text('Keanggotaan'),
                subtitle: Text('Pelanggan BeautyCare Clinic'),
              ),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                onPressed: () => _logout(context),
                icon: const Icon(Icons.logout),
                label: const Text('LOGOUT'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.pink,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}