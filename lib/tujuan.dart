import 'package:flutter/material.dart';

// c. Susun kode program dalam file terpisah (tujuan.dart)
class TujuanPage extends StatelessWidget {
  const TujuanPage({super.key});

  // Teks paragraf dari screenshot
  final String paragraf1 =
      'Untuk berpindah ke halaman baru, gunakan metode Navigator.push(). Metode push() akan menambahkan Route ke dalam tumpukan Route yang dikelola oleh Navigator. Route ini dapat dibuat secara kustom atau menggunakan MaterialPageRoute, yang memiliki animasi transisi sesuai dengan platform yang digunakan.';
  final String paragraf2 =
      'Untuk menutup halaman kedua dan kembali ke halaman pertama, gunakan metode Navigator.pop(). Metode pop() akan menghapus Route saat ini dari tumpukan Route yang dikelola oleh Navigator.';

  @override
  Widget build(BuildContext context) {
    // Tampilan sesuai screenshot "Halaman Utama" (yang sebenarnya adalah Tujuan)
    return Scaffold(
      backgroundColor: Colors.red[600],
      appBar: AppBar(
        title: const Text('Ini Halaman Tujuan'),
        backgroundColor: Colors.red[800],
        foregroundColor: Colors.white,
        // Tombol kembali di AppBar akan otomatis muncul
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // b. Tampilkan teks keterangan
                Text(
                  paragraf1,
                  style: const TextStyle(color: Colors.white, fontSize: 16),
                  textAlign: TextAlign.justify,
                ),
                const SizedBox(height: 20),
                // Ikon pantai dari screenshot
                const Icon(
                  Icons.beach_access,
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

                // b. Tombol untuk kembali ke Halaman Utama
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue[700],
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                    textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  // c. Gunakan perintah navigasi Navigator.pop()
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: const Icon(Icons.arrow_back),
                  label: const Text('Kembali ke home'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
