// tugas_tujuan.dart
import 'package:flutter/material.dart';
import 'tugas_screen_arguments.dart';

class TugasTujuan extends StatelessWidget {
  const TugasTujuan({super.key});

  static const routeName = '/tujuan';

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as ScreenArguments;

    return Scaffold(
      backgroundColor: Colors.deepOrange, // 🧡 latar belakang merah-oranye
      appBar: AppBar(
        title: Text(args.title),
        backgroundColor: Colors.deepOrange,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white, // kotak putih
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.2),
                  blurRadius: 6,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Gambar cover
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                  child: Image.network(
                    args.cover,
                    fit: BoxFit.cover,
                    width: double.infinity,
                    height: 200,
                  ),
                ),
                // Isi kotak
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        args.title,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        // gabungkan deskripsi dari argumen + teks tambahan panjang
                        "${args.description}\n\n"
                        "Forza Motorsport 6: Apex adalah game balapan realistis yang menghadirkan "
                        "grafis memukau, berbagai macam pilihan mobil, serta pengalaman berkendara "
                        "yang mendekati dunia nyata. Dengan lebih dari 450 mobil, pemain dapat "
                        "menjelajahi lintasan-lintasan terkenal dunia seperti Nürburgring, Le Mans, "
                        "dan Indianapolis.\n\n"
                        "Selain mode balapan tunggal, game ini juga menawarkan berbagai event "
                        "khusus yang menantang keterampilan pemain dalam mengendalikan mobil "
                        "di berbagai kondisi lintasan. Dukungan visual dengan DirectX 12 membuat "
                        "detail kendaraan, efek cuaca, dan pencahayaan terasa sangat nyata.\n\n"
                        "Game ini menjadi pilihan utama bagi penggemar otomotif yang mencari "
                        "pengalaman simulasi balap mendalam dengan sensasi mendekati nyata.",
                        style: const TextStyle(fontSize: 14, height: 1.5, color: Colors.black87),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
