// import 'package:flutter/material.dart';
// import 'package:get/get_state_manager/src/simple/get_state.dart';
// import 'package:salah_tracker/app/data/all_colors.dart';
// import 'package:salah_tracker/app/data/all_styles.dart';
// import 'package:salah_tracker/app/modules/dua_collection/controllers/dua_collection_controller.dart';

// class MorningDuaView extends StatefulWidget {
//   const MorningDuaView({super.key});

//   @override
//   State<MorningDuaView> createState() => _MorningDuaViewState();
// }

// class _MorningDuaViewState extends State<MorningDuaView> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: PreferredSize(
//         preferredSize: Size.fromHeight(kToolbarHeight),
//         child: Container(
//           decoration: BoxDecoration(
//             gradient: LinearGradient(
//               colors: [
//                 AllColors.primaryColor,
//                 AllColors.secondaryColor
//               ], // Define your gradient colors
//               begin: Alignment.topLeft,
//               end: Alignment.bottomRight,
//             ),
//           ),
//           child: AppBar(
//             leading: Icon(Icons.arrow_back, color: AllColors.whiteColor),
//             title: Text("Morning Dua",
//                 style: TextStyle(
//                     fontFamily: 'Cairo', color: AllColors.whiteColor)),
//             backgroundColor: Colors.transparent, // Make AppBar transparent
//             elevation: 0, // Remove shadow
//           ),
//         ),
//       ),
//       body: GetBuilder<DuaCollectionController>(
//         builder: (controller) {
//           return ListView.builder(
//             padding: EdgeInsets.symmetric(horizontal: 15, vertical: 15),
//             itemCount: controller.duaList.length,
//             itemBuilder: (context, index) {
//               String serialNumber = (index + 1).toString().padLeft(2, '0');

//               return Card(
//                 elevation: 2,
//                 margin: EdgeInsets.only(bottom: 12),
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(5),
//                   side: BorderSide(color: Colors.grey.shade200, width: 1),
//                 ),
//                 child: ListTile(
//                     contentPadding:
//                         const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
//                     leading: Container(
//                       width: 42,
//                       height: 42,
//                       decoration: BoxDecoration(
//                         color: AllColors.primaryColor.withOpacity(0.2),
//                         borderRadius: BorderRadius.circular(25),
//                       ),
//                       alignment: Alignment.center,
//                       child: Text(
//                         serialNumber,
//                         style: const TextStyle(
//                           color: Color.fromARGB(255, 143, 103, 207),
//                           fontWeight: FontWeight.bold,
//                           fontSize: 14,
//                         ),
//                       ),
//                     ),
//                     title: Text(
//                       controller.duaList[index],
//                       style: const TextStyle(
//                         color: Colors.black87,
//                         fontSize: 15,
//                         fontWeight: FontWeight.w500,
//                       ),
//                     )),
//               );
//             },
//           );
//         },
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';
import 'package:salah_tracker/app/data/all_colors.dart';
import 'package:salah_tracker/app/data/all_styles.dart';
import 'package:salah_tracker/app/modules/dua_collection/controllers/dua_collection_controller.dart';
import 'package:salah_tracker/app/routes/app_pages.dart';

class MorningDuaView extends StatefulWidget {
  const MorningDuaView({super.key});

  @override
  State<MorningDuaView> createState() => _MorningDuaViewState();
}

class _MorningDuaViewState extends State<MorningDuaView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(kToolbarHeight),
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [AllColors.primaryColor, AllColors.secondaryColor],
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
              "Morning Dua",
              style:
                  TextStyle(fontFamily: 'Cairo', color: AllColors.whiteColor),
            ),
            backgroundColor: Colors.transparent,
            elevation: 0,
          ),
        ),
      ),
      body: GetBuilder<DuaCollectionController>(
        builder: (controller) {
          return ListView.builder(
            padding: EdgeInsets.symmetric(horizontal: 15, vertical: 15),
            itemCount: controller.duaList.length,
            itemBuilder: (context, index) {
              String serialNumber = (index + 1).toString().padLeft(2, '0');

              return Card(
                elevation: 2,
                margin: EdgeInsets.only(bottom: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(5),
                  side: BorderSide(color: Colors.grey.shade200, width: 1),
                ),
                child: ListTile(
                  onTap: () => Get.toNamed(Routes.DUA), // ✅
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
                  leading: Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: AllColors.primaryColor.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(25),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      serialNumber,
                      style: const TextStyle(
                        color: Color.fromARGB(255, 143, 103, 207),
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                  ),
                  title: Text(
                    controller.duaList[index],
                    style: const TextStyle(
                      color: Colors.black87,
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
