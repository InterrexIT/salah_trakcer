import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';
import 'package:salah_tracker/app/data/all_colors.dart';
import 'package:salah_tracker/app/quran_tracking/controllers/quran_tracking_controller.dart';
import 'package:get/get.dart';

class QuranTrackingView extends GetView<QuranTrackingController> {
  const QuranTrackingView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
          preferredSize: Size.fromHeight(kToolbarHeight),
          child: Container(
            decoration: BoxDecoration(
                gradient: LinearGradient(
              colors: [
                AllColors.primaryColor,
                AllColors.secondaryColor,
              ],
              begin: Alignment.bottomRight,
              end: Alignment.topLeft,
            )),
            child: AppBar(
              backgroundColor: Colors.transparent,
              elevation: 0,
              leading: GestureDetector(
                onTap: () => Get.back(),
                child: Icon(
                  Icons.arrow_back,
                  color: Colors.white,
                ),
              ),
              title: Text(
                "Quran Tracking",
                style: TextStyle(color: Colors.white),
              ),
            ),
          )),
      body: GetBuilder<QuranTrackingController>(
        builder: (controller) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 17, vertical: 20),
                color: Colors.white,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                        onPressed: () => controller.previousWeek(),
                        icon: Icon(
                          Icons.arrow_left,
                          color: Colors.blueAccent,
                          size: 35,
                        )),
                    Column(
                      children: [
                        Text(
                          controller.weekDateRange,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                        SizedBox(
                          height: 4,
                        ),
                        Text(
                          "${controller.pagesThisWeek}page this week",
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Colors.green,
                          ),
                        )
                      ],
                    ),
                    IconButton(
                        onPressed: () => controller.nextWeek(),
                        icon: Icon(
                          Icons.arrow_right,
                          color: Colors.blueAccent,
                          size: 35,
                        ))
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.only(
                  left: 17,
                  top: 10,
                ),
                child: Text(
                  'Day',
                  style: TextStyle(
                      color: Colors.grey,
                      fontSize: 12,
                      fontWeight: FontWeight.bold),
                ),
              ),
              SizedBox(
                height: 8,
              ),
              Expanded(
                  child: ListView.builder(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 17, vertical: 10),
                      itemCount: controller.weekDays.length,
                      itemBuilder: (context, index) {
                        final dayData = controller.weekDays[index];

                        return Container(
                          margin: EdgeInsets.only(bottom: 12),
                          padding: EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                                color: Colors.blueAccent.withOpacity(0.2)),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                dayData['dayname'],
                                style: TextStyle(
                                    fontSize: 12, fontWeight: FontWeight.bold),
                              ),
                              Container(
                                decoration: BoxDecoration(
                                  color: Color(0xFFF5F6FF),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Row(
                                  children: [
                                    IconButton(
                                      onPressed: () =>
                                          controller.decrementPage(index),
                                      icon: Icon(Icons.remove_circle_outline,
                                          size: 20),
                                    ),
                                    Text(
                                      '${dayData['page']}page',
                                      style: TextStyle(
                                        color: const Color.fromARGB(
                                            255, 197, 130, 241),
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    IconButton(
                                      onPressed: () =>
                                          controller.incrementPage(index),
                                      icon: Icon(
                                        Icons.add_circle_outline,
                                        size: 20,
                                      ),
                                      color: Colors.black,
                                    )
                                  ],
                                ),
                              )
                            ],
                          ),
                        );
                      }))
            ],
          );
        },
      ),
    );
  }
}
