import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:file_picker/file_picker.dart';

import 'scanning.dart';

class FilePage extends StatefulWidget {
  const FilePage({super.key});

  @override
  State<FilePage> createState() => _FilePageState();
}

class _FilePageState extends State<FilePage> {
  String selectedFile = 'Tap here to select PDF';

  String? selectedFilePath;

  Future<void> pickPdf() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,

      allowedExtensions: ['pdf'],
    );

    if (result != null) {
      setState(() {
        selectedFile = result.files.single.name;

        selectedFilePath = result.files.single.path;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0909),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 18),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              // HEADER
              Row(
                children: [
                  // BACK BUTTON
                  Container(
                    width: 40,
                    height: 40,

                    decoration: BoxDecoration(
                      shape: BoxShape.circle,

                      border: Border.all(color: Colors.white, width: 0.5),
                    ),

                    child: IconButton(
                      padding: EdgeInsets.zero,

                      onPressed: () {
                        Navigator.pop(context);
                      },

                      icon: const Icon(
                        LucideIcons.chevronLeft,

                        color: Colors.white,

                        size: 20,
                      ),
                    ),
                  ),

                  const Spacer(),

                  // TITLE
                  const Text(
                    'Scan File',

                    textAlign: TextAlign.center,

                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  const Spacer(),

                  const SizedBox(width: 40),
                ],
              ),

              const SizedBox(height: 60),

              // DROP FILE CARD
              Container(
                width: double.infinity,

                padding: const EdgeInsets.all(20),

                decoration: BoxDecoration(
                  color: const Color(0xFF222222),

                  borderRadius: BorderRadius.circular(24),

                  border: Border.all(
                    color: const Color(0xFFD4CACA),

                    width: 0.5,
                  ),
                ),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    const Text(
                      'Drop File',

                      style: TextStyle(
                        color: Colors.white,

                        fontSize: 20,

                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    const SizedBox(height: 18),

                    // DROP AREA
                    GestureDetector(
                      onTap: pickPdf,

                      child: Container(
                        width: double.infinity,

                        height: 122,

                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(7),

                          border: Border.all(
                            color: const Color(0xFFD5CBCB),

                            width: 0.5,
                          ),
                        ),

                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,

                          children: [
                            Opacity(
                              opacity: 0.5,

                              child: Icon(
                                LucideIcons.file,

                                size: 32,

                                color: Colors.white,
                              ),
                            ),

                            const SizedBox(height: 10),

                            Opacity(
                              opacity: 0.5,

                              child: Text(
                                selectedFile,

                                textAlign: TextAlign.center,

                                style: const TextStyle(
                                  color: Color(0xFFC4C4C4),

                                  fontSize: 12,

                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),

                    // BUTTON
                    SizedBox(
                      width: double.infinity,

                      height: 42,

                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          elevation: 0,

                          backgroundColor: const Color(0xFF3E4FC1),

                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(7),
                          ),
                        ),

                        onPressed: () {
                          if (selectedFilePath == null) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Please select PDF file'),
                              ),
                            );

                            return;
                          }

                          Navigator.push(
                            context,

                            MaterialPageRoute(
                              builder: (context) => ScanningPage(
                                scanType: 'PDF',

                                scanValue: selectedFilePath!,
                              ),
                            ),
                          );
                        },

                        child: const Text(
                          'Scan Now',

                          style: TextStyle(
                            color: Colors.white,

                            fontSize: 20,

                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 32),

              // TIPS CARD
              Container(
                width: double.infinity,

                padding: const EdgeInsets.all(20),

                decoration: BoxDecoration(
                  color: const Color(0xFF222222),

                  borderRadius: BorderRadius.circular(24),

                  border: Border.all(
                    color: const Color(0xFFD4CACA),

                    width: 0.5,
                  ),
                ),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    const Text(
                      'Tips',

                      style: TextStyle(
                        color: Colors.white,

                        fontSize: 20,

                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    const SizedBox(height: 24),

                    _tipItem('Scan before opening\nunknown files'),

                    const SizedBox(height: 18),

                    _tipItem('Large files may take longer'),

                    const SizedBox(height: 18),

                    _tipItem('Your data stays private'),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _tipItem(String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [
        const Padding(
          padding: EdgeInsets.only(top: 6),

          child: Icon(Icons.circle, size: 6, color: Color(0xFFC4C4C4)),
        ),

        const SizedBox(width: 10),

        Expanded(
          child: Text(
            text,

            style: const TextStyle(
              color: Color(0xFFC4C4C4),

              fontSize: 14,

              height: 1.4,

              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }
}
