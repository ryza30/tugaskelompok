import 'dart:typed_data';
import 'package:flutter/material.dart';
import '../models/umkm_model.dart';

class DetailScreen extends StatelessWidget {
  final Umkm umkm;

  DetailScreen({required this.umkm});

  Widget _tampilkanGambarBesar(dynamic sumberGambar) {
    if (sumberGambar is Uint8List) {
      return Image.memory(sumberGambar, width: double.infinity, height: 240, fit: BoxFit.cover);
    } else if (sumberGambar.toString().startsWith('http')) {
      return Image.network(
        sumberGambar.toString(),
        width: double.infinity,
        height: 240,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            width: double.infinity,
            height: 240,
            color: Colors.grey[300],
            child: Icon(Icons.image_not_supported, size: 50, color: Colors.grey[500]),
          );
        },
      );
    } else {
      return Image.asset(sumberGambar.toString(), width: double.infinity, height: 240, fit: BoxFit.cover);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(umkm.nama, style: TextStyle(color: Color(0xFF1A1A1A), fontWeight: FontWeight.bold, fontSize: 16)),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: IconThemeData(color: Color(0xFF1A1A1A)),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _tampilkanGambarBesar(umkm.gambar),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(color: Color(0xFF1A1A1A), borderRadius: BorderRadius.circular(6)),
                        child: Text(umkm.kategori, style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
                      ),
                      Row(
                        children: [
                          Icon(Icons.star, color: Colors.amber, size: 20),
                          SizedBox(width: 4),
                          Text(umkm.rating.toString(), style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                        ],
                      )
                    ],
                  ),
                  SizedBox(height: 16),
                  Text(umkm.nama, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF1A1A1A))),
                  Text(umkm.jarak, style: TextStyle(color: Colors.grey)),
                  Divider(height: 40, color: Colors.grey[200]),
                  Row(
                    children: [
                      Icon(Icons.location_on_outlined, color: Colors.grey[600]),
                      SizedBox(width: 8),
                      Expanded(child: Text(umkm.alamat, style: TextStyle(fontSize: 15))),
                    ],
                  ),
                  SizedBox(height: 16),
                  Row(
                    children: [
                      Icon(Icons.access_time, color: Colors.grey[600]),
                      SizedBox(width: 8),
                      Text(umkm.jamBuka, style: TextStyle(fontSize: 15)),
                    ],
                  ),
                  SizedBox(height: 28),
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Color(0xFFFFF9E6),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Color(0xFFF3D993)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.discount, color: Color(0xFFB38600), size: 20),
                            SizedBox(width: 8),
                            Text('PROMO KHUSUS MAHASISWA', style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFFB38600), letterSpacing: 0.5)),
                          ],
                        ),
                        SizedBox(height: 10),
                        Text(umkm.promo, style: TextStyle(fontSize: 15, color: Color(0xFF4A3B00), height: 1.4, fontWeight: FontWeight.w500)),
                      ],
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}