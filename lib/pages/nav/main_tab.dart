import 'package:flutter/material.dart';
import 'package:qr_app/widgets/event_tile.dart';

class MainTab extends StatelessWidget {
  const MainTab({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final qrGreen = const Color(0xFF4ADE80);

    return Scaffold(
      body: RefreshIndicator(
        color: qrGreen,
        onRefresh: () async {},
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(20),
          child: SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // --- QR-themed header ---
                Row(
                  children: [
                    // QR icon accent
                    Container(
                      width: 32,
                      height: 32,
                      margin: const EdgeInsets.only(right: 10),
                      decoration: BoxDecoration(
                        color: isDark
                            ? const Color(0xFF1A2A1A)
                            : qrGreen.withAlpha(30),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: qrGreen.withAlpha(80),
                          width: 0.5,
                        ),
                      ),
                      child: Icon(
                        Icons.qr_code_scanner_rounded,
                        size: 18,
                        color: qrGreen,
                      ),
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Event Around You!',
                            style: Theme.of(context).textTheme.titleMedium
                                ?.copyWith(fontWeight: FontWeight.bold),
                          ),
                          Text(
                            'Tap a card to scan QR',
                            style: TextStyle(fontSize: 11, color: qrGreen),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                const Divider(height: 24),

                ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  separatorBuilder: (BuildContext context, int index) {
                    return const SizedBox(height: 8);
                  },
                  itemCount: 5,
                  itemBuilder: (BuildContext context, int index) {
                    return const EventTile();
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
