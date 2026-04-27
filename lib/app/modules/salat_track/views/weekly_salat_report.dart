import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SalatReportPopup extends StatelessWidget {
  const SalatReportPopup(BuildContext context, {super.key});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.black.withOpacity(0.3), // Background-ti halka dark hobe
      child: Stack(
        children: [
          // Baire click korle jeno bondho hoy
          Positioned.fill(
            child: GestureDetector(onTap: () => Get.back()),
          ),

          Positioned(
            top: kToolbarHeight + 10,
            right: 15,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Padding(
                  padding: const EdgeInsets.only(right: 10),
                  child: CustomPaint(
                    size: const Size(20, 10),
                    painter: TrianglePainter(),
                  ),
                ),

                // Main White Box
                Container(
                  width: 280,
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    boxShadow: [
                      BoxShadow(color: Colors.black26, blurRadius: 10)
                    ],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _infoRow(
                        "30 Point",
                        "Prayed In Jam'ah From First Rakah",
                        Colors.green,
                      ),
                      _infoRow("20 Point", "Prayed In Jam'ah/ Masbook",
                          Colors.green.shade300),
                      _infoRow("10 Point", "Prayed Without Jam'ah/ Masbook",
                          Colors.orange),
                      _infoRow("-10 Point", "Missed The Salah", Colors.red),

                      const SizedBox(height: 15),

                      // Image-er moto Close Button design
                      GestureDetector(
                        onTap: () => Get.back(),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 20, vertical: 8),
                          decoration: BoxDecoration(
                            border:
                                Border.all(color: Colors.deepPurple.shade100),
                            borderRadius: BorderRadius.circular(5),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.close,
                                  size: 18, color: Colors.deepPurple.shade300),
                              const SizedBox(width: 5),
                              Text("Close",
                                  style: TextStyle(
                                      color: Colors.deepPurple.shade300,
                                      fontWeight: FontWeight.bold)),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoRow(String point, String text, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        children: [
          Container(
            width: 65,
            padding: const EdgeInsets.symmetric(vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xFFF2F2F2),
              borderRadius: BorderRadius.circular(4),
            ),
            child: Center(
              child: Text(point,
                  style: TextStyle(
                      color: color, fontWeight: FontWeight.bold, fontSize: 11)),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
              child: Text(text,
                  style: const TextStyle(fontSize: 12, color: Colors.black87))),
        ],
      ),
    );
  }
}

class TrianglePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    var paint = Paint()..color = Colors.white;
    var path = Path();
    path.moveTo(size.width / 2, 0);
    path.lineTo(0, size.height);
    path.lineTo(size.width, size.height);
    path.close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
