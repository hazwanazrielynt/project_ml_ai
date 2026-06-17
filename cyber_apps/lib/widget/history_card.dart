import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

class HistoryCard extends StatelessWidget {

  final String title;
  final String status;
  final String time;
  final bool isSafe;

  const HistoryCard({
    super.key,

    required this.title,
    required this.status,
    required this.time,
    required this.isSafe,
  });

  @override
  Widget build(BuildContext context) {

    return Container(

      width: double.infinity,
      height: 77,

      padding:
          const EdgeInsets.symmetric(
        horizontal: 16,
      ),

      decoration: BoxDecoration(
        color: const Color(0xFF222222),

        borderRadius:
            BorderRadius.circular(24),

        border: Border.all(
          color: const Color(
              0xFFD4CACA),

          width: 0.5,
        ),
      ),

      child: Row(
        children: [

          // ICON
          Container(
            width: 42,
            height: 42,

            decoration: BoxDecoration(
              shape: BoxShape.circle,

              border: Border.all(
                color: isSafe
                    ? const Color(
                        0xFF73FB95)
                    : const Color(
                        0xFFFB7373),

                width: 1.8,
              ),
            ),

            child: Icon(
              isSafe
                  ? LucideIcons
                      .shieldCheck
                  : LucideIcons
                      .shieldAlert,

              color: isSafe
                  ? const Color(
                      0xFF73FB95)
                  : const Color(
                      0xFFFB7373),

              size: 22,
            ),
          ),

          const SizedBox(width: 14),

          // TEXT
          Expanded(
            child: Column(
              mainAxisAlignment:
                  MainAxisAlignment
                      .center,

              crossAxisAlignment:
                  CrossAxisAlignment
                      .start,

              children: [

                // TITLE
                Text(
                  title,

                  style:
                      const TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight:
                        FontWeight
                            .w600,
                  ),
                ),

                const SizedBox(
                    height: 2),

                // STATUS
                Text(
                  status,

                  style: TextStyle(
                    color: isSafe
                        ? const Color(
                            0xFF73FB95)
                        : const Color(
                            0xFFFB7373),

                    fontSize: 12,

                    fontWeight:
                        FontWeight
                            .w600,
                  ),
                ),
              ],
            ),
          ),

          // TIME
          Text(
            time,

            style: const TextStyle(
              color:
                  Color(0xFFC4C4C4),

              fontSize: 12,

              fontWeight:
                  FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}