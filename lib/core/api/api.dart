import '../../../model/datalistmodel.dart';
import 'client.dart';

class ApiService {
  static Future<DataListModel> getHomeData() async {
    try {
      final response = await ApiClient.post('/fashion', {});
      return DataListModel.fromJson(response['data']);
    } catch (e) {
      rethrow;
    }
  }
  
}