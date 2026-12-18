
import 'package:flutter/material.dart';

class TerapisScreen extends StatelessWidget {
  const TerapisScreen({super.key});

  static const List<Map<String, String>> terapis = [
    {'nama': 'Ayu Lestari', 'keahlian': 'Facial Treatment'},
    {'nama': 'Nadia Putri', 'keahlian': 'Body Spa'},
    {'nama': 'Maya Sari', 'keahlian': 'Skin Care'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Terapis'),
        backgroundColor: Colors.pink.shade200,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: terapis.length,
        itemBuilder: (context, index) {
          final item = terapis[index];

          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: const CircleAvatar(
                backgroundColor: Color(0xFFFCE4EC),
                child: Icon(Icons.medical_services, color: Colors.pink),
              ),
              title: Text(item['nama']!),
              subtitle: Text('Keahlian: ${item['keahlian']}'),
            ),
          );
        },
      ),
    );
  }
}
