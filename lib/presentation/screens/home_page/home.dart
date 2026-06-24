import 'dart:math';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:ezzalarab/core/classes/dependency_injection.dart';
import 'package:ezzalarab/core/classes/guest_mode_helper.dart';
import 'package:ezzalarab/core/classes/location_guard.dart';
import 'package:ezzalarab/core/functions/show_toast.dart';
import 'package:ezzalarab/logic/cubit/switch_business/switch_business_cubit.dart';
import 'package:toastification/toastification.dart';
import '../../../constants/app_colors.dart';
import '../../../constants/app_images_path.dart';
import '../../../constants/app_pages_names.dart';
import '../../../constants/text_styles.dart';
import '../../../core/classes/cache_helper.dart';
import '../../../core/functions/translate.dart';
import '../../../logic/cubit/edit_profile/edit_profile_cubit.dart';
import '../../../logic/cubit/home_pages/home/home_cubit.dart';
import '../../../logic/cubit/home_pages/home_page/homepage_cubit.dart';
import '../../../logic/cubit/services/services_cubit.dart';
import 'more_categories.dart';
import '../../widgets/auth/custom_elevated_btn.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';
import 'package:shimmer/shimmer.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with RouteAware {
  late TextEditingController _searchController;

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
    _searchController.dispose();
    locator<RouteObserver<ModalRoute>>().unsubscribe(this);
    super.dispose();
  }

  @override
  void didPopNext() {
    super.didPopNext();

    if (!mounted) return;
    context.read<HomeCubit>().getCategories();
  }

  @override
  void initState() {
    super.initState();

    _searchController = TextEditingController();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;

      context.read<HomeCubit>().getCategories();
      context.read<HomeCubit>().getBanners();
      context.read<ServicesCubit>().getServices(
        pageNo: 1,
        categoryId: 0,
        perPage: 10,
      );
      getLocationDetils();
    });
  }

  void getLocationDetils() async {
    bool allowed = await LocationGuard.ensureLocation(context);
    if (!allowed) return;
    context.read<EditProfileCubit>().getCurrentLocationDetails();
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    final cubit = BlocProvider.of<HomeCubit>(context);
    return Scaffold(
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          SliverAppBar(
            pinned: true, // ✅ تخليها ثابتة
            floating: false, // ❌ لازم تكون false
            snap: false, // ❌ لازم تكون false
            stretch: false, // ❌ اختياري لكن يفضل false
            toolbarHeight: height * 0.2,
            leading: SizedBox.shrink(),
            backgroundColor: AppColors.primaryColor,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                height: height * 0.2,
                width: double.infinity,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(AppImages.pattern),
                    fit: BoxFit.cover,
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 15.0,
                    vertical: 20.0,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SizedBox(height: height * 0.02),
                      Expanded(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            GestureDetector(
                              onTap: () {
                                if (GuestModeHelper.isGuest()) {
                                  GuestModeHelper.showLoginRequiredDialog(context);
                                  return;
                                }
                                Navigator.of(
                                  context,
                                ).pushNamed(AppPagesNames.EDIT_PROFILE);
                              },
                              child: CircleAvatar(
                                radius: width * 0.075,
                                backgroundColor: AppColors.white,
                                child: CircleAvatar(
                                  radius: width * 0.07,
                                  backgroundImage:
                                      (CacheHelper.getAvatar()?.isEmpty ?? true)
                                          ? AssetImage(AppImages.profileImage)
                                          : NetworkImage(
                                            CacheHelper.getAvatar()!,
                                          ),
                                ),
                              ),
                            ),
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10.0,
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    const SizedBox(height: 10.0),
                                    Text(
                                      "${translateLang(context, "hi")}, ${CacheHelper.getName() ?? translateLang(context, "guest")}",
                                      style: AppTextStyles.styles14w500
                                          .copyWith(color: Color(0xFFCBD5E1)),
                                    ),
                                    InkWell(
                                      onTap: () {},
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          SvgPicture.asset(
                                            AppImages.location,
                                            height: 20.0,
                                            width: 20.0,
                                          ),
                                          const SizedBox(width: 5.0),
                                          // هنا بدل Expanded استخدم Flexible
                                          Flexible(
                                            child: BlocBuilder<
                                              EditProfileCubit,
                                              EditProfileState
                                            >(
                                              builder: (context, state) {
                                                if (state
                                                    is GetCurrentLocationDetailsLoadingState) {
                                                  return LinearProgressIndicator();
                                                }
                                                if (state
                                                    is GetCurrentLocationDetailsSuccessState) {
                                                  return Text(
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                    maxLines: 1,
                                                    state.position,
                                                        //         .split(',')
                                                        //         .length >=
                                                        //     2
                                                        // ? state.position
                                                        //     .split(',')[1]
                                                        //     .trim()
                                                        // : state.position,
                                                    style: AppTextStyles
                                                        .styles16w500
                                                        .copyWith(
                                                          color:
                                                              AppColors.white,
                                                        ),
                                                  );
                                                }

                                                return Text(
                                                  translateLang(
                                                    context,
                                                    "no_location_found",
                                                  ),
                                                  style: AppTextStyles
                                                      .styles14w500
                                                      .copyWith(
                                                        color: AppColors.white,
                                                      ),
                                                );
                                              },
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),

                            IconButton(
                              icon: Image.asset(AppImages.switch_user),
                              onPressed: () {
                                if (GuestModeHelper.isGuest()) {
                                  GuestModeHelper.showLoginRequiredDialog(context);
                                  return;
                                }
                                _showSwitchBusiness(
                                  context,
                                  1,
                                  context.read<HomepageCubit>(),
                                );
                              },
                            ),
                            // IconButton(
                            //   icon: SvgPicture.asset(
                            //     AppImages.notification,
                            // height: 36.0,
                            // width: 36.0,
                            //   ),
                            //   onPressed: () {
                            // Handle notification button press
                            // Navigator.of(
                            //   context,
                            // ).pushNamed(AppPagesNames.NOTIFICATIONS);
                            //   },
                            // ),
                          ],
                        ),
                      ),
                      SizedBox(height: height * 0.03),
                      InkWell(
                        onTap: () {
                          Navigator.of(context).pushNamed(
                            AppPagesNames.services_location,
                            arguments: [0],
                          );
                        },
                        child: Container(
                          height: 48.0,
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(horizontal: 10.0),
                          // margin: const EdgeInsets.symmetric(horizontal: 8.0),
                          decoration: BoxDecoration(
                            color: AppColors.receiverColor,
                            borderRadius: BorderRadius.circular(25.0),
                          ),
                          child: Row(
                            children: [
                              Text(
                                translateLang(context, "search"),
                                style: AppTextStyles.styles14w500.copyWith(
                                  color: AppColors.hintColor,
                                ),
                              ),
                              const Spacer(),
                              Container(
                                height: 40.0,
                                width: 40.0,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: AppColors.primaryColor,
                                  //borderRadius: BorderRadius.circular(12.0),
                                ),
                                child: SvgPicture.asset(
                                  AppImages.searchSVG,
                                  height: 30.0,
                                  width: 30.0,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      
                    ],
                  ),
                ),
              ),
            ),
          ),
          //SliverPadding(padding: const EdgeInsets.all(10.0)),
          SliverToBoxAdapter(
            child: BlocBuilder<HomeCubit, HomeState>(
              buildWhen:
                  (previous, current) =>
                      current is GetBannersLoadingState ||
                      current is GetBannersSuccessState ||
                      current is GetBannersFailureState,
              builder: (context, state) {
                final cubit = context.read<HomeCubit>();

                if (state is GetBannersLoadingState && cubit.banners.isEmpty) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (state is GetBannersFailureState) {
                  return SizedBox.shrink();
                  // return Center(
                  //   child: Text(
                  //     state.message,
                  //     style: AppTextStyles.styles18w500.copyWith(
                  //       color: AppColors.lightGrey,
                  //     ),
                  //   ),
                  // );
                }

                final banners = cubit.banners;
                return banners.isEmpty
                    ? SizedBox.shrink()
                    : Padding(
                      padding: const EdgeInsets.only(top: 10.0),
                      child: CarouselSlider.builder(
                        itemCount: banners.length,
                        itemBuilder: (context, index, realIndex) {
                          final banner = banners[index];
                          return Container(
                            margin: const EdgeInsets.symmetric(horizontal: 8),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12.0),
                              image: DecorationImage(
                                image: NetworkImage(banner.url!),
                                fit: BoxFit.cover,
                              ),
                            ),
                          );
                        },
                        options: CarouselOptions(
                          height: 200,
                          autoPlay: true,
                          enlargeCenterPage: true,
                          viewportFraction: 0.8,
                          onPageChanged: (index, reason) {
                            // 🔁 If user reaches the end, load next page
                            if (index == banners.length - 1 &&
                                cubit.currentPage <= cubit.lastPage &&
                                !cubit.isLoadingMore) {
                              cubit.getBanners(isLoadMore: true);
                            }
                          },
                        ),
                      ),
                    );
              },
            ),
          ),

          SliverPadding(padding: const EdgeInsets.all(5.0)),
          SliverToBoxAdapter(
            child: ServicesHeaderWidget(
              header: translateLang(context, "categories"),
              title: translateLang(context, "see_all"),
              onPressed: () {
                Navigator.of(context).pushNamed(
                  AppPagesNames.SERVICES,
                  arguments: {"category_id": 0},
                );
              },
            ),
          ),
          SliverToBoxAdapter(
            child: BlocBuilder<HomeCubit, HomeState>(
              buildWhen:
                  (previous, current) =>
                      current is GetCategoriesLoadingState ||
                      current is GetCategoriesSuccessState ||
                      current is GetCategoriesFailureState,
              builder: (context, state) {
                if (state is GetCategoriesLoadingState) {
                  return Center(child: CircularProgressIndicator());
                }
                if (state is GetCategoriesFailureState) {
                  return Center(
                    child: Text(
                      state.message,
                      style: AppTextStyles.styles18w500.copyWith(
                        color: AppColors.lightGrey,
                      ),
                    ),
                  );
                }
                if (state is GetCategoriesSuccessState) {
                  return state.categories.isEmpty
                      ? Center(
                        child: Text(
                          translateLang(context, "no_categories"),
                          style: AppTextStyles.styles18w500.copyWith(
                            color: AppColors.lightGrey,
                          ),
                        ),
                      )
                      : GridView(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        padding: EdgeInsets.symmetric(vertical: 16.0),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 4,
                          crossAxisSpacing: sqrt1_2,
                          mainAxisSpacing: 9.0,
                        ),
                        // itemCount: cubit.localServices.length - 2,
                        children: [
                          ...List.generate(
                            state.categories.length > 7
                                ? 7
                                : state.categories.length,
                            (index) => ItemInCategoryWidget(
                              onTap: () {
                                Navigator.pushNamed(
                                  context,
                                  AppPagesNames.SERVICES,
                                  arguments: {
                                    "category_id":
                                        state.categories[index].items!.first.id,
                                  },
                                );
                              },
                              image: state.categories[index].items!.first.icon!,
                              name: state.categories[index].items!.first.name!,
                            ),
                          ),
                          ItemInCategoryWidget(
                            onTap: () {
                              if (true) {
                                Navigator.of(context).push(
                                  CupertinoPageRoute(
                                    builder:
                                        (context) => BlocProvider.value(
                                          value: cubit,
                                          child: MoreCategoriesScreen(),
                                        ),
                                  ),
                                );
                                return;
                              }
                            },
                            image: AppImages.more,
                            isSVGString: false,
                            name: translateLang(context, 'more'),
                          ),
                        ],
                      );
                }
                return Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 20.0),
                    child: Text(
                      translateLang(context, "no_categories"),
                      style: AppTextStyles.styles18w500.copyWith(
                        color: AppColors.lightGrey,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          SliverPadding(padding: const EdgeInsets.all(5.0)),
          SliverToBoxAdapter(
            child: ServicesHeaderWidget(
              header: translateLang(context, "popular_near_you"),
              title: translateLang(context, "see_all"),
              onPressed: () {
                Navigator.of(context).pushNamed(
                  AppPagesNames.SERVICES,
                  arguments: {"category_id": 0},
                );
              },
            ),
          ),
          // SliverPadding(padding:const EdgeInsets.all(10.0)),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 10.0),
            sliver: SliverToBoxAdapter(
              child: SizedBox(
                height: 200,
                child: BlocBuilder<ServicesCubit, ServicesState>(
                  builder: (context, state) {
                    // final servicescubit = BlocProvider.of<ServicesCubit>(
                    //   context,
                    // );
                    if (state is GetServicesLoadingState) {
                      return Center(child: CircularProgressIndicator());
                    }
                    if (state is GetServicesFAilureState) {
                      return Center(
                        child: Text(
                          state.message,
                          style: AppTextStyles.styles18w500.copyWith(
                            color: AppColors.lightGrey,
                          ),
                        ),
                      );
                    }
                    return ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount:
                          (state as GetServicessuccesState).services.length,
                      itemBuilder: (context, index) {
                        _getTimingDiff(state, index);
                        return InkWell(
                          onTap: () {
                            Navigator.of(context).pushNamed(
                              AppPagesNames.SERVICES_DETAILS,
                              arguments: [state.services[index].id],
                            );
                          },
                          child: Stack(
                            children: [
                              Container(
                                width: 272,
                                height: 160,
                                margin: const EdgeInsets.symmetric(
                                  horizontal: 5.0,
                                ),
                                padding: const EdgeInsets.all(15.0),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(23.0),
                                  image: DecorationImage(
                                    image:
                                        state.services[index].logo != null
                                            ? AssetImage(
                                              "assets/test/popular.png",
                                            )
                                            : NetworkImage(
                                              state.services[index].logo!,
                                            ),
                                    filterQuality: FilterQuality.high,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                child: Column(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceAround,
                                  children: [
                                    Row(
                                      children: [
                                        const Spacer(),
                                        // SvgPicture.asset(
                                        //   "assets/svg/saved_fill.svg",
                                        //   height: 20.0,
                                        //   width: 20.0,
                                        // ),
                                        const SizedBox(height: 20.0),
                                      ],
                                    ),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            state.services[index].businessName!,
                                            style: AppTextStyles.styles16w700
                                                .copyWith(color: Colors.white),
                                          ),
                                          Text(
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis,
                                            state
                                                .services[index]
                                                .location!
                                                .address!,
                                            style: AppTextStyles.styles16w700
                                                .copyWith(color: Colors.white),
                                          ),
                                          Row(
                                            children: [
                                              SvgPicture.asset(
                                                AppImages.clock,
                                                height: 20,
                                                width: 20,
                                                fit: BoxFit.cover,
                                              ),
                                              const SizedBox(width: 5.0),
                                              Text(
                                                _getTimingDiff(state, index),
                                                style: AppTextStyles
                                                    .styles14w500
                                                    .copyWith(
                                                      color: Color(0xFFCBD5E1),
                                                    ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(height: 5.0),
                                  ],
                                ),
                              ),
                              Positioned(
                                bottom: 15.0,
                                child: SizedBox(
                                  width: 272,
                                  child: Row(
                                    children: [
                                      const SizedBox(width: 20.0),
                                      Container(
                                        padding: const EdgeInsets.all(13.0),
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          boxShadow: <BoxShadow>[
                                            BoxShadow(
                                              color: Colors.black.withOpacity(
                                                0.1,
                                              ),
                                              blurRadius: 4.0,
                                              spreadRadius: 3.0,
                                              offset: const Offset(0, 2),
                                            ),
                                          ],
                                          borderRadius: BorderRadius.circular(
                                            12.0,
                                          ),
                                        ),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceAround,
                                          children: [
                                            SvgPicture.asset(
                                              AppImages.heart,
                                              height: 20.0,
                                              width: 20.0,
                                            ),
                                            const SizedBox(width: 5.0),
                                            Text(
                                              (state
                                                          .services[index]
                                                          .favoriteCount ??
                                                      0)
                                                  .toString(),
                                              style: AppTextStyles.styles10w600,
                                            ),
                                            const SizedBox(width: 10.0),
                                            SvgPicture.asset(
                                              AppImages.comment,
                                              height: 20.0,
                                              width: 20.0,
                                            ),
                                            const SizedBox(width: 5.0),
                                            Text(
                                              (state
                                                          .services[index]
                                                          .reviewCount ??
                                                      0)
                                                  .toString(),
                                              style: AppTextStyles.styles10w600,
                                            ),
                                          ],
                                        ),
                                      ),
                                      const Spacer(),
                                      Container(
                                        padding: const EdgeInsets.all(13.0),
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          boxShadow: <BoxShadow>[
                                            BoxShadow(
                                              color: Colors.black.withOpacity(
                                                0.1,
                                              ),
                                              blurRadius: 4.0,
                                              spreadRadius: 3.0,
                                              offset: const Offset(0, 2),
                                            ),
                                          ],
                                          borderRadius: BorderRadius.circular(
                                            12.0,
                                          ),
                                        ),
                                        child: SvgPicture.asset(
                                          AppImages.roll,
                                          height: 20.0,
                                          width: 20.0,
                                        ),
                                      ),
                                      const SizedBox(width: 10.0),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ),
          ),
          SliverPadding(
            padding: EdgeInsets.symmetric(vertical: 10.0, horizontal: 15.0),
            sliver: SliverToBoxAdapter(
              child: Container(
                height: 150,
                width: double.infinity,
                padding: const EdgeInsets.all(16.0),
                decoration: BoxDecoration(
                  color: AppColors.tertiary,
                  borderRadius: BorderRadius.circular(16.0),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Text(
                      translateLang(context, "want_add_bussiness"),
                      style: AppTextStyles.styles16w700.copyWith(
                        color: AppColors.heavyGrey,
                      ),
                    ),
                    CustomElevatedButton(
                      fun: () {
                        if (GuestModeHelper.isGuest()) {
                          GuestModeHelper.showLoginRequiredDialog(context);
                          return;
                        }
                        Navigator.pushNamed(
                          context,
                          AppPagesNames.ADD_BUSINESS
                          //AppPagesNames.personalBusiness,
                        );
                      },
                      background: AppColors.primaryColor,
                      text: translateLang(context, "list_bussiness"),
                      textSize: 14,
                      radius: 30.0,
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

  String _getTimingDiff(GetServicessuccesState state, int index) {
    String openAt = state.services[index].openingHours!.openAt!;
    String closeAt = state.services[index].openingHours!.closeAt!;

    // Parse into DateTime (using today’s date just as a reference)
    DateTime openTime = DateFormat("HH:mm").parse(openAt);
    DateTime closeTime = DateFormat("HH:mm").parse(closeAt);
    Duration diff = closeTime.difference(openTime);
    String durationString = "${diff.inHours}h ${diff.inMinutes.remainder(60)}m";
    return durationString;
  }

  void _showSwitchBusiness(context, int vendorId, HomepageCubit homepageCubit) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.white,
      constraints: const BoxConstraints(maxHeight: 350),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      builder: (context) {
        int BusinessId = vendorId;
        return StatefulBuilder(
          builder: (context, setState) {
            return MultiBlocProvider(
              providers: [
                BlocProvider(
                  create:
                      (context) =>
                          locator<SwitchBusinessCubit>()..getVendorBusinesses(),
                ),
                BlocProvider.value(value: homepageCubit),
              ],

              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10.0,
                  vertical: 16.0,
                ),
                child: Column(
                  spacing: 10.0,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          height: 4.0,
                          width: 36.0,
                          margin: const EdgeInsets.symmetric(vertical: 20.0),
                          decoration: BoxDecoration(
                            color: AppColors.lightGrey,
                            borderRadius: BorderRadius.circular(2.0),
                          ),
                        ),
                      ],
                    ),

                    BlocConsumer<SwitchBusinessCubit, SwitchBusinessState>(
                      listener: (context, state) {
                        if (state is SwitchBusinessSuccessState) {
                          showToast(
                            context,
                            title: "",
                            desc: state.message,
                            type: ToastificationType.success,
                          );

                          Navigator.of(context).pop();
                          context.read<HomepageCubit>().changeRole();
                        }
                      },
                      buildWhen:
                          (previous, current) =>
                              current is GetVendorBusinessesLoadingState ||
                              current is GetVendorBusinessesSuccessState ||
                              current is GetVendorBusinessesFailureState,
                      builder: (context, state) {
                        if (state is GetVendorBusinessesLoadingState) {
                          return Expanded(
                            child: Center(
                              child: CircularProgressIndicator(
                                color: AppColors.primaryColor,
                              ),
                            ),
                          );
                        }
                        if (state is GetVendorBusinessesFailureState) {
                          return Column(
                            children: [
                              SvgPicture.asset(
                                AppImages.empty_business,
                                height: 200,
                                width: 200,
                              ),
                              Text(
                                translateLang(context, "no_bussiness_yet"),
                                style: AppTextStyles.styles18w500.copyWith(
                                  color: Colors.grey.shade400,
                                ),
                              ),
                            ],
                          );
                        }
                        if (state is GetVendorBusinessesSuccessState) {
                          if (state.businessess.isEmpty) {
                            return Column(
                              children: [
                                SvgPicture.asset(
                                  AppImages.empty_business,
                                  height: 200,
                                  width: 200,
                                ),
                                Text(
                                  translateLang(context, "no_bussiness_yet"),
                                  style: AppTextStyles.styles18w500.copyWith(
                                    color: Colors.grey.shade400,
                                  ),
                                ),
                              ],
                            );
                          }
                          return Expanded(
                            child: Container(
                              decoration: BoxDecoration(
                                color: Color(0xFFF2F7FD),
                                borderRadius: BorderRadius.circular(16.0),
                              ),
                              child: Column(
                                spacing: 7.0,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  const SizedBox(height: 10.0),
                                  Text(
                                    textAlign: TextAlign.start,
                                    translateLang(context, "click_1_bus_sw"),
                                    style: TextStyle(color: AppColors.redColor),
                                  ),
                                  Expanded(
                                    child: ListView.separated(
                                      itemCount: state.businessess.length,
                                      itemBuilder: (context, index) {
                                        final business =
                                            state.businessess[index];
                                        return InkWell(
                                          onTap: () {
                                            context
                                                .read<SwitchBusinessCubit>()
                                                .switchBusiness(business.id!);
                                            setState(() {
                                              BusinessId = business.id!;
                                            });
                                          },
                                          child: Container(
                                            width: double.infinity,
                                            height: 70,
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 13.0,
                                            ),
                                            decoration: BoxDecoration(
                                              color: Color(0xFFF2F7FD),
                                              borderRadius:
                                                  BorderRadius.circular(5.0),
                                            ),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.center,
                                              children: [
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.symmetric(
                                                        horizontal: 8.0,
                                                      ),
                                                  child: Container(
                                                    padding:
                                                        const EdgeInsets.all(
                                                          10.0,
                                                        ),
                                                    decoration: BoxDecoration(
                                                      shape: BoxShape.circle,
                                                      border: Border.all(
                                                        width: 1.0,
                                                        color:
                                                            AppColors.lightGrey,
                                                      ),
                                                    ),
                                                    child: SvgPicture.asset(
                                                      "assets/test/ISO.svg",
                                                    ),
                                                  ),
                                                ),
                                                Expanded(
                                                  child: Text(
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                    maxLines: 1,
                                                    business.businessName!,
                                                    style: AppTextStyles
                                                        .styles15w600
                                                        .copyWith(
                                                          color:
                                                              AppColors.black,
                                                        ),
                                                  ),
                                                ),
                                                business.id == BusinessId
                                                    ? Container(
                                                      height: 20.0,
                                                      width: 20.0,
                                                      decoration: BoxDecoration(
                                                        shape: BoxShape.circle,
                                                        border: Border.all(
                                                          color:
                                                              AppColors
                                                                  .primaryColor,
                                                          width: 2.0,
                                                        ),
                                                      ),
                                                      padding:
                                                          const EdgeInsets.all(
                                                            3.0,
                                                          ),
                                                      child: CircleAvatar(
                                                        radius: 3.0,
                                                        backgroundColor:
                                                            AppColors
                                                                .primaryColor,
                                                      ),
                                                    )
                                                    : SizedBox.shrink(),
                                              ],
                                            ),
                                          ),
                                        );
                                      },
                                      separatorBuilder:
                                          (context, index) => Divider(
                                            indent: 10.0,
                                            endIndent: 10.0,
                                            thickness: 1,
                                            color: AppColors.lightGrey,
                                          ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        }
                        return SizedBox.fromSize();
                      },
                    ),
                    // const SizedBox(height: 10.0),
                    // CustomElevatedButton(
                    //   fun: () {

                    //   },
                    //   radius: 30.0,
                    //   background: AppColors.primaryColor,
                    //   text: translateLang(context, "continue_new_business"),
                    // ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}

class FilterActionWidget extends StatelessWidget {
  final String text;
  final void Function()? onPressed;

  const FilterActionWidget({
    super.key,
    required this.text,
    required this.onPressed,
  });
  @override
  Widget build(BuildContext context) {
    final isEnglish = CacheHelper.getLang() == "en";
    return InkWell(
      onTap: onPressed,
      child: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Row(
          children: [
            Text(text, style: AppTextStyles.styles16w700),
            const Spacer(),
            Icon(
              isEnglish
                  ? CupertinoIcons.right_chevron
                  : CupertinoIcons.right_chevron,
              size: 22.0,
            ),
            // SvgPicture.asset(
            //   isEnglish ?
            //   AppImages.rightArrow : AppImages.back,
            //   height: 22.0,
            //   width: 22.0,
            //   fit: BoxFit.cover,
            // ),
          ],
        ),
      ),
    );
  }
}

class ServicesHeaderWidget extends StatelessWidget {
  final String header;
  final String title;
  final double hPadding;
  final VoidCallback onPressed;
  const ServicesHeaderWidget({
    super.key,
    this.hPadding = 20.0,
    required this.header,
    required this.title,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final isEnglish = CacheHelper.getLang() == "en";
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: hPadding),
      child: Row(
        children: [
          Text(
            header,
            style: AppTextStyles.styles16w700.copyWith(color: AppColors.black),
          ),
          const Spacer(),
          TextButton.icon(
            iconAlignment: IconAlignment.end,
            onPressed: onPressed,
            icon: Icon(
              isEnglish
                  ? CupertinoIcons.arrow_right
                  : CupertinoIcons.arrow_left,
              color: AppColors.tipColor,
            ),
            label: Text(
              title,
              style: AppTextStyles.styles14w500.copyWith(
                color: AppColors.tipColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ItemInCategoryWidget extends StatelessWidget {
  final VoidCallback onTap;
  final String image;
  final String name;
  final bool isSVGString;
  const ItemInCategoryWidget({
    super.key,
    required this.onTap,
    required this.image,
    required this.name,
    this.isSVGString = true,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: SizedBox(
        height: 190.0,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Container(
            //   height: 48.0,
            //   width: 48.0,
            //   padding: const EdgeInsets.all(10.0),
            //   decoration: BoxDecoration(
            //     color: AppColors.primaryColor.withValues(alpha: 0.1),
            //     shape: BoxShape.circle,
            //   ),
            //   child:
            isSVGString
                ? _NetworkSvgWithShimmer(iconUrl: image)
                : SvgPicture.asset(
                  image,
                  // height: 24.0,
                  // width: 24.0,
                  fit: BoxFit.cover,
                ),
            //),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5.0),
              child: Text(
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                name,
                style: AppTextStyles.styles14w500.copyWith(
                  color: Color(0xFF1E293B),
                ),
              ),
            ),
          ],
        ),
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
  bool _isLoading = true;
  bool _hasError = false;

  @override
  Widget build(BuildContext context) {
    if (_hasError) {
      return Container(
        height: 48,
        width: 48,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: AppColors.heavyGrey,
        ),
        child: Icon(
          Icons.image_not_supported_outlined,
          color: AppColors.primaryColor,
          size: 24,
        ),
      );
    }

    return SizedBox(
      height: 40,
      width: 40,
      child: Stack(
        alignment: Alignment.center,
        children: [
          if (_isLoading)
            Shimmer.fromColors(
              baseColor: AppColors.lightGrey,
              highlightColor: AppColors.white,
              child: Container(
                height: 40,
                width: 40,
                decoration: BoxDecoration(
                  color: AppColors.lightGrey,
                  borderRadius: BorderRadius.circular(24),
                ),
              ),
            ),
          SvgPicture.network(
            widget.iconUrl,
            height: 40,
            width: 40,
            fit: BoxFit.cover,
            placeholderBuilder:
                (_) => Shimmer.fromColors(
                  baseColor: AppColors.lightGrey,
                  highlightColor: AppColors.white,
                  child: Container(
                    height: 48,
                    width: 48,
                    decoration: BoxDecoration(
                      color: AppColors.lightGrey,
                      borderRadius: BorderRadius.circular(24),
                    ),
                  ),
                ),
            errorBuilder: (context, error, stack) {
              _hasError = true;
              _isLoading = false;

              return SizedBox(
                height: 48,
                width: 48,
                child: Icon(Icons.error, size: 24, color: Colors.red),
              );
            },
          ),
        ],
      ),
    );
  }
}
