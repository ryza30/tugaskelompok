import 'package:flutter/material.dart';
import 'home_screen.dart';

class LoginScreen extends StatefulWidget {
  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> with SingleTickerProviderStateMixin {
  TabController? _tabController;
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  final _namaMahasiswaController = TextEditingController();
  bool _isPasswordVisible = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  void _loginPenjual() {
    if (_usernameController.text == "penjual" && _passwordController.text == "123") {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(backgroundColor: Colors.green, content: Text('Login Penjual Berhasil!')),
      );
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => HomeScreen(role: "penjual")),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(backgroundColor: Colors.redAccent, content: Text('Akun Penjual salah! (penjual/123)')),
      );
    }
  }

  void _masukMahasiswa() {
    if (_namaMahasiswaController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(backgroundColor: Colors.orangeAccent, content: Text('Silakan masukkan nama Anda dahulu!')),
      );
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(backgroundColor: Colors.blue, content: Text('Selamat datang, ${_namaMahasiswaController.text}!')),
    );
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => HomeScreen(role: "mahasiswa")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(28.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(color: Color(0xFF1A1A1A).withOpacity(0.05), shape: BoxShape.circle),
                child: Icon(Icons.local_mall_rounded, size: 64, color: Color(0xFF1A1A1A)),
              ),
              SizedBox(height: 16),
              Text('LOKALS APP', style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900, color: Color(0xFF1A1A1A), letterSpacing: 1)),
              Text('Platform Promo UMKM sekitar Kampus', style: TextStyle(color: Colors.grey[600], fontSize: 14)),
              SizedBox(height: 32),
              
              // Tab Pilihan Peran Pengguna (Sudah Diperbaiki)
              Container(
                decoration: BoxDecoration(color: Colors.grey[100], borderRadius: BorderRadius.circular(12)),
                child: TabBar(
                  controller: _tabController,
                  // Parameter di bawah ini sudah diperbaiki agar tidak error lagi
                  indicatorSize: TabBarIndicatorSize.tab,
                  indicator: BoxDecoration(color: Color(0xFF1A1A1A), borderRadius: BorderRadius.circular(10)),
                  labelColor: Colors.white,
                  unselectedLabelColor: Color(0xFF1A1A1A),
                  labelStyle: TextStyle(fontWeight: FontWeight.bold),
                  tabs: [
                    Tab(text: "Mahasiswa"),
                    Tab(text: "Penjual / Mitra"),
                  ],
                ),
              ),
              SizedBox(height: 24),
              
              // Isi Formulir Tab
              SizedBox(
                height: 260,
                child: TabBarView(
                  controller: _tabController,
                  children: [
                    // TAMPILAN LOGIN MAHASISWA
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Nama Lengkap Mahasiswa', style: TextStyle(fontWeight: FontWeight.bold)),
                        SizedBox(height: 8),
                        TextField(
                          controller: _namaMahasiswaController,
                          decoration: InputDecoration(
                            hintText: 'Masukkan nama kamu',
                            prefixIcon: Icon(Icons.school_outlined, color: Color(0xFF1A1A1A)),
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                          ),
                        ),
                        SizedBox(height: 32),
                        SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: ElevatedButton(
                            onPressed: _masukMahasiswa,
                            style: ElevatedButton.styleFrom(backgroundColor: Color(0xFF1A1A1A), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                            child: Text('Masuk Sebagai Mahasiswa', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                          ),
                        )
                      ],
                    ),
                    
                    // TAMPILAN LOGIN PENJUAL
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Username Penjual', style: TextStyle(fontWeight: FontWeight.bold)),
                        SizedBox(height: 6),
                        TextField(
                          controller: _usernameController,
                          decoration: InputDecoration(
                            hintText: 'Username',
                            prefixIcon: Icon(Icons.person_outline, color: Color(0xFF1A1A1A)),
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                          ),
                        ),
                        SizedBox(height: 12),
                        Text('Password', style: TextStyle(fontWeight: FontWeight.bold)),
                        SizedBox(height: 6),
                        TextField(
                          controller: _passwordController,
                          obscureText: !_isPasswordVisible,
                          decoration: InputDecoration(
                            hintText: 'Password',
                            prefixIcon: Icon(Icons.lock_outline, color: Color(0xFF1A1A1A)),
                            suffixIcon: IconButton(
                              icon: Icon(_isPasswordVisible ? Icons.visibility_off : Icons.visibility),
                              onPressed: () => setState(() => _isPasswordVisible = !_isPasswordVisible),
                            ),
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                          ),
                        ),
                        SizedBox(height: 20),
                        SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: ElevatedButton(
                            onPressed: _loginPenjual,
                            style: ElevatedButton.styleFrom(backgroundColor: Color(0xFF1A1A1A), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                            child: Text('Masuk Sebagai Penjual', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                          ),
                        )
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}