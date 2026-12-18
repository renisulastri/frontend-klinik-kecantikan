
import 'package:flutter/material.dart';

class RiwayatReservasiScreen extends StatelessWidget {
  const RiwayatReservasiScreen({super.key});

  static const List<Map<String, String>> riwayat = [
    {
      'treatment': 'Facial Brightening',
      'tanggal': '16 Desember 2026',
      'status': 'SELESAI',
    },
    {
      'treatment': 'Body Spa',
      'tanggal': '20 Desember 2026',
      'status': 'MENUNGGU',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Riwayat Reservasi'),
        backgroundColor: Colors.pink.shade200,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: riwayat.length,
        itemBuilder: (context, index) {
          final item = riwayat[index];
          final status = item['status']!;

          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: const CircleAvatar(
                backgroundColor: Color(0xFFFCE4EC),
                child: Icon(Icons.calendar_month, color: Colors.pink),
              ),
              title: Text(item['treatment']!),
              subtitle: Text('Tanggal: ${item['tanggal']}'),
              trailing: Text(
                status,
                style: TextStyle(
                  color: status == 'SELESAI'
                      ? Colors.green
                      : Colors.orange,
                  fontWeight: FontWeight.bold,
                  fontSize: 11,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
