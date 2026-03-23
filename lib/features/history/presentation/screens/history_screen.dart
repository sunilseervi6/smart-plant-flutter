import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/error_display.dart';
import '../../../../core/widgets/loading_indicator.dart';
import '../../domain/providers/history_provider.dart';
import '../widgets/history_chart.dart';
import '../widgets/history_list_tile.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<HistoryProvider>().fetchHistory();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('History'),
        actions: [
          Consumer<HistoryProvider>(
            builder: (context, provider, _) => IconButton(
              icon: const Icon(Icons.volume_up),
              tooltip: 'Hear summary',
              onPressed: provider.entries.isNotEmpty ? provider.speakSummary : null,
            ),
          ),
        ],
      ),
      body: Consumer<HistoryProvider>(
        builder: (context, provider, _) {
          if (provider.isLoading && provider.entries.isEmpty) {
            return const LoadingIndicator(label: 'Loading history...');
          }
          if (provider.errorMessage != null && provider.entries.isEmpty) {
            return ErrorDisplay(
              message: provider.errorMessage!,
              onRetry: provider.fetchHistory,
            );
          }

          return RefreshIndicator(
            onRefresh: provider.fetchHistory,
            color: AppColors.primary,
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              children: [
                HistoryChart(entries: provider.entries),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Text(
                      '${provider.entries.length} Readings',
                      style: AppTextStyles.headingSmall,
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                ...provider.entries.map((e) => HistoryListTile(entry: e)),
              ],
            ),
          );
        },
      ),
    );
  }
}
