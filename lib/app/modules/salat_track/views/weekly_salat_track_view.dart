import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:salah_tracker/app/data/all_colors.dart';
import 'package:salah_tracker/app/modules/salat_track/controllers/salat_track_controller.dart';
import 'package:salah_tracker/app/modules/salat_track/views/weekly_salat_report.dart';

class WeeklySalatTrackView extends StatelessWidget {
  const WeeklySalatTrackView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FE),
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                AllColors.primaryColor,
                AllColors.secondaryColor,
              ],
              begin: Alignment.bottomRight,
              end: Alignment.topLeft,
            ),
          ),
          child: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            leading: IconButton(
              onPressed: () => Get.back(),
              icon: const Icon(Icons.arrow_back, color: Colors.white),
            ),
            title: const Text(
              'Weekly Salat Report',
              style:
                  TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
            actions: [
              IconButton(
                onPressed: () {
                  Get.dialog(
                    SalatReportPopup(context),
                    barrierDismissible: true,
                  );
                },
                icon: const Icon(Icons.info_outline, color: Colors.white),
              ),
              const SizedBox(width: 8)
            ],
          ),
        ),
      ),
      body: GetBuilder<SalatTrackController>(builder: (controller) {
        return Column(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 17, vertical: 15),
              color: const Color.fromARGB(255, 246, 238, 255),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    onPressed: () => controller.previousWeek(),
                    icon: const Icon(Icons.arrow_left,
                        color: Color(0xFF8E44AD), size: 40),
                  ),
                  Column(
                    children: [
                      Text(
                        controller.weekDateRange,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w900,
                          color: Color(0xFF2C3E50),
                        ),
                      ),
                      const Text(
                        "820 Point This Week",
                        style: TextStyle(
                          fontSize: 15,
                          color: Color.fromARGB(255, 102, 182, 70),
                          fontWeight: FontWeight.bold,
                        ),
                      )
                    ],
                  ),
                  IconButton(
                    onPressed: () => controller.nextWeek(),
                    icon: const Icon(Icons.arrow_right,
                        color: Color(0xFF8E44AD), size: 40),
                  )
                ],
              ),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: ListView.builder(
                itemCount: controller.weeklyStats.length,
                itemBuilder: (context, index) {
                  var data = controller.weeklyStats[index];
                  return _buildChartItem(data);
                },
              ),
            )
          ],
        );
      }),
    );
  }

  Widget _buildChartItem(Map<String, dynamic> data) {
    List<double> prayerPoints = List<double>.from(
        data['prayerPoints'].map((e) => double.parse(e.toString())));

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                data['day'].toString().toUpperCase(),
                style: const TextStyle(
                  color: Color(0xFF6C63FF),
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
              ),
              Text(
                "${data['point']} Point",
                style: TextStyle(
                  color: data['point'] == 90
                      ? Colors.orange
                      : const Color(0xFF2ECC71),

                  // color: Color(0xFF2ECC71),

                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Container(
            height: 180,
            decoration: BoxDecoration(
              color: const Color(0xFFE8EAF6).withOpacity(0.5),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFC5CAE9)),
            ),
            child: Row(
              children: [
                Container(
                  width: 40,
                  decoration: const BoxDecoration(
                    color: Color(0xFFD1D5F8),
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(11),
                      bottomLeft: Radius.circular(11),
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: ['30', '20', '10', '-10']
                        .map((e) => Text(e,
                            style: const TextStyle(
                                color: Color(0xFF6C63FF),
                                fontSize: 12,
                                fontWeight: FontWeight.bold)))
                        .toList(),
                  ),
                ),
                // Graph Section
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(
                        top: 35, right: 20, bottom: 10, left: 10),
                    child: LineChart(
                      LineChartData(
                        gridData: const FlGridData(show: false),
                        titlesData: FlTitlesData(
                          show: true,
                          bottomTitles: const AxisTitles(
                              sideTitles: SideTitles(showTitles: false)),
                          leftTitles: const AxisTitles(
                              sideTitles: SideTitles(showTitles: false)),
                          rightTitles: const AxisTitles(
                              sideTitles: SideTitles(showTitles: false)),
                          topTitles: AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,
                              reservedSize: 0,
                              interval: 1,
                              getTitlesWidget: (value, meta) {
                                const style = TextStyle(
                                    color: Colors.grey,
                                    fontSize: 10,
                                    fontWeight: FontWeight.w500);
                                switch (value.toInt()) {
                                  case 0:
                                    return const Text('Fajar', style: style);
                                  case 1:
                                    return const Text('Duhr', style: style);
                                  case 2:
                                    return const Text('Asar', style: style);
                                  case 3:
                                    return const Text('Magrib', style: style);
                                  case 4:
                                    return const Text('Isha', style: style);
                                }
                                return const Text('');
                              },
                            ),
                          ),
                        ),
                        borderData: FlBorderData(show: false),
                        lineBarsData: [
                          _buildDotBackground(),
                          LineChartBarData(
                            spots: prayerPoints.asMap().entries.map((e) {
                              return FlSpot(e.key.toDouble(), e.value);
                            }).toList(),
                            isCurved: false,
                            color: const Color(0xFF4CAF50),
                            barWidth: 2,
                            dotData: FlDotData(
                              show: true,
                              getDotPainter: (spot, percent, barData, index) {
                                return FlDotCirclePainter(
                                  radius: 4,
                                  color: const Color(0xFF4CAF50),
                                  strokeWidth: 0,
                                );
                              },
                            ),
                          ),
                        ],
                        minX: 0,
                        maxX: 4,
                        minY: -15,
                        maxY: 35,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  LineChartBarData _buildDotBackground() {
    List<FlSpot> allDots = [];
    for (int x = 0; x < 5; x++) {
      for (double y = -10; y <= 30; y += 10) {
        allDots.add(FlSpot(x.toDouble(), y));
      }
    }
    return LineChartBarData(
      spots: allDots,
      show: true,
      dotData: FlDotData(
        show: true,
        getDotPainter: (spot, percent, barData, index) {
          return FlDotCirclePainter(
            radius: 1.5,
            color: Colors.grey.withOpacity(0.3),
            strokeWidth: 0,
          );
        },
      ),
      color: Colors.transparent,
    );
  }
}
