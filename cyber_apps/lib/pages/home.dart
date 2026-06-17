import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../widget/feature_card.dart';

import 'url.dart';
import 'file.dart';
import 'history.dart';
import 'profile.dart';
import 'scanning.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController urlController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF050505),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // HEADER
              Stack(
                children: [
                  Container(
                    height: 270,
                    width: double.infinity,

                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,

                        colors: [
                          Color(0xFF6C7DFF),
                          Color(0xFF3342A6),
                          Color(0xFF050505),
                        ],

                        stops: [0.0, 0.45, 1.0],
                      ),
                    ),
                  ),

                  // DARK OVERLAY
                  Positioned.fill(
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,

                          colors: [
                            Colors.transparent,
                            Colors.black.withOpacity(0.85),
                          ],
                        ),
                      ),
                    ),
                  ),

                  // LIGHT EFFECT
                  Positioned(
                    top: -80,
                    right: -40,

                    child: Container(
                      width: 180,
                      height: 180,

                      decoration: BoxDecoration(
                        shape: BoxShape.circle,

                        color: Colors.white.withOpacity(0.15),
                      ),
                    ),
                  ),

                  // BLUE ACCENT
                  Positioned(
                    top: 40,
                    right: 40,

                    child: Container(
                      width: 120,
                      height: 120,

                      decoration: BoxDecoration(
                        shape: BoxShape.circle,

                        color: const Color(0xFF7F91FF).withOpacity(0.18),
                      ),
                    ),
                  ),

                  // CONTENT
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 22,
                      vertical: 24,
                    ),

                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        // LOGO
                        const Text(
                          'CYPHER',

                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            letterSpacing: 2,
                            fontWeight: FontWeight.w600,
                          ),
                        ),

                        const SizedBox(height: 105),

                        // TITLE
                        const Text(
                          'Hello, Mark',

                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 40,
                            fontWeight: FontWeight.w700,
                          ),
                        ),

                        const SizedBox(height: 2),

                        const Text(
                          'Stay safe, stay secure',

                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              // QUICK SCAN CARD
              Transform.translate(
                offset: const Offset(0, -25),

                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 14),

                  child: Container(
                    padding: const EdgeInsets.all(18),

                    decoration: BoxDecoration(
                      color: const Color(0xFF1F1F1F),

                      borderRadius: BorderRadius.circular(24),

                      border: Border.all(color: Colors.white24, width: 0.7),
                    ),

                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        // TITLE
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,

                          crossAxisAlignment: CrossAxisAlignment.start,

                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,

                              children: const [
                                Text(
                                  'Quick Scan',

                                  style: TextStyle(
                                    color: Colors.white,

                                    fontSize: 20,

                                    fontWeight: FontWeight.w600,
                                  ),
                                ),

                                SizedBox(height: 2),

                                Text(
                                  'Scan url',

                                  style: TextStyle(
                                    color: Color(0xFFC4C4C4),

                                    fontSize: 15,

                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),

                            const Padding(
                              padding: EdgeInsets.only(top: 2),

                              child: Icon(
                                LucideIcons.scanLine,

                                color: Colors.white,

                                size: 24,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 18),

                        // INPUT
                        Container(
                          height: 38,

                          padding: const EdgeInsets.symmetric(horizontal: 14),

                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: Colors.white24),
                          ),

                          child: TextField(
                            controller: urlController,

                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                            ),

                            decoration: const InputDecoration(
                              border: InputBorder.none,

                              contentPadding: EdgeInsets.symmetric(
                                vertical:11,
                              ),

                              hintText: 'https://example.com',

                              hintStyle: TextStyle(
                                color: Color(0xFFC4C4C4),
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 14),
                        // BUTTON
                        SizedBox(
                          width: double.infinity,

                          height: 48,

                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              elevation: 0,

                              backgroundColor: const Color(0xFF4658D1),

                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),

                            onPressed: () {
                              if (urlController.text.trim().isEmpty) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('Please enter URL'),
                                  ),
                                );

                                return;
                              }

                              Navigator.push(
                                context,

                                MaterialPageRoute(
                                  builder: (context) => ScanningPage(
                                    scanType: 'URL',

                                    scanValue: urlController.text.trim(),
                                  ),
                                ),
                              );
                            },

                            child: const Text(
                              'Scan Now',

                              style: TextStyle(
                                color: Colors.white,

                                fontSize: 21,

                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // FEATURES
              Transform.translate(
                offset: const Offset(0, -6),

                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 14),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      const Text(
                        'Features',

                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                        ),
                      ),

                      const SizedBox(height: 8),

                      GridView.count(
                        shrinkWrap: true,

                        physics: const NeverScrollableScrollPhysics(),

                        crossAxisCount: 2,

                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,

                        childAspectRatio: 1.22,

                        children: [
                          // URL
                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,

                                MaterialPageRoute(
                                  builder: (context) => const UrlPage(),
                                ),
                              );
                            },

                            child: const FeatureCard(
                              icon: LucideIcons.layoutGrid,

                              title: 'Scan URL',

                              subtitle: 'Check website\nsafety',
                            ),
                          ),

                          // FILE
                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,

                                MaterialPageRoute(
                                  builder: (context) => const FilePage(),
                                ),
                              );
                            },

                            child: const FeatureCard(
                              icon: LucideIcons.file,

                              title: 'Scan File',

                              subtitle: 'Analyze file for\nthreats',
                            ),
                          ),

                          // HISTORY
                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,

                                MaterialPageRoute(
                                  builder: (context) => const HistoryPage(),
                                ),
                              );
                            },

                            child: const FeatureCard(
                              icon: LucideIcons.history,

                              title: 'History',

                              subtitle: 'View past\nresults',
                            ),
                          ),

                          // PROFILE
                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,

                                MaterialPageRoute(
                                  builder: (context) => const ProfilePage(),
                                ),
                              );
                            },

                            child: const FeatureCard(
                              icon: LucideIcons.user,

                              title: 'Profile',

                              subtitle: 'Manage your\naccount',
                            ),
                          ),
                        ],
                      ),
                    ],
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
