import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/error_display.dart';
import '../../../../core/widgets/loading_indicator.dart';
import '../../domain/providers/dashboard_provider.dart';
import '../widgets/plant_greeting_banner.dart';
import '../widgets/quick_status_row.dart';
import '../widgets/summary_card.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<DashboardProvider>().fetchSummary();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Smart Plant'),
            Text(
              'That Talks',
              style: AppTextStyles.bodySmall.copyWith(color: AppColors.primaryContainer),
            ),
          ],
        ),
        actions: [
          Consumer<DashboardProvider>(
            builder: (context, provider, _) => IconButton(
              icon: const Icon(Icons.volume_up),
              tooltip: 'Hear plant speak',
              onPressed: provider.summary != null ? provider.speakGreeting : null,
            ),
          ),
          Consumer<DashboardProvider>(
            builder: (context, provider, _) => IconButton(
              icon: const Icon(Icons.refresh),
              tooltip: 'Refresh',
              onPressed: provider.fetchSummary,
            ),
          ),
        ],
      ),
      body: Consumer<DashboardProvider>(
        builder: (context, provider, _) {
          if (provider.isLoading && provider.summary == null) {
            return const LoadingIndicator(label: 'Waking up your plant...');
          }
          if (provider.errorMessage != null && provider.summary == null) {
            return ErrorDisplay(
              message: provider.errorMessage!,
              onRetry: provider.fetchSummary,
            );
          }
          final summary = provider.summary;
          if (summary == null) return const SizedBox.shrink();

          return RefreshIndicator(
            onRefresh: provider.fetchSummary,
            color: AppColors.primary,
            child: ListView(
              padding: const EdgeInsets.only(top: 12, bottom: 24),
              children: [
                PlantGreetingBanner(
                  summary: summary,
                  onSpeak: provider.speakGreeting,
                ),
                const SizedBox(height: 12),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Text('Quick Status', style: AppTextStyles.headingSmall),
                ),
                const SizedBox(height: 8),
                QuickStatusRow(summary: summary),
                const SizedBox(height: 16),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Text('Details', style: AppTextStyles.headingSmall),
                ),
                SummaryCard(summary: summary),
              ],
            ),
          );
        },
      ),
    );
  }
}
