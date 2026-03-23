import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'app.dart';
import 'core/services/tts_service.dart';
import 'features/control/data/repositories/control_repository.dart';
import 'features/control/domain/providers/control_provider.dart';
import 'features/dashboard/data/repositories/dashboard_repository.dart';
import 'features/dashboard/domain/providers/dashboard_provider.dart';
import 'features/history/data/repositories/history_repository.dart';
import 'features/history/domain/providers/history_provider.dart';
import 'features/plant_status/data/repositories/plant_status_repository.dart';
import 'features/plant_status/domain/providers/plant_status_provider.dart';
import 'features/prediction/data/repositories/prediction_repository.dart';
import 'features/prediction/domain/providers/prediction_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final ttsService = TtsService();
  await ttsService.initialize();

  final plantStatusRepository = PlantStatusRepository();
  final historyRepository = HistoryRepository();
  final predictionRepository = PredictionRepository();
  final controlRepository = ControlRepository();
  final dashboardRepository = DashboardRepository(
    plantStatusRepository: plantStatusRepository,
  );

  runApp(
    MultiProvider(
      providers: [
        Provider<TtsService>.value(value: ttsService),
        ChangeNotifierProvider(
          create: (_) => PlantStatusProvider(
            repository: plantStatusRepository,
            ttsService: ttsService,
          ),
        ),
        ChangeNotifierProvider(
          create: (_) => DashboardProvider(
            repository: dashboardRepository,
            ttsService: ttsService,
          ),
        ),
        ChangeNotifierProvider(
          create: (_) => PredictionProvider(
            repository: predictionRepository,
            ttsService: ttsService,
          ),
        ),
        ChangeNotifierProvider(
          create: (_) => ControlProvider(
            repository: controlRepository,
            ttsService: ttsService,
          ),
        ),
        ChangeNotifierProvider(
          create: (_) => HistoryProvider(
            repository: historyRepository,
            ttsService: ttsService,
          ),
        ),
      ],
      child: const SmartPlantApp(),
    ),
  );
}
