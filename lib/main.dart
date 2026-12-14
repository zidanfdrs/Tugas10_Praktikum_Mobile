
import 'package:flutter/material.dart';

// Library utama untuk menghubungkan aplikasi Flutter dengan Firebase.
import 'package:firebase_core/firebase_core.dart';

// Library untuk mengakses fitur autentikasi Firebase,
// seperti memeriksa status login dan mengambil data pengguna.
import 'package:firebase_auth/firebase_auth.dart';

// File konfigurasi Firebase yang dihasilkan oleh FlutterFire CLI.
// File ini berisi konfigurasi Firebase untuk setiap platform,
// seperti Android, iOS, dan Web.
import 'firebase_options.dart';

// Menghubungkan halaman Login dan Home ke dalam aplikasi.
import 'login_page.dart';
import 'home_page.dart';

// Fungsi utama yang pertama kali dijalankan ketika aplikasi dibuka.
void main() async {
  // Memastikan seluruh komponen Flutter sudah siap
  // sebelum menjalankan proses inisialisasi Firebase.
  WidgetsFlutterBinding.ensureInitialized();

  // Menginisialisasi Firebase agar aplikasi dapat menggunakan
  // layanan Firebase sesuai konfigurasi platform yang dijalankan.
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // Menjalankan aplikasi dengan MyApp sebagai widget utama.
  runApp(const MyApp());
}

// MyApp merupakan widget utama yang mengatur konfigurasi aplikasi.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // MaterialApp menyediakan struktur dasar aplikasi
    // seperti tema, navigasi, dan tampilan berbasis Material Design.
    return const MaterialApp(
      // Menghilangkan tulisan DEBUG pada bagian kanan atas aplikasi.
      debugShowCheckedModeBanner: false,

      // Menentukan AuthWrapper sebagai halaman pertama yang ditampilkan.
      home: AuthWrapper(),
    );
  }
}

// AuthWrapper bertugas menentukan halaman berdasarkan status login pengguna.
class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    // StreamBuilder digunakan untuk memantau perubahan data secara otomatis.
    // Dalam hal ini, data yang dipantau adalah status autentikasi pengguna.
    return StreamBuilder<User?>(
      // authStateChanges() akan memberikan informasi setiap kali
      // pengguna berhasil login, logout, atau status autentikasinya berubah.
      stream: FirebaseAuth.instance.authStateChanges(),

      // Builder dijalankan setiap kali terdapat perubahan pada stream.
      builder: (context, snapshot) {

        // Memeriksa apakah Firebase masih memuat informasi status login.
        // Jika masih menunggu, tampilkan indikator loading.
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(),
            ),
          );
        }

        // snapshot.hasData bernilai true jika terdapat pengguna
        // yang sedang memiliki sesi login.
        // Jika true, aplikasi akan menampilkan halaman HomePage.
        if (snapshot.hasData) {
          return const HomePage();
        }

        // Jika tidak ditemukan pengguna yang sedang login,
        // aplikasi akan menampilkan halaman LoginPage.
        return const LoginPage();
      },
    );
  }
}