import 'package:ezzalarab/core/classes/dependency_injection.dart';
import 'package:ezzalarab/core/classes/guest_mode_helper.dart';
import 'package:ezzalarab/data/models/home_page/home/categories_list_model.dart';
import 'package:ezzalarab/logic/cubit/home_pages/home/home_cubit.dart';
import 'package:ezzalarab/presentation/widgets/auth/custom_elevated_btn.dart';
import 'package:ezzalarab/presentation/widgets/custom_appbar.dart';
import '../../../constants/app_colors.dart';
import '../../../constants/app_images_path.dart';
import '../../../constants/app_pages_names.dart';
import '../../../constants/text_styles.dart';
import '../../../core/functions/translate.dart';
import '../../../logic/cubit/home_pages/favorite/favorite_cubit.dart';
import '../services/services.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:svg_flutter/svg_flutter.dart';

class FavoriteScreen extends StatefulWidget {
  const FavoriteScreen({super.key});

  @override
  State<FavoriteScreen> createState() => _FavoriteScreenState();
}

class _FavoriteScreenState extends State<FavoriteScreen> with RouteAware {
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    locator<RouteObserver<ModalRoute>>().subscribe(
      this,
      ModalRoute.of(context)!,
    );
  }

  @override
  void dispose() {
    locator<RouteObserver<ModalRoute>>().unsubscribe(this);
    super.dispose();
  }

  int? _categoryIdSelected;
  bool _firstBuild = true;

  @override
  void didPopNext() {
    if (!_firstBuild) {
      context.read<HomeCubit>().getCategories();
      if (_categoryIdSelected != null) {
        context.read<FavoriteCubit>().getFavorites(
          categoryId: _categoryIdSelected,
        );
      }
    }
  }

  @override
  void initState() {
    super.initState();
    _firstBuild = false;
    _categoryIdSelected = 0;
    context.read<HomeCubit>().getCategories();
    if (!GuestModeHelper.isGuest()) {
      context.read<FavoriteCubit>().getFavorites();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: FixedLeadingAppBar(
        title: translateLang(context, "favorite"),
        leading: SizedBox.shrink(),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 15.0),
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 20.0,
              vertical: 10.0,
            ),
            child: Container(
              height: 60.0,
              width: double.infinity,
              child: BlocBuilder<HomeCubit, HomeState>(
                builder: (context, state) {
                  if (state is GetCategoriesLoadingState) {
                    return Center(
                      child: CircularProgressIndicator(
                        color: AppColors.primaryColor,
                      ),
                    );
                  }
                  //another solution to get categories via FavoritesCubit and return
                  //them in favoritestate with category identifier to colorify selected category item
                  if (state is GetCategoriesSuccessState) {
                    final List<Items> categories = [];

                    // إضافة كاتيجوري "All" في البداية
                    categories.add(
                      Items(
                        id: 0, // أو 0 حسب تفضيلك
                        name: translateLang(context, "all_categories"),
                      ),
                    );

                    // إضافة باقي الكاتيجوريز
                    state.categories.forEach((element) {
                      categories.addAll(element.items!);
                    });

                    return ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: categories.length,
                      itemBuilder: (context, index) {
                        return InkWell(
                          onTap: () {
                            final categoryId = categories[index].id;

                            // تحديث الكاتيجوري المختار
                            context.read<FavoriteCubit>().changeCategory(
                              categoryId ?? 0,
                            );

                            // جلب الفيفوريتس (إذا كان null هيجيب الكل)
                            context.read<FavoriteCubit>().getFavorites(
                              categoryId: categoryId,
                            );
                            _categoryIdSelected = categories[index].id!;

                            _categoryIdSelected = categoryId;
                            setState(() {});
                          },
                          child: Container(
                            alignment: Alignment.center,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20.0,
                            ),
                            decoration: BoxDecoration(
                              color:
                                  (categories[index].id == 0 &&
                                              _categoryIdSelected == null) ||
                                          (categories[index].id ==
                                              _categoryIdSelected)
                                      ? AppColors.primaryColor
                                      : AppColors.white,
                              borderRadius: BorderRadius.circular(16.0),
                            ),
                            child: Text(
                              categories[index].name!,
                              style: AppTextStyles.styles16w500.copyWith(
                                color:
                                    categories[index].id == _categoryIdSelected
                                        ? AppColors.white
                                        : AppColors.primaryColor,
                              ),
                            ),
                          ),
                        );
                      },
                      separatorBuilder:
                          (context, index) => const SizedBox(width: 10.0),
                    );
                  }
                  return SizedBox.shrink();
                },
              ),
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
                child: Column(
                  //spacing: 15.0,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 10.0),
                    Expanded(
                      child: GuestModeHelper.isGuest()
                          ? Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.favorite_border_rounded,
                                    size: 64.0,
                                    color: AppColors.lightGrey,
                                  ),
                                  const SizedBox(height: 16.0),
                                  Text(
                                    textAlign: TextAlign.center,
                                    translateLang(context, "sign_in_to_save_favorites"),
                                    style: AppTextStyles.styles16w700,
                                  ),
                                  const SizedBox(height: 16.0),
                                  CustomElevatedButton(
                                    width: 200.0,
                                    height: 40.0,
                                    fun: () {
                                      Navigator.of(context).pushNamed(
                                        AppPagesNames.LOGIN,
                                      );
                                    },
                                    background: AppColors.primaryColor,
                                    text: translateLang(context, "sign_in"),
                                    radius: 50.0,
                                  ),
                                ],
                              ),
                            )
                          : BlocBuilder<FavoriteCubit, FavoriteState>(
                        // buildWhen:
                        //     (previous, current) =>
                        //         current is GetFavoritesLoadingState ||
                        //         current is GetFavoritesSuccessState ||
                        //         current is GetFavoritesFailureState,
                        builder: (context, state) {
                          if (state is GetFavoritesLoadingState) {
                            return Center(
                              child: CircularProgressIndicator(
                                color: AppColors.primaryColor,
                              ),
                            );
                          }
                          if (state is GetFavoritesFailureState) {
                            if (state.message.toLowerCase() == 'unauthenticated.') {
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  SizedBox(
                                    height:
                                        MediaQuery.sizeOf(context).height * 0.3,
                                  ),
                                  Text(
                                    textAlign: TextAlign.center,
                                    translateLang(
                                      context,
                                      "log_in_first_get_favs",
                                    ),
                                    style: AppTextStyles.styles16w700,
                                  ),
                                  const SizedBox(height: 10),
                                  CustomElevatedButton(
                                    width: 200.0,
                                    height: 34.0,
                                    fun: () {
                                      Navigator.of(
                                        context,
                                      ).pushReplacementNamed(
                                        AppPagesNames.LOGIN,
                                      );
                                    },
                                    background: AppColors.primaryColor,
                                    text: translateLang(context, "sign_in"),
                                  ),
                                ],
                              );
                            }
                            return Center(
                              child: Text(
                                state.message,
                                style: AppTextStyles.styles18w500.copyWith(
                                  color: AppColors.lightGrey,
                                ),
                              ),
                            );
                          }
                          return (state as GetFavoritesSuccessState)
                                  .services
                                  .isEmpty
                              ? Center(
                                child: Text(
                                  translateLang(context, "no_favorites_yet"),
                                  style: AppTextStyles.styles16w400,
                                ),
                              )
                              : ListView.builder(
                                itemCount: (state).services.length,
                                itemBuilder: (context, index) {
                                  final service = (state).services[index];
                                  return ServicesWidget(
                                    onPressed: () {
                                      Navigator.of(context).pushNamed(
                                        AppPagesNames.SERVICES_DETAILS,
                                        arguments: [state.services[index].id],
                                      );
                                    },
                                    image: service.logo ?? '',
                                    serviceName: service.businessName ?? '',
                                    address: service.location!.address ?? '',
                                    timing:
                                        '${service.openingHours!.openAt!} - ${service.openingHours!.closeAt!}',
                                    rating: service.averageRating!.toString(),
                                    isPartner: service.isPartner ?? true,
                                  );
                                },
                              );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class FavorietWidget extends StatelessWidget {
  final String image;
  final String field;
  final VoidCallback onPressed;
  const FavorietWidget({
    super.key,
    required this.image,
    required this.field,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 30.0),
        child: Row(
          children: [
            SvgPicture.asset(image, height: 25.0, width: 25.0),
            // SvgPicture.asset(image, height: 90.0, width: 90.0),
            const SizedBox(width: 10.0),
            Text(field, style: AppTextStyles.styles16w700),
            const Spacer(),
            SvgPicture.asset(AppImages.rightArrow),
          ],
        ),
      ),
    );
  }
}
