import 'package:buyro_app/view/screen/home/ComplaintDetailsPage.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:buyro_app/Model/complaint_model.dart';
import 'package:buyro_app/controller/home/complaint_controllerViwe.dart';
import 'package:buyro_app/core/constant/color.dart';

class ComplaintsPage extends StatelessWidget {
  const ComplaintsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ComplaintControllerViwe());

    return Scaffold(
      appBar: AppBar(
        title: const Text("شكاوى المستخدم"),
        backgroundColor: AppColor.primaryColor,
        foregroundColor: Colors.white,
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColor.primaryColor,
        onPressed: () {
          Get.toNamed("/addComplaint")!.then((_) {
            controller.refreshPage(); // تحديث القائمة بعد الرجوع
          });
        },
        child: const Icon(Icons.add, color: Colors.white),
      ),

      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.complaints.isEmpty) {
          return const Center(
            child: Text("لا توجد شكاوى حتى الآن"),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: controller.complaints.length,
          itemBuilder: (context, index) {
            final complaint = controller.complaints[index];
            return ComplaintCard(complaint);
          },
        );
      }),
    );
  }
}

class ComplaintCard extends StatelessWidget {
  final Complaint complaint;

  const ComplaintCard(this.complaint, {super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        // فتح صفحة التفاصيل مع تمرير الـ ID
        Get.to(() => ComplaintDetailsPage(complaintId: complaint.id));
      },
      child: Card(
        elevation: 4,
        margin: const EdgeInsets.only(bottom: 12),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // نوع الشكوى
              Text(
                complaint.type,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColor.primaryColor,
                ),
              ),
              const SizedBox(height: 8),

              // الوصف
              Text(
                complaint.description,
                style: const TextStyle(fontSize: 14),
              ),
              const SizedBox(height: 8),

              // الحالة والرقم المرجعي
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("الحالة: ${complaint.status}"),
                  Text(complaint.referenceNumber),
                ],
              ),

              // الموقع
              if (complaint.location != null) ...[
                const SizedBox(height: 8),
                Text(
                  "📍 ${complaint.location!.place} (${complaint.location!.latitude}, ${complaint.location!.longitude})",
                  style: const TextStyle(color: Colors.grey),
                ),
              ],

              // المرفقات
              if (complaint.attachments != null &&
                  complaint.attachments!.isNotEmpty) ...[
                const SizedBox(height: 8),
                const Text(
                  "📎 المرفقات:",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: complaint.attachments!
                      .map((a) => Padding(
                            padding: const EdgeInsets.symmetric(vertical: 4),
                            child: Text(a.fileName),
                          ))
                      .toList(),
                )
              ],
            ],
          ),
        ),
      ),
    );
  }
}
