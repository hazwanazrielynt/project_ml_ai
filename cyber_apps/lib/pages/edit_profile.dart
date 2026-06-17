import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

class EditProfilePage extends StatelessWidget {
  const EditProfilePage({super.key});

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
                    'Edit Profile',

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

              const SizedBox(height: 42),

              // PROFILE IMAGE
              Stack(
                children: [
                  Container(
                    width: 148,
                    height: 148,

                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Color(0xFFD9D9D9),
                    ),

                    child: const Icon(
                      LucideIcons.user,

                      size: 80,
                      color: Colors.white,
                    ),
                  ),

                  // ADD ICON
                  Positioned(
                    bottom: 8,
                    right: 8,

                    child: Container(
                      width: 38,
                      height: 38,

                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color(0xFF3E4FC1),
                      ),

                      child: const Icon(
                        LucideIcons.plus,

                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 28),

              // CARD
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
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    // TITLE
                    const Text(
                      'Change Nickname',

                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    const SizedBox(height: 12),

                    // INPUT
                    Container(
                      height: 42,

                      padding: const EdgeInsets.symmetric(horizontal: 14),

                      alignment: Alignment.centerLeft,

                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(7),

                        border: Border.all(color: Colors.white24, width: 0.5),
                      ),

                      child: const Text(
                        'Type new nickname',

                        style: TextStyle(
                          color: Color(0xFFC4C4C4),

                          fontSize: 12,

                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),

                    const SizedBox(height: 36),

                    // SAVE BUTTON
                    Align(
                      alignment: Alignment.centerRight,

                      child: GestureDetector(
                        onTap: () {},

                        child: Container(
                          width: 110,
                          height: 34,

                          decoration: ShapeDecoration(
                            color: const Color(0xFF3E4FC1),

                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(7),
                            ),
                          ),

                          child: const Center(
                            child: Text(
                              'Save',

                              textAlign: TextAlign.center,

                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
