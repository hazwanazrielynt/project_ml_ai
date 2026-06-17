import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0909),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 15,
            vertical: 20,
          ),

          child: Column(
            children: [

              // HEADER
              Row(
                children: [

                  Container(
                    width: 40,
                    height: 40,

                    decoration: BoxDecoration(
                      shape: BoxShape.circle,

                      border: Border.all(
                        color: Colors.white,
                        width: 0.5,
                      ),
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

                  const Text(
                    'About Us',

                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  const Spacer(),

                  const SizedBox(
                    width: 40,
                  ),
                ],
              ),

              const SizedBox(
                height: 36,
              ),

              // CONTENT CARD
              Expanded(
                child: Container(
                  width: double.infinity,

                  padding: const EdgeInsets.all(
                    20,
                  ),

                  decoration: BoxDecoration(
                    color: const Color(
                      0xFF222222,
                    ),

                    borderRadius:
                        BorderRadius.circular(
                      24,
                    ),

                    border: Border.all(
                      color: const Color(
                        0xFFD4CACA,
                      ),

                      width: 0.5,
                    ),
                  ),

                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,

                      children: [

                        const Text(
                          'Cypher',

                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight:
                                FontWeight.w600,
                          ),
                        ),

                        const SizedBox(
                          height: 12,
                        ),

                        const Text(
                          'Cypher is a machine learning-based cybersecurity application designed to help users identify potential digital threats quickly and efficiently. The application combines artificial intelligence techniques with threat analysis methods to provide real-time security assessments.',

                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            height: 1.8,
                            fontWeight:
                                FontWeight.w400,
                          ),
                        ),

                        const SizedBox(
                          height: 20,
                        ),

                        const Text(
                          'Features',

                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 15,
                            fontWeight:
                                FontWeight.w600,
                          ),
                        ),

                        const SizedBox(
                          height: 10,
                        ),

                        const Text(
                          '• URL Threat Detection using Machine Learning\n'
                          '• PDF Malware Analysis\n'
                          '• Risk Score Assessment\n'
                          '• Suspicious Link Detection\n'
                          '• JavaScript Detection in Documents\n'
                          '• Fast and Lightweight Security Scanning',

                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            height: 1.8,
                          ),
                        ),

                        const SizedBox(
                          height: 20,
                        ),

                        const Text(
                          'Project Information',

                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 15,
                            fontWeight:
                                FontWeight.w600,
                          ),
                        ),

                        const SizedBox(
                          height: 10,
                        ),

                        const Text(
                          'This application was developed as a Machine Learning and Artificial Intelligence project focusing on intrusion detection and cybersecurity awareness. Cypher aims to provide users with a simple yet effective way to analyze URLs and PDF documents before interacting with potentially dangerous content.',

                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            height: 1.8,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}