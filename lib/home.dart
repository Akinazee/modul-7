import 'package:flutter/material.dart';

// c. Susun kode program dalam file terpisah (home.dart)
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  // Teks paragraf dari screenshot
  final String paragraf1 =
      'Banyak aplikasi memiliki beberapa layar untuk menampilkan informasi yang berbeda. Contohnya, ada layar produk, dan ketika pengguna mengklik produk, akan muncul layar dengan detail produk tersebut.';
  final String paragraf2 =
      'Pertama, kita perlu membuat dua halaman atau "routes" yang ingin kita tampilkan. Selanjutnya, kita gunakan perintah Navigator.push() untuk berpindah dari halaman pertama ke halaman kedua. Ini seperti kita membuka halaman baru. Terakhir, kita bisa kembali dari halaman kedua ke halaman pertama menggunakan Navigator.pop(). Seperti menutup halaman kedua dan kembali ke halaman pertama.';

  @override
  Widget build(BuildContext context) {
    // Tampilan sesuai screenshot "Halaman Tujuan" (yang sebenarnya adalah Home)
    return Scaffold(
      backgroundColor: Colors.blue[600],
      appBar: AppBar(
        title: const Text('Ini Halaman Home'),
        backgroundColor: Colors.blue[800],
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // a. Tampilkan teks judul/keterangan
                Text(
                  paragraf1,
                  style: const TextStyle(color: Colors.white, fontSize: 16),
                  textAlign: TextAlign.justify,
                ),
                const SizedBox(height: 20),
                // Ikon rumah dari screenshot
                const Icon(
                  Icons.home,
                  size: 120,
                  color: Colors.white,
                ),
                const SizedBox(height: 20),
                // Teks paragraf kedua
                Text(
                  paragraf2,
                  style: const TextStyle(color: Colors.white, fontSize: 16),
                  textAlign: TextAlign.justify,
                ),
                const SizedBox(height: 30),

                // a. Tombol untuk ke Halaman Tujuan
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange[700],
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                    textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  // c. Gunakan perintah navigasi Navigator.pushNamed()
                  onPressed: () {
                    Navigator.pushNamed(context, '/tujuan');
                  },
                  child: const Text('Ke Halaman tujuan >'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
