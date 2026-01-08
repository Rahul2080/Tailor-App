import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../model/datalistmodel.dart';
import '../core/api/api.dart';

final lehengaNotifierProvider = FutureProvider<Lehenga?>((ref) async {
  try {
    final data = await ApiService.getHomeData();
    return data.lehenga;
  } catch (e) {
    throw Exception('Failed to load lehenga: $e');
  }
});