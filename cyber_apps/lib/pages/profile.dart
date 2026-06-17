import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'edit_profile.dart';
import 'change_password.dart';
import 'about.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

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
                    'Profile',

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
              Container(
                width: 148,
                height: 148,

                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color(0xFFD9D9D9),
                ),

                clipBehavior: Clip.antiAlias,

                child: Image.network(
                  'https://i.pinimg.com/736x/34/7d/18/347d18af3e0ba0c05d5017f12718602a.jpg',

                  fit: BoxFit.cover,
                ),
              ),

              const SizedBox(height: 18),

              // USERNAME
              const Text(
                'Mark',

                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(height: 42),

              // ACCOUNT LABEL
              const Align(
                alignment: Alignment.centerLeft,

                child: Text(
                  'Account',

                  style: TextStyle(
                    color: Color(0xFF6B6B6B),
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),

              const SizedBox(height: 10),

              // ACCOUNT CARD
              Container(
                width: double.infinity,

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
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,

                          MaterialPageRoute(
                            builder: (context) => const EditProfilePage(),
                          ),
                        );
                      },

                      child: _buildMenuItem(title: 'Edit Profile'),
                    ),

                    _buildDivider(),

                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,

                          MaterialPageRoute(
                            builder: (context) => const ChangePasswordPage(),
                          ),
                        );
                      },

                      child: _buildMenuItem(title: 'Change Password'),
                    ),

                    _buildDivider(),

                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const AboutPage(),
                          ),
                        );
                      },
                      child: _buildMenuItem(title: 'About Us'),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 18),

              // LOGOUT BUTTON
              Container(
                width: double.infinity,
                height: 58,

                padding: const EdgeInsets.symmetric(horizontal: 22),

                decoration: BoxDecoration(
                  color: const Color(0xFF222222),

                  borderRadius: BorderRadius.circular(24),

                  border: Border.all(
                    color: const Color(0xFFD4CACA),

                    width: 0.5,
                  ),
                ),

                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,

                  children: [
                    const Text(
                      'Logout',

                      style: TextStyle(
                        color: Color(0xFFFF4242),

                        fontSize: 15,

                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    const Icon(
                      LucideIcons.logOut,

                      color: Color(0xFFFF4242),

                      size: 22,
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

  // =========================
  // MENU ITEM
  // =========================
  Widget _buildMenuItem({required String title}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 18),

      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,

        children: [
          Text(
            title,

            style: const TextStyle(
              color: Colors.white,
              fontSize: 15,
              fontWeight: FontWeight.w600,
            ),
          ),

          const Icon(LucideIcons.chevronRight, color: Colors.white, size: 20),
        ],
      ),
    );
  }

  // =========================
  // DIVIDER
  // =========================
  Widget _buildDivider() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 22),

      height: 0.5,

      color: Colors.white.withOpacity(0.2),
    );
  }
}
