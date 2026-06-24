import 'package:ezzalarab/presentation/widgets/custom_appbar.dart';
import 'package:ezzalarab/presentation/widgets/shimmer_loader.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_pages_names.dart';
import '../../../constants/text_styles.dart';
import '../../../core/functions/translate.dart';
import '../../../data/models/home_page/home/categories_list_model.dart';
import '../../../logic/cubit/home_pages/home/home_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:shimmer/shimmer.dart';
import 'package:http/http.dart' as http;

class MoreCategoriesScreen extends StatelessWidget {
  const MoreCategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: FixedLeadingAppBar(),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 15.0),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      translateLang(context, "more"),
                      style: AppTextStyles.styles18w700.copyWith(
                        fontFamily: AppTextStyles.ibmArabic,
                      ),
                    ),
                    const Spacer(),
                  ],
                ),
                const SizedBox(height: 10.0),
              ],
            ),
          ),
          const SizedBox(height: 15.0),
          Expanded(
            child: Container(
              width: double.infinity,
              height: double.infinity,
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(24.0),
                  topRight: Radius.circular(24.0),
                ),
                border: Border.all(color: AppColors.borderColor, width: 1.0),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15.0),
                child: BlocBuilder<HomeCubit, HomeState>(
                  bloc: context.read<HomeCubit>()..getCategories(),
                  buildWhen:
                      (previous, current) =>
                          current is GetCategoriesSuccessState ||
                          current is GetCategoriesLoadingState ||
                          current is GetCategoriesFailureState,
                  builder: (context, state) {
                    if (state is GetCategoriesLoadingState) {
                      return Center(
                        child: CircularProgressIndicator(
                          color: AppColors.primaryColor,
                        ),
                      );
                    }
                    if (state is GetCategoriesSuccessState) {
                      return ListView.separated(
                        itemBuilder:
                            (context, index) => CategoryWidget(
                              categorry: state.categories[index],
                            ),
                        separatorBuilder: (context, index) => Divider(),
                        itemCount: state.categories.length,
                      );
                    }
                    if (state is GetCategoriesFailureState) {
                      return MyErrorWidget(message: state.message);
                    }
                    return SizedBox.shrink();
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class CategoryWidget extends StatelessWidget {
  final Categorry categorry;
  const CategoryWidget({super.key, required this.categorry});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10.0),
      padding: const EdgeInsets.all(15.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(categorry.name!, style: AppTextStyles.styles16w700),
          const SizedBox(height: 15.0),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: categorry.items!.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4, // 👈 number of items per row
              crossAxisSpacing: 10,
              mainAxisSpacing: 12,
              childAspectRatio: 0.66, // controls height
            ),
            itemBuilder: (context, index) {
              final item = categorry.items![index];

              return InkWell(
                onTap: () {
                  Navigator.of(context).pushNamed(
                    AppPagesNames.services_location,
                    arguments: [item.id],
                  );
                },
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _NetworkSvgWithShimmer(iconUrl: item.icon ?? ''),
                    const SizedBox(height: 8),
                    SizedBox(
                      height: 36.0,
                      child: Text(
                        item.name!,
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.styles14w700.copyWith(
                          color: AppColors.black,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _NetworkSvgWithShimmer extends StatefulWidget {
  final String iconUrl;
  const _NetworkSvgWithShimmer({required this.iconUrl});

  @override
  State<_NetworkSvgWithShimmer> createState() => _NetworkSvgWithShimmerState();
}

class _NetworkSvgWithShimmerState extends State<_NetworkSvgWithShimmer> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 45.0,
      width: 45.0,
      child: FutureBuilder<String?>(
        future: _loadSvgSafely(),
        builder: (context, snapshot) {
          // Loading state
          if (snapshot.connectionState == ConnectionState.waiting) {
            return _buildShimmer();
          }

          // Error state او الـ URL فاضي
          if (snapshot.hasError || snapshot.data == null) {
            return _buildErrorIcon();
          }

          // Success - عرض الـ SVG
          return FutureBuilder(
            // ignore: invalid_return_type_for_catch_error
            future: Future.value(snapshot.data).catchError((e) => null),
            builder: (context, snap) {
              if (!snap.hasData) return _buildErrorIcon();

              return SvgPicture.network(
                snap.data!,
                height: 40.0,
                width: 40.0,
                fit: BoxFit.fill,
                placeholderBuilder: (context) => _buildShimmer(),
                errorBuilder: (context, error, stack) => _buildErrorIcon(),
              );
            },
          );
        },
      ),
    );
  }

  // تحميل الـ SVG بشكل آمن مع معالجة الأخطاء
  Future<String?> _loadSvgSafely() async {
    try {
      // التحقق من الـ URL
      if (widget.iconUrl.isEmpty) {
        return null;
      }

      // محاولة تحميل الملف مع timeout
      final response = await http
          .get(Uri.parse(widget.iconUrl))
          .timeout(Duration(seconds: 5));

      if (response.statusCode == 200) {
        return widget.iconUrl;
      }

      return null;
    } catch (e) {
      // معالجة أي خطأ بدون crash
      debugPrint('Error loading SVG: $e');
      return null;
    }
  }

  Widget _buildShimmer() {
    return Shimmer.fromColors(
      baseColor: AppColors.lightGrey,
      highlightColor: AppColors.white,
      child: Container(
        height: 35,
        width: 35,
        decoration: BoxDecoration(
          color: AppColors.lightGrey,
          borderRadius: BorderRadius.circular(15),
        ),
      ),
    );
  }

  Widget _buildErrorIcon() {
    return Container(
      height: 35,
      width: 35,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.heavyGrey.withOpacity(0.2),
      ),
      child: Icon(
        Icons.image_not_supported_outlined,
        color: AppColors.primaryColor,
        size: 18,
      ),
    );
  }
}
