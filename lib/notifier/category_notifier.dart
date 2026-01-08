import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../model/datalistmodel.dart';
import '../core/api/api.dart';

final categoryNotifierProvider = FutureProvider<DesignsByArya?>((ref) async {
  try {
    final data = await ApiService.getHomeData();
    return data.designsByArya;
  } catch (e) {
    throw Exception('Failed to load categories: $e');
  }
});