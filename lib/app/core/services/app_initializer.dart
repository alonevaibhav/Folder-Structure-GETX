import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../../route/app_bindings.dart'; // Add this import
import 'api_service.dart';
import 'notification_service.dart';
import '../theme/theme_service.dart';

class AppInitializer {
  static Future<void> initialize() async {
    // Initialize GetStorage
    await GetStorage.init();

    // Initialize API Service
    await ApiService.init();

    // Initialize notification service
    await Get.putAsync(() => NotificationService().init());

    // Initialize controllers
    Get.put(ThemeController(), permanent: true);

    // Initialize route bindings - ADD THIS
    AppBindings().dependencies();
  }
}