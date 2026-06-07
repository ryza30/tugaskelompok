import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../models/umkm_model.dart';
import '../data/dummy_data.dart';

class TambahUmkmScreen extends StatefulWidget {
  @override
  _TambahUmkmScreenState createState() => _TambahUmkmScreenState();
}

class _TambahUmkmScreenState extends State<TambahUmkmScreen> {
  final _namaController = TextEditingController();
  final _alamatController = TextEditingController();
  final _jamBukaController = TextEditingController();
  final _promoController = TextEditingController();
  String _kategoriTerpilih = 'Makanan';
  
  Uint8List? _bytesGambarWeb; // Menyimpan data gambar dalam bentuk memori bytes agar aman di Web Chrome

  Future<void> _pilihGambarDariGaleri() async {
    final picker = ImagePicker();
    final hasilPilihan = await picker.pickImage(source: ImageSource.gallery);

    if (hasilPilihan != null) {
      // Membaca file gambar sebagai bytes mentah, cara paling aman dan universal untuk Web
      final dataBytes = await hasilPilihan.readAsBytes();
      setState(() {
        _bytesGambarWeb = dataBytes;
      });
    }
  }

  void _simpanData() {
    if (_namaController.text.isEmpty || _alamatController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(backgroundColor: Colors.redAccent, content: Text('Nama dan Alamat wajib diisi!')),
      );
      return;
    }

    if (_bytesGambarWeb == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(backgroundColor: Colors.orangeAccent, content: Text('Mohon unggah/pilih gambar usaha Anda dahulu!')),
      );
      return;
    }

    Umkm umkmBaru = Umkm(
      nama: _namaController.text,
      kategori: _kategoriTerpilih,
      jarak: "Baru Didaftarkan",
      gambar: _bytesGambarWeb, // Menyimpan objek bytes langsung ke memori global aplikasi
      alamat: _alamatController.text,
      jamBuka: _jamBukaController.text.isEmpty ? "09.00 - 17.00 WIB" : _jamBukaController.text,
      promo: _promoController.text.isEmpty ? "Belum ada promo aktif" : _promoController.text,
      rating: 5.0,
    );

    daftarUmkm.add(umkmBaru);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(backgroundColor: Colors.green, content: Text('Usaha berhasil ditambahkan dengan gambar asli!')),
    );

    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text('Kemitraan Baru', style: TextStyle(color: Color(0xFF1A1A1A), fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: IconThemeData(color: Color(0xFF1A1A1A)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Daftarkan Usaha Anda', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: Color(0xFF1A1A1A))),
              Text('Isi data di bawah ini untuk menayangkan promo Anda.', style: TextStyle(color: Colors.grey)),
              SizedBox(height: 24),
              
              // Kotak Unggah Gambar Khusus Web & HP
              Center(
                child: GestureDetector(
                  onTap: _pilihGambarDariGaleri,
                  child: Container(
                    width: double.infinity,
                    height: 150,
                    decoration: BoxDecoration(
                      color: Colors.grey[100],
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.grey[300]!),
                    ),
                    child: _bytesGambarWeb != null
                        ? ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.memory(_bytesGambarWeb!, width: double.infinity, height: 150, fit: BoxFit.cover),
                          )
                        : Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.add_a_photo_outlined, size: 40, color: Color(0xFF1A1A1A)),
                              SizedBox(height: 8),
                              Text('Pilih Gambar Toko/Usaha dari Galeri', style: TextStyle(color: Colors.grey[600], fontWeight: FontWeight.w500)),
                            ],
                          ),
                  ),
                ),
              ),
              SizedBox(height: 24),
              
              _buildTextField(_namaController, 'Nama Usaha / Toko', Icons.storefront),
              SizedBox(height: 16),
              
              DropdownButtonFormField<String>(
                value: _kategoriTerpilih,
                decoration: InputDecoration(
                  labelText: 'Kategori Usaha',
                  prefixIcon: Icon(Icons.category_outlined, color: Color(0xFF1A1A1A)),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: Color(0xFF1A1A1A), width: 2), borderRadius: BorderRadius.circular(12)),
                ),
                items: ['Makanan', 'Laundry', 'Fotokopi/ATK', 'Kos-kosan']
                    .map((val) => DropdownMenuItem(child: Text(val), value: val))
                    .toList(),
                onChanged: (value) => setState(() => _kategoriTerpilih = value!),
              ),
              SizedBox(height: 16),
              _buildTextField(_alamatController, 'Alamat Lengkap sekitar Kampus', Icons.location_on_outlined),
              SizedBox(height: 16),
              _buildTextField(_jamBukaController, 'Jam Operasional (cth: 08.00 - 21.00)', Icons.access_time),
              SizedBox(height: 16),
              _buildTextField(_promoController, 'Promo Khusus Mahasiswa', Icons.discount_outlined, maxLines: 2),
              SizedBox(height: 32),
              
              SizedBox(
                width: double.infinity,
                height: 54,
                child: ElevatedButton(
                  onPressed: _simpanData,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFF1A1A1A),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: Text('Daftarkan Sekarang', style: TextStyle(fontSize: 16, color: Colors.white, fontWeight: FontWeight.bold)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(TextEditingController controller, String label, IconData icon, {int maxLines = 1}) {
    return TextField(
      controller: controller,
      maxLines: maxLines,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: Color(0xFF1A1A1A)),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: Color(0xFF1A1A1A), width: 2), borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}