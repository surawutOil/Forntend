import 'package:flutter/material.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';

class AddHolidayTypePage extends StatefulWidget {
  const AddHolidayTypePage({Key? key}) : super(key: key);

  @override
  State<AddHolidayTypePage> createState() => _AddHolidayTypePageState();
}

class _AddHolidayTypePageState extends State<AddHolidayTypePage> {
  final TextEditingController _specialDayController = TextEditingController();
  final TextEditingController _colorHexController = TextEditingController();

  Color selectedColor = const Color(0xFF8235DC);
  String holidayStatus = "Working day";

  @override
  void initState() {
    super.initState();
    _colorHexController.text =
        '#${selectedColor.value.toRadixString(16).substring(2).toUpperCase()}';
  }

  void _pickColor() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: const Color(0xFF1B1B2F),
          contentPadding: const EdgeInsets.all(10),
          content: SingleChildScrollView(
            child: ColorPicker(
              pickerColor: selectedColor,
              onColorChanged: (color) {
                setState(() {
                  selectedColor = color;
                  _colorHexController.text =
                      '#${color.value.toRadixString(16).substring(2).toUpperCase()}';
                });
              },
              pickerAreaHeightPercent: 0.8,
              displayThumbColor: true,
              enableAlpha: false,
              paletteType: PaletteType.hsv,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Close", style: TextStyle(color: Colors.white)),
            )
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D0D18),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0D0D18),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Add holiday type",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Special day type",
              style: TextStyle(color: Colors.white70, fontSize: 14),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _specialDayController,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: "Please enter special day type",
                hintStyle: const TextStyle(color: Colors.white54),
                filled: true,
                fillColor: const Color(0xFF1B1B2F),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              "Set color",
              style: TextStyle(color: Colors.white70, fontSize: 14),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                GestureDetector(
                  onTap: _pickColor,
                  child: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: selectedColor,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.white24),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: TextField(
                    controller: _colorHexController,
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: const Color(0xFF1B1B2F),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide.none,
                      ),
                    ),
                    onChanged: (value) {
                      if (value.startsWith("#") && value.length == 7) {
                        try {
                          final hex = value.substring(1);
                          final color = Color(int.parse('FF$hex', radix: 16));
                          setState(() => selectedColor = color);
                        } catch (_) {}
                      }
                    },
                  ),
                )
              ],
            ),
            const SizedBox(height: 20),
            const Text(
              "Holiday type status",
              style: TextStyle(color: Colors.white70, fontSize: 14),
            ),
            Row(
              children: [
                Radio(
                  value: "Working day",
                  groupValue: holidayStatus,
                  activeColor: Colors.white,
                  onChanged: (value) {
                    setState(() => holidayStatus = value!);
                  },
                ),
                const Text("Working day", style: TextStyle(color: Colors.white)),
                const SizedBox(width: 20),
                Radio(
                  value: "Day off",
                  groupValue: holidayStatus,
                  activeColor: Colors.white,
                  onChanged: (value) {
                    setState(() => holidayStatus = value!);
                  },
                ),
                const Text("Day off", style: TextStyle(color: Colors.white)),
              ],
            ),
            const Spacer(),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF3A3A50),
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text("Cancel",
                        style: TextStyle(color: Colors.white)),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      // TODO: save logic
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF5F5FFF),
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child:
                        const Text("Add", style: TextStyle(color: Colors.white)),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
