
import 'package:flutter/material.dart';

class ReservasiScreen extends StatefulWidget {
  const ReservasiScreen({super.key});

  @override
  State<ReservasiScreen> createState() => _ReservasiScreenState();
}

class _ReservasiScreenState extends State<ReservasiScreen> {
  final formKey = GlobalKey<FormState>();
  final jamController = TextEditingController();

  String? treatment;
  DateTime? tanggal;

  final List<String> daftarTreatment = [
    'Facial Brightening',
    'Facial Acne',
    'Body Spa',
    'Lash Lift',
  ];

  @override
  void dispose() {
    jamController.dispose();
    super.dispose();
  }

  Future<void> pilihTanggal() async {
    final hasil = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );

    if (hasil != null) {
      setState(() {
        tanggal = hasil;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Buat Reservasi'),
        backgroundColor: Colors.pink.shade200,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              DropdownButtonFormField<String>(
                decoration: const InputDecoration(
                  labelText: 'Pilih Treatment',
                  border: OutlineInputBorder(),
                ),
                items: daftarTreatment.map((item) {
                  return DropdownMenuItem(
                    value: item,
                    child: Text(item),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    treatment = value;
                  });
                },
                validator: (value) =>
                    value == null ? 'Treatment wajib dipilih' : null,
              ),
              const SizedBox(height: 20),
              OutlinedButton.icon(
                onPressed: pilihTanggal,
                icon: const Icon(Icons.calendar_month),
                label: Text(
                  tanggal == null
                      ? 'Pilih Tanggal Reservasi'
                      : '${tanggal!.day}/${tanggal!.month}/${tanggal!.year}',
                ),
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: jamController,
                decoration: const InputDecoration(
                  labelText: 'Jam Reservasi',
                  hintText: 'Contoh: 10:00',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Jam reservasi wajib diisi';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 30),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.pink,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.all(15),
                ),
                onPressed: () {
                  if (!formKey.currentState!.validate()) return;

                  if (tanggal == null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Pilih tanggal reservasi'),
                      ),
                    );
                    return;
                  }

                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                        'Form sudah lengkap. Reservasi belum disimpan ke server.',
                      ),
                    ),
                  );
                },
                child: const Text('KIRIM RESERVASI'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
