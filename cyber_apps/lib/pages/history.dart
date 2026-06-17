import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../widget/history_card.dart';

class HistoryPage extends StatefulWidget {
  const HistoryPage({super.key});

  @override
  State<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {
  String selectedFilter = 'All';

  // HISTORY DATA
  final List<Map<String, dynamic>> historyData = [];

  @override
  Widget build(BuildContext context) {
    List<Map<String, dynamic>> filteredData;

    // FILTER LOGIC

    if (selectedFilter == 'Safe') {
      filteredData = historyData
          .where((item) => item['isSafe'] == true)
          .toList();
    } else if (selectedFilter == 'Threat') {
      filteredData = historyData
          .where((item) => item['isSafe'] == false)
          .toList();
    } else {
      filteredData = historyData;
    }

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
                    'History',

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

              const SizedBox(height: 34),

              // FILTER TAB
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,

                children: [
                  _buildTab('All'),

                  _buildTab('Safe'),

                  _buildTab('Threat'),
                ],
              ),

              const SizedBox(height: 24),

              // CONTENT
              Expanded(
                child: filteredData.isEmpty
                    // EMPTY STATE
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,

                          children: [
                            Icon(
                              LucideIcons.history,

                              size: 60,

                              color: Colors.white.withOpacity(0.18),
                            ),

                            const SizedBox(height: 18),

                            const Text(
                              'No scan history yet',

                              style: TextStyle(
                                color: Colors.white,

                                fontSize: 18,

                                fontWeight: FontWeight.w600,
                              ),
                            ),

                            const SizedBox(height: 6),

                            Text(
                              'Demo version only shows scanning',

                              textAlign: TextAlign.center,

                              style: TextStyle(
                                color: Colors.white.withOpacity(0.45),

                                fontSize: 13,

                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      )
                    // HISTORY LIST
                    : ListView.separated(
                        itemCount: filteredData.length,

                        separatorBuilder: (context, index) =>
                            const SizedBox(height: 12),

                        itemBuilder: (context, index) {
                          final item = filteredData[index];

                          return HistoryCard(
                            title: item['title'],

                            status: item['status'],

                            time: item['time'],

                            isSafe: item['isSafe'],
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // FILTER TAB
  Widget _buildTab(String title) {
    final isSelected = selectedFilter == title;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedFilter = title;
        });
      },

      child: Column(
        children: [
          Text(
            title,

            style: const TextStyle(
              color: Colors.white,
              fontSize: 15,
              fontWeight: FontWeight.w600,
            ),
          ),

          const SizedBox(height: 10),

          AnimatedContainer(
            duration: const Duration(milliseconds: 200),

            width: 68,
            height: 1,

            color: isSelected ? Colors.white : Colors.transparent,
          ),
        ],
      ),
    );
  }
}
