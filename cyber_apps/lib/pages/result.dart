import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

class ResultPage extends StatelessWidget {
  final bool isSafe;

  final String target;
  final String riskScore;
  final String confidence;
  final String scanTime;

  const ResultPage({
    super.key,

    required this.isSafe,

    required this.target,

    required this.riskScore,

    required this.confidence,

    required this.scanTime,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0909),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),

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
                    'Result',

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

              const SizedBox(height: 72),

              // ICON
              Icon(
                isSafe ? LucideIcons.shieldCheck : LucideIcons.shieldAlert,

                size: 180,

                color: isSafe
                    ? const Color(0xFFA2D9AE)
                    : const Color(0xFFE98B8B),
              ),

              const SizedBox(height: 24),

              // STATUS
              Text(
                isSafe ? 'Safe' : 'Threat Detected',

                textAlign: TextAlign.center,

                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(height: 6),

              // DESCRIPTION
              Text(
                isSafe
                    ? 'The scan is complete and no threats were found'
                    : 'Malicious Content Detected',

                textAlign: TextAlign.center,

                style: const TextStyle(
                  color: Color(0xFFC4C4C4),

                  fontSize: 12,

                  fontWeight: FontWeight.w500,
                ),
              ),

              const SizedBox(height: 36),

              // RESULT CARD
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

                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      _buildInfoRow(title: 'Target', value: target),

                      const SizedBox(height: 26),

                      _buildInfoRow(title: 'Risk Score', value: riskScore),

                      const SizedBox(height: 26),

                      _buildInfoRow(title: 'Confidence', value: confidence),

                      const SizedBox(height: 26),

                      _buildInfoRow(title: 'Scan Time', value: scanTime),
                    ],
                  ),
                ),
              ),

              const Spacer(),

              // BUTTON
              SizedBox(
                width: double.infinity,
                height: 48,

                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    elevation: 0,

                    backgroundColor: const Color(0xFF3E4FC1),

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(7),
                    ),
                  ),

                  onPressed: () {
                    Navigator.pop(context);
                  },

                  child: const Text(
                    'Scan Another',

                    textAlign: TextAlign.center,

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
      ),
    );
  }

  // =========================
  // INFO ROW
  // =========================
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
          width: 150,

          child: Text(
            value,

            textAlign: TextAlign.right,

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
