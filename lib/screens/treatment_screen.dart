
import 'package:flutter/material.dart';
import 'treatment_detail_screen.dart';

class TreatmentScreen extends StatelessWidget {
  const TreatmentScreen({super.key});

  final List<Map<String, dynamic>> treatments = const [
    {
      'nama': 'Facial Brightening',
      'deskripsi': 'Perawatan wajah untuk membantu mencerahkan kulit.',
      'durasi': 60,
      'harga': 150000,
    },
    {
      'nama': 'Facial Acne',
      'deskripsi': 'Perawatan wajah untuk kulit berjerawat.',
      'durasi': 45,
      'harga': 120000,
    },
    {
      'nama': 'Facial Whitening',
      'deskripsi': 'Perawatan wajah agar kulit terlihat lebih cerah.',
      'durasi': 60,
      'harga': 175000,
    },
    {
      'nama': 'Body Spa',
      'deskripsi': 'Perawatan tubuh untuk membantu relaksasi.',
      'durasi': 90,
      'harga': 200000,
    },
  ];

  String formatRupiah(int harga) {
    return 'Rp ${harga.toString().replaceAllMapped(
      RegExp(r'(\d)(?=(\d{3})+(?!\d))'),
      (match) => '${match[1]}.',
    )}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF5F8),
      appBar: AppBar(
        title: const Text('Daftar Treatment'),
        backgroundColor: Colors.pink,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: treatments.length,
        itemBuilder: (context, index) {
          final treatment = treatments[index];

          return Card(
            margin: const EdgeInsets.only(bottom: 15),
            elevation: 3,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(
                    Icons.spa,
                    color: Colors.pink,
                    size: 35,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    treatment['nama'],
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(treatment['deskripsi']),
                  const SizedBox(height: 8),
                  Text('Durasi: ${treatment['durasi']} menit'),
                  Text(
                    'Harga: ${formatRupiah(treatment['harga'])}',
                    style: const TextStyle(
                      color: Colors.pink,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.pink,
                        foregroundColor: Colors.white,
                      ),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => TreatmentDetailScreen(
                              nama: treatment['nama'],
                              deskripsi: treatment['deskripsi'],
                              durasi: treatment['durasi'],
                              harga: treatment['harga'],
                            ),
                          ),
                        );
                      },
                      child: const Text('Lihat Detail'),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
