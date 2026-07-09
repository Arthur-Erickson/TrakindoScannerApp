import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import '../services/api_service.dart';
import '../models/employee_license.dart';

class ScannerScreen extends StatefulWidget {
  const ScannerScreen({super.key});

  @override
  State<ScannerScreen> createState() => _ScannerScreenState();
}

class _ScannerScreenState extends State<ScannerScreen> {
  // Controller untuk mengatur kamera (nyala/mati/flash)
  final MobileScannerController cameraController = MobileScannerController();

  // Mencegah kamera melakukan scan berkali-kali secara bersamaan
  bool _isProcessing = false;

  Future<void> _handleScan(BarcodeCapture capture) async {
    if (_isProcessing) return;

    final List<Barcode> barcodes = capture.barcodes;
    if (barcodes.isEmpty) return;

    final String code = barcodes.first.rawValue ?? '';
    if (code.isEmpty) return;

    setState(() {
      _isProcessing = true;
    });

    // 1. Tampilkan animasi loading saat memanggil API
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const Center(child: CircularProgressIndicator()),
    );

    // 2. Panggil API C# yang sudah kita buat
    final EmployeeLicense? data = await ApiService.fetchLicense(code);

    // 3. Tutup animasi loading
    if (!mounted) return;
    Navigator.pop(context);

    // 4. Tampilkan hasilnya
    if (data != null) {
      _showResultDialog(data);
    } else {
      _showErrorDialog(code);
    }
  }

  // Tampilan pop-up jika data ditemukan
  void _showResultDialog(EmployeeLicense data) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Text('Lisensi Valid ✅',
            style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Nama: ${data.fullName}',
                style:
                    const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 8),
            Text('Jabatan: ${data.jabatan}'),
            Text('Departemen: ${data.department}'),
            const Divider(),
            Text('Lisensi: ${data.licenseDescription}'),
            Text('Kimper No: ${data.kimperNo}'),
            Text('Status: ${data.status}'),
          ],
        ),
        actions: [
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context); // Tutup dialog
              setState(() {
                _isProcessing = false; // Izinkan scan lagi
              });
            },
            child: const Text('Scan Lagi'),
          ),
        ],
      ),
    );
  }

  // Tampilan pop-up jika data kosong/tidak ditemukan
  void _showErrorDialog(String code) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Text('Tidak Ditemukan ❌',
            style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
        content:
            Text('Data lisensi untuk barcode "$code" tidak ada di database.'),
        actions: [
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() {
                _isProcessing = false;
              });
            },
            child: const Text('Coba Lagi'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Trakindo License Scanner'),
        backgroundColor: Colors.amber, // Warna khas alat berat
        actions: [
          IconButton(
            icon: const Icon(Icons.flash_on),
            onPressed: () => cameraController.toggleTorch(),
          ),
        ],
      ),
      body: Stack(
        children: [
          // Area Kamera
          MobileScanner(
            controller: cameraController,
            onDetect: _handleScan,
          ),
          // Area Bingkai Scanner (Kosmetik)
          Center(
            child: Container(
              width: 250,
              height: 250,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.amber, width: 4),
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
