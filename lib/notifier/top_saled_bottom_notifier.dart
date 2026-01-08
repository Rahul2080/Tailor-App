import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../model/datalistmodel.dart';
import '../core/api/api.dart';

final topSaledBottomNotifierProvider = FutureProvider<TopSaled?>((ref) async {
  try {
    final data = await ApiService.getHomeData();
    return data.topSaled2;
  } catch (e) {
    throw Exception('Failed to load top saled bottom products: $e');
  }
});