import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class Qr extends StatefulWidget {
  const Qr({super.key});

  @override
  State<Qr> createState() => _QrState();
}

class _QrState extends State<Qr> {
  final controller = MobileScannerController();
  String qescaner = "";
  bool hasScanned = false;
  File? _image;
  final _picker = ImagePicker();
  pickImage() async {
  final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
  if (pickedFile != null) {
    final file = File(pickedFile.path);
    setState(() {
      _image = file;
    });

    // สแกนจากรูปที่เลือก
    final result = await controller.analyzeImage(file.path);

    if (result != null && result.barcodes.isNotEmpty) {
      final barcode = result.barcodes.first;
      final code = barcode.rawValue;
      if (code != null) {
        setState(() {
          qescaner = code;
        });
        showDialogWithResult(code);
      }
    } else {
      // ถ้าไม่มี QR code ในรูป
      showDialog(
        context: context,
        builder: (_) => const AlertDialog(
          title: Text('ไม่พบ QR Code'),
          content: Text('ไม่สามารถอ่าน QR Code จากรูปภาพที่เลือกได้'),
        ),
      );
    }
  }
}
  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  Future<void> getLostData() async {
    final ImagePicker picker = ImagePicker();
    final LostDataResponse response = await picker.retrieveLostData();
    if (response.isEmpty) {
      return;
    }
    // final List<XFile>? files = response.files;
    // if (files != null) {
    //   _handleLostFiles(files);
    // } else {
    //   _handleError(response.exception);
    // }
  }

  void showDialogWithResult(String code) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('ผลลัพธ์จาก QR'),
        content: Text(code),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() => hasScanned = false);
            },
            child: const Text('ปิด'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      body: Column(
        children: [
          Container(
            height: screenHeight * 0.7, // 60% ของหน้าจอ
            color: Colors.blue,
            child: Stack(
              children: [
                MobileScanner(
                  controller: controller,
                  onDetect: (capture) {
                    if (hasScanned) return; // ไม่ให้สแกนซ้ำ
                    final List<Barcode> barcodes = capture.barcodes;
                    if (barcodes.isNotEmpty &&
                        barcodes.first.rawValue != null) {
                      final code = barcodes.first.rawValue!;
                      setState(() {
                        qescaner = code;
                        hasScanned = true;
                      });
                      // showDialogWithResult(code);
                    }
                  },
                ),
                Container(
                  decoration: ShapeDecoration(
                    shape: QrScannerOverlayShape(
                      borderColor: Colors.white,
                      borderRadius: 12,
                      borderLength: 32,
                      borderWidth: 4,
                      overlayColor: Colors.black.withOpacity(0.6),
                      cutOutSize: MediaQuery.of(context).size.width * 0.7,
                    ),
                  ),
                ),
                Positioned(
                  bottom: 32,
                  left: 0,
                  right: 0,
                  child: Center(
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black.withOpacity(0.5),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 12,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(24),
                        ),
                      ),
                      icon: const Icon(Icons.qr_code_scanner),
                      label: const Text('แสกนคิวอาร์โค้ดผ่านรูป'),
                      onPressed: () {
                         pickImage();
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),

          // ส่วนแสดงข้อมูล QR ที่สแกนได้
          Container(
            height: screenHeight * 0.3, // 40% ล่าง
            width: double.infinity,
            color: Colors.white,
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "ข้อมูลจาก QR Code",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                Text(
                  qescaner.isNotEmpty ? qescaner : 'ยังไม่มีข้อมูล QR',
                  style: TextStyle(fontSize: 16),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// Custom overlay shape for QR scanner
class QrScannerOverlayShape extends ShapeBorder {
  final Color borderColor;
  final double borderWidth;
  final Color overlayColor;
  final double borderRadius;
  final double borderLength;
  final double cutOutSize;

  const QrScannerOverlayShape({
    this.borderColor = Colors.white,
    this.borderWidth = 3.0,
    this.overlayColor = const Color.fromRGBO(0, 0, 0, 80),
    this.borderRadius = 0,
    this.borderLength = 40,
    this.cutOutSize = 250,
  });

  @override
  EdgeInsetsGeometry get dimensions => const EdgeInsets.all(10);

  @override
  Path getInnerPath(Rect rect, {TextDirection? textDirection}) {
    return Path()
      ..fillType = PathFillType.evenOdd
      ..addPath(getOuterPath(rect), Offset.zero);
  }

  @override
  Path getOuterPath(Rect rect, {TextDirection? textDirection}) {
    Path path = Path()..addRect(rect);
    Path cutOut = Path()
      ..addRRect(
        RRect.fromRectAndRadius(
          Rect.fromCenter(
            center: rect.center,
            width: cutOutSize,
            height: cutOutSize,
          ),
          Radius.circular(borderRadius),
        ),
      );
    return Path.combine(PathOperation.difference, path, cutOut);
  }

  @override
  void paint(Canvas canvas, Rect rect, {TextDirection? textDirection}) {
    final paint = Paint()
      ..color = overlayColor
      ..style = PaintingStyle.fill;

    canvas.drawPath(getOuterPath(rect), paint);

    final borderPaint = Paint()
      ..color = borderColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = borderWidth;

    final cutOutRect = Rect.fromCenter(
      center: rect.center,
      width: cutOutSize,
      height: cutOutSize,
    );

    // Draw corner borders
    final corners = [
      // Top-left
      Rect.fromLTWH(cutOutRect.left, cutOutRect.top, borderLength, borderWidth),
      Rect.fromLTWH(cutOutRect.left, cutOutRect.top, borderWidth, borderLength),
      // Top-right
      Rect.fromLTWH(
        cutOutRect.right - borderLength,
        cutOutRect.top,
        borderLength,
        borderWidth,
      ),
      Rect.fromLTWH(
        cutOutRect.right - borderWidth,
        cutOutRect.top,
        borderWidth,
        borderLength,
      ),
      // Bottom-left
      Rect.fromLTWH(
        cutOutRect.left,
        cutOutRect.bottom - borderWidth,
        borderLength,
        borderWidth,
      ),
      Rect.fromLTWH(
        cutOutRect.left,
        cutOutRect.bottom - borderLength,
        borderWidth,
        borderLength,
      ),
      // Bottom-right
      Rect.fromLTWH(
        cutOutRect.right - borderLength,
        cutOutRect.bottom - borderWidth,
        borderLength,
        borderWidth,
      ),
      Rect.fromLTWH(
        cutOutRect.right - borderWidth,
        cutOutRect.bottom - borderLength,
        borderWidth,
        borderLength,
      ),
    ];

    for (final corner in corners) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(corner, Radius.circular(borderRadius)),
        borderPaint,
      );
    }
  }

  @override
  ShapeBorder scale(double t) {
    return QrScannerOverlayShape(
      borderColor: borderColor,
      borderWidth: borderWidth,
      overlayColor: overlayColor,
      borderRadius: borderRadius,
      borderLength: borderLength,
      cutOutSize: cutOutSize,
    );
  }
}
