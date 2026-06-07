import 'dart:typed_data';
import 'package:flutter/material.dart';
import '../data/dummy_data.dart';
import 'detail_screen.dart';
import 'tambah_umkm_screen.dart';
import 'login_screen.dart'; // Dibutuhkan agar bisa kembali ke halaman login

class HomeScreen extends StatefulWidget {
  final String role; // Menerima role dari LoginScreen ("mahasiswa" atau "penjual")

  HomeScreen({required this.role});

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String kategoriAktif = "Semua";

  // Fungsi universal untuk merender gambar di WEB maupun HP
  Widget _tampilkanGambar(dynamic sumberGambar, {double? width, double? height, BoxFit? fit}) {
    if (sumberGambar is Uint8List) {
      return Image.memory(sumberGambar, width: width, height: height, fit: fit);
    } else if (sumberGambar.toString().startsWith('http')) {
      return Image.network(
        sumberGambar.toString(),
        width: width,
        height: height,
        fit: fit,
        errorBuilder: (context, error, stackTrace) {
          return Container(width: width, height: height, color: Colors.grey[200], child: Icon(Icons.storefront, color: Colors.grey[400]));
        },
      );
    } else {
      return Image.asset(sumberGambar.toString(), width: width, height: height, fit: fit);
    }
  }

  @override
  Widget build(BuildContext context) {
    final listDitampilkan = kategoriAktif == "Semua"
        ? daftarUmkm
        : daftarUmkm.where((u) => u.kategori == kategoriAktif).toList();

    return Scaffold(
      backgroundColor: Color(0xFFF8F9FA),
      appBar: AppBar(
        title: Text('LOKALS', style: TextStyle(fontWeight: FontWeight.w900, color: Color(0xFF1A1A1A), letterSpacing: 1.5)),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        
        // TOMBOL KELUAR (LOGOUT) UNTUK MAHASISWA DAN PENJUAL
        leading: IconButton(
          icon: Icon(Icons.logout_rounded, color: Colors.redAccent),
          tooltip: 'Kelular Kembali ke Login',
          onPressed: () {
            // Dialog konfirmasi sebelum keluar biar lebih profesional
            showDialog(
              context: context,
              builder: (context) => AlertDialog(
                title: Text('Keluar Aplikasi', style: TextStyle(fontWeight: FontWeight.bold)),
                content: Text('Apakah Anda yakin ingin keluar dan kembali ke halaman login?'),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: Text('Batal', style: TextStyle(color: Colors.grey)),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.pop(context); // Tutup dialog
                      // Pindah ke LoginScreen dan hapus semua tumpukan halaman lama
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => LoginScreen()),
                      );
                    },
                    child: Text('Keluar', style: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
            );
          },
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 10),
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10, offset: Offset(0, 4))],
              ),
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Cari warung, laundry, atau kos...',
                  hintStyle: TextStyle(color: Colors.grey[400]),
                  prefixIcon: Icon(Icons.search, color: Color(0xFF1A1A1A)),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(vertical: 14),
                ),
              ),
            ),
            SizedBox(height: 20),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: ["Semua", "Makanan", "Laundry", "Fotokopi/ATK", "Kos-kosan"].map((kategori) {
                  bool isSelected = kategoriAktif == kategori;
                  return Padding(
                    padding: const EdgeInsets.only(right: 8.0),
                    child: ChoiceChip(
                      label: Text(kategori),
                      selected: isSelected,
                      selectedColor: Color(0xFF1A1A1A),
                      backgroundColor: Colors.white,
                      labelStyle: TextStyle(color: isSelected ? Colors.white : Color(0xFF1A1A1A), fontWeight: FontWeight.bold),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      onSelected: (bool selected) {
                        setState(() {
                          kategoriAktif = kategori;
                        });
                      },
                    ),
                  );
                }).toList(),
              ),
            ),
            SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Rekomendasi Terdekat', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF1A1A1A))),
                // Menampilkan teks status peran di layar sebagai penanda rill
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: widget.role == "penjual" ? Colors.amber[100] : Colors.blue[100],
                    borderRadius: BorderRadius.circular(6)
                  ),
                  child: Text(
                    widget.role == "penjual" ? "Mode: Penjual" : "Mode: Mahasiswa",
                    style: TextStyle(
                      fontSize: 11, 
                      fontWeight: FontWeight.bold, 
                      color: widget.role == "penjual" ? Colors.amber[900] : Colors.blue[900]
                    ),
                  ),
                )
              ],
            ),
            SizedBox(height: 12),
            Expanded(
              child: listDitampilkan.isEmpty
                  ? Center(child: Text("Belum ada usaha di kategori ini."))
                  : ListView.builder(
                      itemCount: listDitampilkan.length,
                      itemBuilder: (context, index) {
                        final warung = listDitampilkan[index];
                        return Container(
                          margin: EdgeInsets.only(bottom: 16),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10, offset: Offset(0, 4))],
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(16),
                            child: InkWell(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (context) => DetailScreen(umkm: warung)),
                                );
                              },
                              child: Row(
                                children: [
                                  _tampilkanGambar(warung.gambar, width: 100, height: 100, fit: BoxFit.cover),
                                  Expanded(
                                    child: Padding(
                                      padding: const EdgeInsets.all(12.0),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(warung.nama, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: Color(0xFF1A1A1A)), maxLines: 1, overflow: TextOverflow.ellipsis),
                                          SizedBox(height: 4),
                                          Text('${warung.kategori} • ${warung.jarak}', style: TextStyle(color: Colors.grey[500], fontSize: 13)),
                                          SizedBox(height: 8),
                                          Row(
                                            children: [
                                              Icon(Icons.star, color: Colors.amber, size: 16),
                                              SizedBox(width: 4),
                                              Text(warung.rating.toString(), style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                                            ],
                                          )
                                        ],
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(right: 12.0),
                                    child: Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey[400]),
                                  )
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
      
      // Hak akses tombol tambah data (Hanya muncul jika yang masuk adalah penjual)
      floatingActionButton: widget.role == "penjual"
          ? FloatingActionButton.extended(
              onPressed: () async {
                final berhasilTambah = await Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => TambahUmkmScreen()),
                );
                if (berhasilTambah == true) {
                  setState(() {});
                }
              },
              backgroundColor: Color(0xFF1A1A1A),
              icon: Icon(Icons.add, color: Colors.white),
              label: Text("Daftarkan Usaha", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            )
          : null,
    );
  }
}