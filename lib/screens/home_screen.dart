
import 'package:flutter/material.dart';

import 'profile_screen.dart';
import 'treatment_screen.dart';
import 'customer_screen.dart';
import 'terapis_screen.dart';
import 'reservasi_screen.dart';
import 'riwayat_reservasi_screen.dart';
import 'pembayaran_screen.dart';

class HomeScreen extends StatelessWidget {
  final String nama;

  const HomeScreen({
    super.key,
    required this.nama,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF5F8),

      appBar: AppBar(
        title: const Text(
          'BeautyCare Clinic',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.pink,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ProfileScreen(nama: nama),
                ),
              );
            },
          ),
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Text(
              'Halo, $nama!',
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.pink,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              'Selamat datang di BeautyCare Clinic.',
              style: TextStyle(color: Colors.grey),
            ),

            const SizedBox(height: 20),

            // Banner
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: const Color(0xFFF48FB1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Glow Up Your Day!',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Rawat kulitmu dan tampil lebih percaya diri '
                    'bersama BeautyCare Clinic.',
                    style: TextStyle(color: Colors.white),
                  ),
                  SizedBox(height: 15),
                  Icon(Icons.spa, size: 60, color: Colors.white),
                ],
              ),
            ),

            const SizedBox(height: 25),

            const Text(
              'Menu Layanan',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            // Menu aplikasi
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.15,
              children: [

                menuCard(
                  context,
                  'Treatment',
                  Icons.face_retouching_natural,
                  const Color(0xFFF48FB1),
                  const TreatmentScreen(),
                ),

                menuCard(
                  context,
                  'Customer',
                  Icons.people,
                  Colors.purple,
                  const CustomerScreen(),
                ),

                menuCard(
                  context,
                  'Terapis',
                  Icons.spa,
                  Colors.teal,
                  const TerapisScreen(),
                ),

                menuCard(
                  context,
                  'Reservasi',
                  Icons.calendar_month,
                  Colors.orange,
                  const ReservasiScreen(),
                ),

                menuCard(
                  context,
                  'Riwayat Reservasi',
                  Icons.history,
                  Colors.blue,
                  const RiwayatReservasiScreen(),
                ),

                menuCard(
                  context,
                  'Pembayaran',
                  Icons.payment,
                  Colors.green,
                  const PembayaranScreen(),
                ),
              ],
            ),

            const SizedBox(height: 25),

            const Text(
              'Jam Operasional',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            const Card(
              child: ListTile(
                leading: Icon(Icons.access_time, color: Colors.pink),
                title: Text('Senin - Sabtu'),
                subtitle: Text('09.00 - 20.00 WIB'),
              ),
            ),

            const Card(
              child: ListTile(
                leading: Icon(Icons.access_time, color: Colors.pink),
                title: Text('Minggu'),
                subtitle: Text('10.00 - 17.00 WIB'),
              ),
            ),

            const SizedBox(height: 20),

            const Center(
              child: Text(
                'BeautyCare Clinic - Your Beauty, Our Priority',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.pink,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget menuCard(
    BuildContext context,
    String judul,
    IconData icon,
    Color warna,
    Widget halaman,
  ) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(15),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => halaman,
            ),
          );
        },
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 40, color: warna),
            const SizedBox(height: 10),
            Text(
              judul,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
