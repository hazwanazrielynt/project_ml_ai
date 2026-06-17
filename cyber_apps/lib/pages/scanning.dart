import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:http/http.dart' as http;

import 'result.dart';

class ScanningPage extends StatefulWidget {
  final String scanType;
  final String scanValue;

  const ScanningPage({
    super.key,
    required this.scanType,
    required this.scanValue,
  });

  @override
  State<ScanningPage> createState() => _ScanningPageState();
}

class _ScanningPageState extends State<ScanningPage> {
  String loadingDots = '.';

  @override
  void initState() {
    super.initState();

    _startLoadingAnimation();

    if (widget.scanType == 'URL') {
      scanUrl();
    } else {
      scanPdf();
    }
  }

  // URL SCAN
  Future<void> scanUrl() async {
    try {
      final response = await http.post(
        Uri.parse('http://10.183.141.8:8000/scan-url'),

        headers: {'Content-Type': 'application/json'},

        body: jsonEncode({'url': widget.scanValue}),
      );

      final data = jsonDecode(response.body);

      bool isSafe = data['safe'];

      Navigator.pushReplacement(
        context,

        MaterialPageRoute(
          builder: (context) => ResultPage(
            isSafe: isSafe,

            target: widget.scanValue,

            riskScore: data['risk_score'],

            confidence: data['confidence'],

            scanTime: data['scan_time'],
          ),
        ),
      );
    } catch (e) {
      print('URL ERROR: $e');
    }
  }

  // PDF SCAN
  Future<void> scanPdf() async {
    try {
      var request = http.MultipartRequest(
        'POST',

        Uri.parse('http://10.183.141.8:8000/scan-pdf'),
      );

      request.files.add(
        await http.MultipartFile.fromPath('file', widget.scanValue),
      );

      var streamedResponse = await request.send();

      var response = await http.Response.fromStream(streamedResponse);

      final data = jsonDecode(response.body);

      bool isSafe = data['safe'];

      Navigator.pushReplacement(
        context,

        MaterialPageRoute(
          builder: (context) => ResultPage(
            isSafe: isSafe,

            target: File(
              widget.scanValue,
            ).path.split(Platform.pathSeparator).last,

            riskScore: data['risk_score'],

            confidence: '-',

            scanTime: data['scan_time'],
          ),
        ),
      );
    } catch (e) {
      print('PDF ERROR: $e');
    }
  }

  // LOADING ANIMATION
  void _startLoadingAnimation() {
    Future.doWhile(() async {
      await Future.delayed(const Duration(milliseconds: 500));

      if (!mounted) {
        return false;
      }

      setState(() {
        if (loadingDots == '.') {
          loadingDots = '..';
        } else if (loadingDots == '..') {
          loadingDots = '...';
        } else {
          loadingDots = '.';
        }
      });

      return true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0909),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),

          child: Column(
            children: [
              Row(
                children: [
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

                  const Text(
                    'Scanning',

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

              const SizedBox(height: 62),

              Stack(
                alignment: Alignment.center,

                children: [
                  SizedBox(
                    width: 210,
                    height: 210,

                    child: CircularProgressIndicator(
                      strokeWidth: 3,

                      valueColor: const AlwaysStoppedAnimation(
                        Color(0xFF6173FF),
                      ),

                      backgroundColor: Colors.white10,
                    ),
                  ),

                  Container(
                    width: 180,
                    height: 180,

                    decoration: BoxDecoration(
                      shape: BoxShape.circle,

                      gradient: const LinearGradient(
                        begin: Alignment.topLeft,

                        end: Alignment.bottomRight,

                        colors: [Color(0xFF6173FF), Color(0xFF3E4FC1)],
                      ),
                    ),

                    child: const Center(
                      child: Icon(
                        LucideIcons.shield,

                        color: Colors.white,

                        size: 74,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 28),

              const Text(
                'Scanning...',

                textAlign: TextAlign.center,

                style: TextStyle(
                  color: Colors.white,

                  fontSize: 24,

                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(height: 4),

              const Text(
                'Scanning in progress, please wait',

                textAlign: TextAlign.center,

                style: TextStyle(
                  color: Color(0xFFC4C4C4),

                  fontSize: 12,

                  fontWeight: FontWeight.w500,
                ),
              ),

              const SizedBox(height: 42),

              Container(
                width: double.infinity,

                padding: const EdgeInsets.all(18),

                decoration: BoxDecoration(
                  color: const Color(0xFF222222),

                  borderRadius: BorderRadius.circular(24),

                  border: Border.all(
                    color: const Color(0xFFD4CACA),

                    width: 0.5,
                  ),
                ),

                child: Column(
                  children: [
                    _buildInfoRow(
                      title: widget.scanType,

                      value: widget.scanValue,
                    ),

                    const SizedBox(height: 26),

                    _buildInfoRow(title: 'Risk Score', value: loadingDots),

                    if (widget.scanType == 'URL') ...[
                      const SizedBox(height: 26),

                      _buildInfoRow(title: 'Confidence', value: loadingDots),
                    ],

                    const SizedBox(height: 26),

                    _buildInfoRow(title: 'Scan Time', value: loadingDots),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoRow({required String title, required String value}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,

      crossAxisAlignment: CrossAxisAlignment.start,

      children: [
        Text(
          title,

          style: const TextStyle(
            color: Colors.white,

            fontSize: 15,

            fontWeight: FontWeight.w600,
          ),
        ),

        SizedBox(
          width: 130,

          child: Text(
            value,

            textAlign: TextAlign.right,

            overflow: TextOverflow.ellipsis,

            style: const TextStyle(
              color: Colors.white,

              fontSize: 12,

              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }
}
