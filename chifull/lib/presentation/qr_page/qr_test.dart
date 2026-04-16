import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class QrTest extends StatefulWidget {
  const QrTest({super.key});

  @override
  State<QrTest> createState() => _QrTestState();
}

class _QrTestState extends State<QrTest> {
  File? _image;
  final _picker = ImagePicker();
  pickImage() async {
    final PickedFile = await _picker.pickImage(source: ImageSource.gallery);

    if (PickedFile != null) {
      _image = File(PickedFile.path);
      setState(() {
        
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Image picker")),
      body: Center(
        child: _image == null ? Text("no picked") : Image.file(_image!),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          pickImage();
        },
        child: const Icon(Icons.camera_alt),
      ),
    );
  }
}
