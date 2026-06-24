import 'package:ezzalarab/constants/app_colors.dart';
import 'package:ezzalarab/data/models/business/stats_data.dart';
import 'package:flutter/material.dart';

class DynamicStatsCard extends StatelessWidget {
  final List<StatsData> statsData;

  const DynamicStatsCard({super.key, required this.statsData});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12.0),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16.0),
      ),
      child: Row(
        children:
            statsData.asMap().entries.map((entry) {
              int index = entry.key;
              StatsData data = entry.value;

              return Expanded(
                child: Container(
                  padding: const EdgeInsets.all(8.0),
                  margin: EdgeInsets.only(
                    right: index < statsData.length - 1 ? 8.0 : 0,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade50,
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(6.0),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8.0),
                        ),
                        child: Icon(
                          data.icon,
                          color: data.iconColor,
                          size: 20.0,
                        ),
                      ),

                      Column(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6.0,
                              vertical: 3.0,
                            ),
                            decoration: BoxDecoration(
                              // color:
                              //     data.isPositive
                              //         ? Colors.green.withOpacity(0.1)
                              //         : Colors.red.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(10.0),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  data.percentage,
                                  style: TextStyle(
                                    color:
                                        data.isPositive
                                            ? Colors.green
                                            : Colors.red,
                                    fontSize: 14.0,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(width: 5.0),
                                Icon(
                                  data.isPositive
                                      ? Icons.trending_up
                                      : Icons.trending_down,
                                  color:
                                      data.isPositive
                                          ? Colors.green
                                          : Colors.red,
                                  size: 14.0,
                                ),
                              ],
                            ),
                          ),

                          Text(
                            data.title,
                            style: TextStyle(
                              color: Colors.grey.shade600,
                              fontSize: 12.0,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
      ),
    );
  }
}
