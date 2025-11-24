import 'package:get/get.dart';

class HomeControllerImp extends GetxController {
  @override
  void onInit() {
    super.onInit();
    // أي تهيئة مستقبلية ممكن هنا
  }

  // دالة الانتقال لصفحة إضافة الشكوى
  goToAddComplaint() {
    Get.toNamed("/addComplaint");
  }
}
