import 'package:get/get.dart';
import '../models/log_model.dart';
import '../services/api_service.dart';

class LogController extends GetxController {
  var logs = <ActivityLog>[].obs;
  var page = 1.obs;
  var isLoading = false.obs;
  final ApiService _apiService = ApiService();

  Future<void> fetchLogs() async {
    if (isLoading.value) return;
    isLoading.value = true;
    var newLogs = await _apiService.fetchLogs(page.value);
    logs.addAll(newLogs);
    page.value++;
    isLoading.value = false;
  }
}
