import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../model/datalistmodel.dart';
import '../core/api/api.dart';

final mostPopularNotifierProvider = FutureProvider<MostPopular?>((ref) async {
  try {
    final data = await ApiService.getHomeData();
    return data.mostPopular;
  } catch (e) {
    throw Exception('Failed to load most popular products: $e');
  }
});