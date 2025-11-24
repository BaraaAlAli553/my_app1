import 'package:buyro_app/Model/complaint_model.dart';
import 'package:buyro_app/data/datasource/remote/complaints/complaints_remote.dart';
import 'package:get/get.dart';
import 'package:buyro_app/core/services/services.dart';

class ComplaintControllerViwe extends GetxController {
  var complaints = <Complaint>[].obs;
  var isLoading = false.obs;

  ComplaintRemote service = ComplaintRemote();
  MyServices myServices = Get.find();

  @override
  void onInit() {
    super.onInit();
    fetchComplaints();
  }

  /// جلب شكاوى المستخدم حسب التوكن
  Future<void> fetchComplaints() async {
    try {
      isLoading.value = true;

      final token = myServices.sharedPreferences.getString("user_token");
      if (token == null || token.isEmpty) {
        Get.snackbar("خطأ", "لم يتم العثور على التوكن");
        return;
      }

      final data = await service.getUserComplaints(token);

      // تحويل الـ JSON List إلى List<Complaint>
      complaints.assignAll(
        data.map((json) => Complaint.fromJson(json)).toList()
      );
    } catch (e) {
      print("ERROR: $e");
      Get.snackbar("خطأ", "فشل في جلب الشكاوى");
    } finally {
      isLoading.value = false;
    }
  }

  /// تحديث الصفحة عند الرجوع
  Future<void> refreshPage() async {
    await fetchComplaints();
  }
}
