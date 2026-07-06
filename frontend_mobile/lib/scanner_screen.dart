import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class ScannerScreen extends StatefulWidget {
  const ScannerScreen({super.key});

  @override
  State<ScannerScreen> createState() => _ScannerScreenState();
}

class _ScannerScreenState extends State<ScannerScreen> {
  MobileScannerController cameraController = MobileScannerController();
  bool isProcessing = false;

  Future<void> fetchEmployeeData(String nik) async {
    setState(() => isProcessing = true);

    try {
      // Mengambil data dari Backend API C# yang sudah kamu buat
      final response =
          await http.get(Uri.parse('http://localhost:5114/api/scanner/$nik'));

      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);
        _showDataDialog(data);
      } else {
        _showErrorDialog(
            "Karyawan dengan NIK $nik tidak ditemukan di database.");
      }
    } catch (e) {
      _showErrorDialog(
          "Gagal terhubung ke API. Pastikan API C# sedang menyala.");
    } finally {
      setState(() => isProcessing = false);
    }
  }

  void _showDataDialog(Map<String, dynamic> data) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: Text(data['nama'] ?? 'Tanpa Nama',
            style: const TextStyle(fontWeight: FontWeight.bold)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("NIK: ${data['nik']}"),
            Text("Posisi: ${data['posisi']}"),
            Text("Gol. Darah: ${data['golonganDarah']}"),
            Text("Kontak Darurat: ${data['kontakDarurat']}"),
            const Divider(),
            Text("Status SIO: ${data['statusSIO']}",
                style: TextStyle(
                    color: data['statusSIO'].toString().contains("Aktif")
                        ? Colors.green
                        : Colors.red,
                    fontWeight: FontWeight.bold)),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              cameraController.start();
            },
            child: const Text("Tutup & Scan Lagi"),
          )
        ],
      ),
    );
  }

  void _showErrorDialog(String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Peringatan"),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              cameraController.start();
            },
            child: const Text("OK"),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Scan Helm Karyawan",
            style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.amber,
      ),
      body: Stack(
        children: [
          MobileScanner(
            controller: cameraController,
            onDetect: (capture) {
              if (isProcessing) return;

              final List<Barcode> barcodes = capture.barcodes;
              if (barcodes.isNotEmpty && barcodes.first.rawValue != null) {
                final String scannedNik = barcodes.first.rawValue!;
                cameraController.stop();
                fetchEmployeeData(scannedNik);
              }
            },
          ),
          if (isProcessing) const Center(child: CircularProgressIndicator()),
        ],
      ),
    );
  }
}
