
import 'package:flutter/material.dart';

class CustomerScreen extends StatelessWidget {
  const CustomerScreen({super.key});

  static const List<Map<String, String>> customers = [
    {'nama': 'Rina Amelia', 'email': 'rina@gmail.com'},
    {'nama': 'Siti Rahma', 'email': 'siti@gmail.com'},
    {'nama': 'Dewi Anggraini', 'email': 'dewi@gmail.com'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Data Customer'),
        backgroundColor: Colors.pink.shade200,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: customers.length,
        itemBuilder: (context, index) {
          final customer = customers[index];

          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: const CircleAvatar(
                backgroundColor: Color(0xFFFCE4EC),
                child: Icon(Icons.person, color: Colors.pink),
              ),
              title: Text(customer['nama']!),
              subtitle: Text(customer['email']!),
            ),
          );
        },
      ),
    );
  }
}
