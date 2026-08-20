import 'package:flutter/material.dart';

import '../models/lecture.dart';
import '../theme/app_theme.dart';
import '../widgets/top_bar.dart';

class NotesScreen extends StatelessWidget {
  const NotesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final lecture = MockData.lectures.first;

    return _Frame(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const TopBar(
            title: 'Notes & AI Summaries',
            subtitle:
                'Quick study material generated from your processed lectures.',
          ),

          const SizedBox(height: 24),

          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ─────────────────────────────────────────────
              // AI SUMMARY
              // ─────────────────────────────────────────────
              Expanded(
                flex: 3,
                child: AppCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Neural Networks',
                        style: TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.w900,
                        ),
                      ),

                      const SizedBox(height: 5),

                      const Text(
                        'Artificial Intelligence • August 16, 2026',
                        style: TextStyle(
                          color: AppColors.muted,
                          fontSize: 10.5,
                        ),
                      ),

                      const SizedBox(height: 20),

                      const Text(
                        'AI Summary',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w800,
                        ),
                      ),

                      const SizedBox(height: 9),

                      Text(
                        lecture.summary,
                        style: const TextStyle(
                          color: AppColors.muted,
                          fontSize: 12,
                          height: 1.6,
                        ),
                      ),

                      const SizedBox(height: 22),

                      const Text(
                        'Key Topics',
                        style: TextStyle(
                          fontWeight: FontWeight.w800,
                        ),
                      ),

                      const SizedBox(height: 10),

                      ...lecture.topics.map(
                        (topic) => Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Icon(
                                Icons.check_circle_rounded,
                                color: AppColors.green,
                                size: 16,
                              ),

                              const SizedBox(width: 8),

                              Expanded(
                                child: Text(
                                  topic,
                                  style: const TextStyle(
                                    fontSize: 11.5,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(width: 18),

              // ─────────────────────────────────────────────
              // STUDY ACTIONS
              // ─────────────────────────────────────────────
              Expanded(
                child: AppCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Study Actions',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                        ),
                      ),

                      const SizedBox(height: 15),

                      _action(
                        Icons.picture_as_pdf_rounded,
                        'Open PDF',
                        'View the final organized lecture',
                      ),

                      _action(
                        Icons.quiz_rounded,
                        'Generate Quiz',
                        'Create questions from this lecture',
                      ),

                      _action(
                        Icons.flash_on_rounded,
                        'Quick Review',
                        'Review key concepts',
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _action(
    IconData icon,
    String title,
    String subtitle,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.surface2,
          borderRadius: BorderRadius.circular(13),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              color: AppColors.purple2,
              size: 19,
            ),

            const SizedBox(width: 10),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 11.5,
                    ),
                  ),

                  const SizedBox(height: 3),

                  Text(
                    subtitle,
                    style: const TextStyle(
                      color: AppColors.muted,
                      fontSize: 9.5,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Frame extends StatelessWidget {
  final Widget child;

  const _Frame({
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(
          34,
          28,
          34,
          40,
        ),
        child: child,
      ),
    );
  }
}