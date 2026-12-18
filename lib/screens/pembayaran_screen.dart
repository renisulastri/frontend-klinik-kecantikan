
import 'package:flutter/material.dart';

class PembayaranScreen extends StatelessWidget {
  const PembayaranScreen({super.key});

  static const List<Map<String, String>> pembayaran = [
    {
      'treatment': 'Facial Brightening',
      'harga': '150000',
      'status': 'LUNAS',
    },
    {
      'treatment': 'Body Spa',
      'harga': '200000',
      'status': 'BELUM_BAYAR',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pembayaran'),
        backgroundColor: Colors.pink.shade200,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: pembayaran.length,
        itemBuilder: (context, index) {
          final item = pembayaran[index];
          final status = item['status']!;
          final lunas = status == 'LUNAS';

          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: const CircleAvatar(
                backgroundColor: Color(0xFFFCE4EC),
                child: Icon(Icons.payment, color: Colors.pink),
              ),
              title: Text(item['treatment']!),
              subtitle: Text('Rp ${item['harga']}'),
              trailing: Text(
                lunas ? 'LUNAS' : 'BELUM BAYAR',
                style: TextStyle(
                  color: lunas ? Colors.green : Colors.orange,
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
