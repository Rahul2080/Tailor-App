import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../model/datalistmodel.dart';
import '../core/api/api.dart';

final allTimeFavNotifierProvider = FutureProvider<AllTimeFav?>((ref) async {
  try {
    final data = await ApiService.getHomeData();
    return data.allTimeFav;
  } catch (e) {
    throw Exception('Failed to load all time fav: $e');
  }
});