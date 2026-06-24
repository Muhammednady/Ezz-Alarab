import '../../constants/app_colors.dart';
import 'shimmer_loader.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

Widget buildItemsLoader() {
    return Padding(
      padding: const EdgeInsets.all(15.0),
      child: Container(
        padding: const EdgeInsets.all(15.0),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(20.0),
        ),
        //height: height,
        width: double.infinity,
        //height: height * 0.6,
        child: ListView.separated(
          separatorBuilder: (context, index) => const SizedBox(
            height: 20,
          ),
          //shrinkWrap: true,
          itemCount: 10,
          itemBuilder: (context, index) {
            return Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 10.0, vertical: 10.0),
              decoration: BoxDecoration(
                border: Border.all(color: const Color(0xFFEAECF0), width: 1.0),
                borderRadius: BorderRadius.circular(10),
                color: AppColors.lightGrey,
              ),
              child: Column(
                spacing: 10.0,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  buildShimmerLoader(context, width: 100),
                  Row(children: [
                    buildShimmerLoader(context,
                      height: 35.0, width: 80.0, radius: 30.0),
                    const SizedBox(width: 10.0,),  
                      buildShimmerLoader(context,
                      height: 35.0, width: 80.0, radius: 30.0),
                  ],),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(child: buildShimmerLoader(context)),
                      const SizedBox(
                        width: 20.0,
                      ),
                      Expanded(child: buildShimmerLoader(context)),
                    ],
                  ),
                  buildShimmerLoader(context,
                       width: 200.0),
                       buildShimmerLoader(context,
                       width: 200.0),
                ],
              ),
            );
          },
        ),
      ),
    );
  }


Widget buildCategoriesLoader(context,int crossAxisCount,int itemsCount) {
    return Container(
      padding: const EdgeInsets.all(15.0),
      // color: ColorsManager.lightGreyColor,
      color: AppColors.heavyGrey,
      child: Container(
        padding: const EdgeInsets.all(15.0),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(20.0),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            
            Expanded(
              child: GridView(
                gridDelegate:  SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: crossAxisCount,
                    mainAxisExtent: 150
                    ),
                children: [
                  ...List.generate(
                    itemsCount,
                    (index) => Container(
                      padding: const EdgeInsets.all(10),
                      margin: const EdgeInsets.all(8.0),
                      width: double.infinity,
                      decoration: BoxDecoration(
                        border: Border.all(
                            color: const Color(0xFFEAECF0), width: 1.0),
                        borderRadius: BorderRadius.circular(10),
                        color: AppColors.heavyGrey,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Shimmer.fromColors(
                            baseColor: Colors.grey[300]!,
                            highlightColor: Colors.grey[100]!,
                            child: Container(
                                width: 60.0,
                                height: 60.0,
                                decoration: BoxDecoration(
                                    color: Colors.grey,
                                    borderRadius: BorderRadius.circular(10.0))),
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          Shimmer.fromColors(
                            baseColor: Colors.grey[300]!,
                            highlightColor: Colors.grey[100]!,
                            child: Container(
                              width: 80.0,
                              height: 15.0,
                              decoration: BoxDecoration(
                                  color: Colors.grey,
                                  borderRadius: BorderRadius.circular(10.0)),
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

