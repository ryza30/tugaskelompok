import 'package:flutter/material.dart';
import 'screens/login_screen.dart'; // Import halaman login baru

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lokals - Aplikasi Mitra UMKM',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: Color(0xFF1A1A1A),
        fontFamily: 'Roboto', // Sesuaikan jika kelompokmu pakai font lain
      ),
      // Aplikasi pertama kali dijalankan akan langsung membuka layar Login Penjual
      home: LoginScreen(), 
    );
  }
}