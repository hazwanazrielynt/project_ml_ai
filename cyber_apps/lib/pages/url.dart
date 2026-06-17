import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

import 'scanning.dart';

class UrlPage extends StatefulWidget {
  const UrlPage({super.key});

  @override
  State<UrlPage> createState() => _UrlPageState();
}

class _UrlPageState extends State<UrlPage> {
  // url controller
  final TextEditingController urlController = TextEditingController();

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
                  Column(
                    children: const [
                      Text(
                        'Scan URL',

                        textAlign: TextAlign.center,

                        style: TextStyle(
                          color: Colors.white,

                          fontSize: 24,

                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),

                  const Spacer(),

                  const SizedBox(width: 40),
                ],
              ),

              const SizedBox(height: 60),

              // URL CARD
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
                      'Enter URL',

                      style: TextStyle(
                        color: Colors.white,

                        fontSize: 20,

                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    const SizedBox(height: 18),

                    // INPUT
                    Container(
                      height: 40,

                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(7),

                        border: Border.all(
                          color: const Color(0xFFD5CBCB),

                          width: 0.5,
                        ),
                      ),

                      child: TextField(
                        controller: urlController,

                        style: const TextStyle(
                          color: Colors.white,

                          fontSize: 12,

                          fontWeight: FontWeight.w500,
                        ),

                        decoration: const InputDecoration(
                          hintText: 'Here type url',

                          hintStyle: TextStyle(
                            color: Color(0xFFC4C4C4),

                            fontSize: 12,

                            fontWeight: FontWeight.w500,
                          ),

                          border: InputBorder.none,

                          contentPadding: EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 12,
                          ),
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
                          // CHECK EMPTY

                          if (urlController.text.isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Please enter URL')),
                            );

                            return;
                          }

                          // OPEN SCANNING

                          Navigator.push(
                            context,

                            MaterialPageRoute(
                              builder: (context) => ScanningPage(
                                // DYNAMIC TYPE
                                scanType: 'URL',

                                // DYNAMIC VALUE
                                scanValue: urlController.text,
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

              const SizedBox(height: 38),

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

                    _tipItem('Enter the complete URL\nincluding https://'),

                    const SizedBox(height: 18),

                    _tipItem('Check the domain carefully'),

                    const SizedBox(height: 18),

                    _tipItem('We never store your data'),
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
