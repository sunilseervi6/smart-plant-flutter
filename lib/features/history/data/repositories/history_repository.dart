import 'dart:convert';
import 'package:flutter/services.dart';
import '../../../../core/constants/app_constants.dart';
import '../models/history_entry_model.dart';
import '../../domain/entities/history_entry.dart';

class HistoryRepository {
  Future<List<HistoryEntry>> fetchHistory() async {
    await Future.delayed(AppConstants.simulatedApiDelay);

    final jsonString = await rootBundle.loadString('assets/data/mock_sensor_data.json');
    final data = json.decode(jsonString) as Map<String, dynamic>;
    final list = (data['history'] as List<dynamic>)
        .map((e) => HistoryEntryModel.fromJson(e as Map<String, dynamic>))
        .toList();

    return list.map((m) => HistoryEntry(
          id: m.id,
          moisture: m.moisture,
          temperature: m.temperature,
          humidity: m.humidity,
          lightLevel: m.lightLevel,
          timestamp: m.timestamp,
          notes: m.notes,
        )).toList();
  }
}
