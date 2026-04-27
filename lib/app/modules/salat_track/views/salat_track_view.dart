// import 'package:date_picker_timeline/date_picker_timeline.dart';
// import 'package:flutter/material.dart';

// import 'package:get/get.dart';
// import 'package:salah_tracker/app/data/all_colors.dart';

// import '../controllers/salat_track_controller.dart';

// class SalatTrackView extends GetView<SalatTrackController> {
//   const SalatTrackView({super.key});
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//         appBar: PreferredSize(
//           preferredSize: Size.fromHeight(kToolbarHeight),
//           child: Container(
//             decoration: BoxDecoration(
//               gradient: LinearGradient(
//                 colors: [
//                   AllColors.primaryColor,
//                   AllColors.secondaryColor
//                 ], // Define your gradient colors
//                 begin: Alignment.topLeft,
//                 end: Alignment.bottomRight,
//               ),
//             ),
//             child: AppBar(
//               leading: GestureDetector(
//                   onTap: () => Get.back(),
//                   child: Icon(Icons.arrow_back, color: AllColors.whiteColor)),
//               title: Text("Salat Tracker",
//                   style: TextStyle(
//                       fontFamily: 'Cairo', color: AllColors.whiteColor)),
//               backgroundColor: Colors.transparent, // Make AppBar transparent
//               elevation: 0, // Remove shadow
//             ),
//           ),
//         ),
//         body: Column(children: [
//           Container(
//             height: 80.0,
//             color: AllColors.primaryColor.withOpacity(0.2),
//             child: DatePicker(
//               DateTime.now(),
//               initialSelectedDate: DateTime.now(),
//               selectionColor: Colors.black,
//               selectedTextColor: Colors.white,
//               dateTextStyle: TextStyle(
//                   fontSize: 18.0,
//                   fontWeight: FontWeight.bold,
//                   fontFamily: 'Cairo'),
//               dayTextStyle: TextStyle(
//                   fontSize: 10.0,
//                   fontWeight: FontWeight.bold,
//                   fontFamily: 'Cairo'),
//               monthTextStyle: TextStyle(
//                   fontSize: 10.0,
//                   fontWeight: FontWeight.bold,
//                   fontFamily: 'Cairo'),
//               onDateChange: (date) {
//                 // setState(() {
//                 //   _selectedValue = date;
//                 // });
//               },
//             ),
//           ),
//           SizedBox(
//             height: 10,
//           ),
//           Padding(
//             padding: const EdgeInsets.all(8.0),
//             child: Row(
//               children: [
//                 SizedBox(
//                   width: 100,
//                   child: Text(
//                     'Time',
//                     style: TextStyle(
//                       color: const Color.fromARGB(255, 168, 168, 168),
//                     ),
//                   ),
//                 ),
//                 SizedBox(
//                   width: 20,
//                 ),
//                 Text(
//                   'Salat',
//                   style: TextStyle(color: Colors.grey),
//                 )
//               ],
//             ),
//           ),
//           SizedBox(
//             height: 10,
//           ),
//           GetBuilder<SalatTrackController>(builder: (_) {
//             return Expanded(
//               child: ListView.builder(
//                 itemCount: controller.salatData.length,
//                 itemBuilder: (context, index) {
//                   var salat = controller.salatData[index];
//                   return IntrinsicHeight(
//                     child: Row(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Container(
//                           width: 80,
//                           padding: EdgeInsets.all(8.0),
//                           decoration: BoxDecoration(
//                               border: Border(
//                                   right: BorderSide(
//                             color: const Color.fromARGB(255, 230, 227, 227),
//                             width: 1.5,
//                           ))),
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               const SizedBox(height: 10),
//                               Text(
//                                 salat['name'],
//                                 style: const TextStyle(
//                                   color: Color.fromARGB(255, 85, 84, 84),
//                                   fontWeight: FontWeight.bold,
//                                   fontSize: 15,
//                                 ),
//                               ),
//                               Text(
//                                 salat['time'],
//                                 style: const TextStyle(
//                                     color: Colors.grey, fontSize: 12),
//                               ),
//                             ],
//                           ),
//                         ),
//                         SizedBox(
//                           width: 30,
//                         ),
//                         Expanded(
//                           child: Padding(
//                             padding: const EdgeInsets.symmetric(
//                                 horizontal: 10, vertical: 12),
//                             child: Wrap(
//                               spacing: 10,
//                               runSpacing: 10,
//                               children: List.generate(salat['types'].length,
//                                   (typeIndex) {
//                                 var type = salat['types'][typeIndex];
//                                 bool isChecked = type['isChecked'] ?? false;

//                                 return GestureDetector(
//                                   onTap: () {
//                                     controller.toggleStatus(index, typeIndex);

//                                     type['isChecked'] = !isChecked;

//                                     controller.update();
//                                   },
//                                   child: Container(
//                                     width: 70,
//                                     padding: const EdgeInsets.symmetric(
//                                         vertical: 10),
//                                     decoration: BoxDecoration(
//                                       color: const Color(0xFFF6F4FF),
//                                       borderRadius: BorderRadius.circular(8),
//                                     ),
//                                     child: Column(
//                                       mainAxisSize: MainAxisSize.min,
//                                       children: [
//                                         Text(
//                                           type['label'] ?? "",
//                                           style: const TextStyle(
//                                               color: Colors.black,
//                                               fontSize: 12),
//                                         ),
//                                         const SizedBox(height: 5),
//                                         Icon(
//                                           isChecked
//                                               ? Icons.check_box
//                                               : Icons.check_box_outline_blank,
//                                           color: isChecked
//                                               ? Colors.green
//                                               : Colors.grey,
//                                           size: 20,
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//                                 );
//                               }),
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   );
//                 },
//               ),
//             );
//           }),
//           SizedBox(
//             height: 15,
//           ),
//           InkWell(
//             onTap: () {},
//             child: Container(
//               padding: EdgeInsets.symmetric(vertical: 10, horizontal: 70),
//               decoration: BoxDecoration(
//                 gradient: LinearGradient(
//                   colors: [
//                     AllColors.primaryColor,
//                     AllColors.secondaryColor
//                   ], // Define your gradient colors
//                   begin: Alignment.topLeft,
//                   end: Alignment.bottomRight,
//                 ),
//                 borderRadius: BorderRadius.circular(8),
//               ),
//               child: Row(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   Icon(
//                     Icons.event_note,
//                     color: Colors.white,
//                   ),
//                   SizedBox(
//                     width: 4,
//                   ),
//                   Text(
//                     "See Weekly Tracking",
//                     style: TextStyle(
//                         color: Colors.white, fontWeight: FontWeight.bold),
//                   )
//                 ],
//               ),
//             ),
//           )
//         ]));
//   }
// }

import 'package:date_picker_timeline/date_picker_timeline.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:salah_tracker/app/data/all_colors.dart';
import 'package:salah_tracker/app/routes/app_pages.dart';

import '../controllers/salat_track_controller.dart';

class SalatTrackView extends GetView<SalatTrackController> {
  const SalatTrackView({super.key});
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
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: AppBar(
              leading: GestureDetector(
                onTap: () => Get.back(),
                child: Icon(Icons.arrow_back, color: AllColors.whiteColor),
              ),
              title: Text(
                "Salat Tracker",
                style: TextStyle(
                  fontFamily: 'Cairo',
                  color: AllColors.whiteColor,
                ),
              ),
              backgroundColor: Colors.transparent,
              elevation: 0,
            ),
          ),
        ),
        body: Column(children: [
          Container(
            height: 80.0,
            color: AllColors.primaryColor.withOpacity(0.2),
            child: DatePicker(
              DateTime.now(),
              initialSelectedDate: DateTime.now(),
              selectionColor: Colors.black,
              selectedTextColor: Colors.white,
              dateTextStyle: TextStyle(
                  fontSize: 18.0,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Cairo'),
              dayTextStyle: TextStyle(
                  fontSize: 10.0,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Cairo'),
              monthTextStyle: TextStyle(
                  fontSize: 10.0,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Cairo'),
              onDateChange: (date) {},
            ),
          ),
          SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                SizedBox(
                  width: 100,
                  child: Text(
                    'Time',
                    style: TextStyle(
                      color: const Color.fromARGB(255, 168, 168, 168),
                    ),
                  ),
                ),
                SizedBox(width: 20),
                Text(
                  'Salat',
                  style: TextStyle(color: Colors.grey),
                )
              ],
            ),
          ),
          SizedBox(height: 10),
          GetBuilder<SalatTrackController>(builder: (_) {
            return Expanded(
              child: ListView.builder(
                itemCount: controller.salatData.length,
                itemBuilder: (context, index) {
                  var salat = controller.salatData[index];
                  return IntrinsicHeight(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 80,
                          padding: EdgeInsets.all(8.0),
                          decoration: BoxDecoration(
                            border: Border(
                              right: BorderSide(
                                color: const Color.fromARGB(255, 230, 227, 227),
                                width: 1.5,
                              ),
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(height: 10),
                              Text(
                                salat['name'],
                                style: const TextStyle(
                                  color: Color.fromARGB(255, 85, 84, 84),
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15,
                                ),
                              ),
                              Text(
                                salat['time'],
                                style: const TextStyle(
                                    color: Colors.grey, fontSize: 12),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(width: 30),
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 12),
                            child: Wrap(
                              spacing: 10,
                              runSpacing: 10,
                              children: List.generate(salat['types'].length,
                                  (typeIndex) {
                                var type = salat['types'][typeIndex];
                                bool isChecked = type['isChecked'] ?? false;

                                return GestureDetector(
                                  onTap: () {
                                    controller.toggleStatus(index, typeIndex);
                                    type['isChecked'] = !isChecked;
                                    controller.update();
                                  },
                                  child: Container(
                                    width: 70,
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 10),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFF6F4FF),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Text(
                                          type['label'] ?? "",
                                          style: const TextStyle(
                                              color: Colors.black,
                                              fontSize: 12),
                                        ),
                                        const SizedBox(height: 5),
                                        Icon(
                                          isChecked
                                              ? Icons.check_box
                                              : Icons.check_box_outline_blank,
                                          color: isChecked
                                              ? Colors.green
                                              : Colors.grey,
                                          size: 20,
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              }),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            );
          }),
          SizedBox(height: 15),
          InkWell(
            onTap: () => Get.toNamed(Routes.WEEKLY_SALAT_TRACK),
            child: Container(
              padding: EdgeInsets.symmetric(vertical: 10, horizontal: 70),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    AllColors.primaryColor,
                    AllColors.secondaryColor,
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.event_note,
                    color: Colors.white,
                  ),
                  SizedBox(width: 4),
                  Text(
                    "See Weekly Tracking",
                    style: TextStyle(
                        color: Colors.white, fontWeight: FontWeight.bold),
                  )
                ],
              ),
            ),
          ),
          SizedBox(height: 15),
        ]));
  }
}
