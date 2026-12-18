
import 'package:flutter/material.dart';

class TreatmentDetailScreen extends StatelessWidget {
  final String nama;
  final String deskripsi;
  final int durasi;
  final int harga;

  const TreatmentDetailScreen({
    super.key,
    required this.nama,
    required this.deskripsi,
    required this.durasi,
    required this.harga,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Treatment'),
        backgroundColor: Colors.pink.shade200,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 180,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.pink.shade50,
                borderRadius: BorderRadius.circular(18),
              ),
              child: const Icon(
                Icons.spa,
                size: 90,
                color: Colors.pink,
              ),
            ),
            const SizedBox(height: 25),
            Text(
              nama,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              deskripsi,
              style: const TextStyle(fontSize: 16),
            ),
            const Divider(height: 35),
            _detailRow('Durasi', '$durasi menit'),
            _detailRow('Harga', 'Rp $harga'),
          ],
        ),
      ),
    );
  }

  Widget _detailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label),
          Text(
            value,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.pink,
            ),
          ),
        ],
      ),
    );
  }
}
