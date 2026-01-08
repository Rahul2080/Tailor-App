import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../model/datalistmodel.dart';
import '../core/api/api.dart';

final friendlyFloralNotifierProvider = FutureProvider<FriendlyFloral?>((ref) async {
  try {
    final data = await ApiService.getHomeData();
    return data.friendlyFloral;
  } catch (e) {
    throw Exception('Failed to load friendly floral: $e');
  }
});