import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../model/datalistmodel.dart';
import '../core/api/api.dart';

final breezyCottonNotifierProvider = FutureProvider<BreezyCotton?>((ref) async {
  try {
    final data = await ApiService.getHomeData();
    return data.breezyCotton;
  } catch (e) {
    throw Exception('Failed to load breezy cotton: $e');
  }
});