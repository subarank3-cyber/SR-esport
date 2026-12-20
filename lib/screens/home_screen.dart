import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../theme/sr_theme.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('SR ESPORTS'),
        actions: [
          IconButton(
            icon: const Icon(Icons.emoji_events, color: SrTheme.accentGold),
            onPressed: () {},
            tooltip: 'Tournaments',
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: SrTheme.cardBg,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: SrTheme.primaryRed.withValues(alpha: 0.4),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Welcome to SR Esports',
                    style: TextStyle(
                      color: SrTheme.textPrimary,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Join custom lobbies, check match timings, and track results.',
                    style: TextStyle(color: SrTheme.textSecondary),
                  ),
                  const SizedBox(height: 12),
                  ElevatedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.sports_esports),
                    label: const Text('Quick Join'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Upcoming Matches',
              style: TextStyle(
                color: SrTheme.textPrimary,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: StreamBuilder<QuerySnapshot>>(
                stream: FirebaseFirestore.instance
                    .collection('tournaments')
                    .snapshots(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (snapshot.hasError) {
                    return const Center(
                      child: Text(
                        'Could not load matches right now.',
                        style: TextStyle(color: SrTheme.textSecondary),
                      ),
                    );
                  }

                  final docs = snapshot.data?.docs ?? [];
                  if (docs.isEmpty) {
                    return const Center(
                      child: Text(
                        'No tournaments added yet.',
                        style: TextStyle(color: SrTheme.textSecondary),
                      ),
                    );
                  }

                  return ListView.separated(
                    itemCount: docs.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 10),
                    itemBuilder: (context, index) {
                      final data = docs[index].data();
                      final title = (data['title'] ?? 'Custom Match').toString();
                      final prize = (data['prize'] ?? 'TBD').toString();
                      final mode = (data['mode'] ?? 'Squad').toString();

                      return Card(
                        child: ListTile(
                          leading: const Icon(
                            Icons.videogame_asset,
                            color: SrTheme.accentGold,
                          ),
                          title: Text(
                            title,
                            style: const TextStyle(
                              color: SrTheme.textPrimary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          subtitle: Text(
                            'Mode: $mode • Prize: $prize',
                            style: const TextStyle(color: SrTheme.textSecondary),
                          ),
                          trailing: const Icon(Icons.chevron_right),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
