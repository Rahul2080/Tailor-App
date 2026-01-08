import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../model/datalistmodel.dart';
import '../core/api/api.dart';

final profileNotifierProvider = FutureProvider<Profile?>((ref) async {
  try {
    final data = await ApiService.getHomeData();
    print('Profile data: ${data.tailorNearYou.profile.name}');
    return data.tailorNearYou.profile;
  } catch (e) {
    print('Profile provider error: $e');
    throw Exception('Failed to load profile: $e');
  }
});