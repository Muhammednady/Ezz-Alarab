import 'dart:async';
import 'dart:developer' as dev;
import 'dart:math';
import 'package:ezzalarab/core/classes/cache_helper.dart';
import 'package:ezzalarab/core/functions/show_toast.dart';
import 'package:ezzalarab/logic/cubit/edit_profile/edit_profile_cubit.dart';
import 'package:ezzalarab/presentation/widgets/auth/custom_elevated_btn.dart';
import 'package:ezzalarab/presentation/widgets/custom_appbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:svg_flutter/svg_flutter.dart';
import 'package:ezzalarab/constants/app_colors.dart';
import 'package:ezzalarab/constants/app_images_path.dart';
import 'package:ezzalarab/constants/app_pages_names.dart';
import 'package:ezzalarab/constants/text_styles.dart';
import 'package:ezzalarab/core/functions/translate.dart';
import 'package:ezzalarab/data/models/services.dart';
import 'package:ezzalarab/logic/cubit/services/services_cubit.dart';
import 'package:ezzalarab/presentation/screens/home_page/home.dart';
import 'package:ezzalarab/presentation/widgets/custom_search_bar.dart';
import 'package:toastification/toastification.dart';

enum PaginationMode { normal, classification, search }

class ServicesLocationScreen extends StatefulWidget {
  const ServicesLocationScreen({super.key});

  @override
  State<ServicesLocationScreen> createState() => ServicesLocationScreenState();
}

class ServicesLocationScreenState extends State<ServicesLocationScreen> {
  final Completer<GoogleMapController> _controller =
      Completer<GoogleMapController>();
  final TextEditingController _searchCntoller = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  CameraPosition? _kGooglePlex;
  void returnToCurrentPosition() async {
    final position = context.read<EditProfileCubit>().currentPosition;
    final controller = await _controller.future;

    controller.animateCamera(
      CameraUpdate.newCameraPosition(
        CameraPosition(
          target: LatLng(position.latitude, position.longitude),
          zoom: 14.4746,
        ),
      ),
    );
  }

  int? categoryId;
  int pageNo = 1;
  bool isLoadingMore = false;
  PaginationMode mode = PaginationMode.normal;
  String? currentClassification;
  String? currentSearchKeyword;
  Set<Marker> markers = <Marker>{};

  static const double _scrollThreshold = 200.0;

  @override
  void initState() {
    super.initState();
    // getCurrentPosition and draw marker on screen.
    _getCurrentPositionOnMap();

    // fetch static data
    context.read<ServicesCubit>().getCategories();
    context.read<ServicesCubit>().getStates();
    context.read<ServicesCubit>().getClassifications();

    // add scroll listener once
    _scrollController.addListener(_onScroll);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      // read route args (if any)
      final arguments = ModalRoute.of(context)?.settings.arguments;
      if (arguments is List && arguments.length == 1 && arguments[0] != null) {
        categoryId = arguments[0] as int?;
      }

      dev.log('initial categoryId: ${categoryId.toString()}');

      // initial load
      pageNo = 1;
      mode = PaginationMode.normal;
      context.read<ServicesCubit>().getServices(
        pageNo: pageNo,
        categoryId: categoryId ?? 0,
      );
    });
  }

  void _getCurrentPositionOnMap() {
    final position = context.read<EditProfileCubit>().currentPosition;
    setState(() {
      _kGooglePlex = CameraPosition(
        target: LatLng(position.latitude, position.longitude),
        zoom: 14.4746,
      );
      final marker = Marker(
        markerId: MarkerId('current_position'),
        position: LatLng(position.latitude, position.longitude),
      );
      markers.add(marker);
    });
  }

  void _onScroll() {
    final maxScroll = _scrollController.position.maxScrollExtent;
    final current = _scrollController.position.pixels;

    if (current >= (maxScroll - _scrollThreshold)) {
      _tryLoadMore();
    }
  }

  void _tryLoadMore() {
    final cubit = context.read<ServicesCubit>();
    final lastpage = cubit.lastpage ?? 1;

    if (isLoadingMore) return;
    if (pageNo >= lastpage) return;

    // ok let's load
    loadMore();
  }

  void loadMore() {
    final cubit = context.read<ServicesCubit>();
    final lastpage = cubit.lastpage ?? 1;

    if (isLoadingMore || pageNo >= lastpage) return;

    setState(() {
      isLoadingMore = true;
      pageNo++;
    });

    // choose which cubit method to call based on mode
    Future<void> call;
    switch (mode) {
      case PaginationMode.classification:
        call = cubit.getMoreServicesWithClassification(
          pageNo: pageNo,
          classification: currentClassification ?? '',
          perPage: 10,
        );
        break;
      case PaginationMode.search:
        call = cubit.getMoreServices(
          pageNo: pageNo,
          categoryId: 0,
          keyword: currentSearchKeyword,
        );
        break;
      case PaginationMode.normal:
        call = cubit.getMoreServices(
          pageNo: pageNo,
          categoryId: categoryId ?? 0,
        );
        break;
    }

    call
        .whenComplete(() {
          // small debounce to avoid immediate re-trigger on fast scroll
          Future.delayed(const Duration(milliseconds: 250), () {
            if (mounted) {
              setState(() {
                isLoadingMore = false;
              });
            }
          });
        })
        .catchError((_) {
          if (mounted) {
            setState(() {
              isLoadingMore = false;
            });
          }
        });
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    _searchCntoller.dispose();
    super.dispose();
  }

  // Helper to start a fresh search
  void _startSearch(String keyword) {
    final cubit = context.read<ServicesCubit>();
    mode = PaginationMode.search;
    currentSearchKeyword = keyword;
    pageNo = 1;
    isLoadingMore = false;
    cubit.debouncedSearch(pageNo: pageNo, categoryId: 0, keyword: keyword);
  }

  // Helper to start classification listing
  Future<void> _startClassification(String classification) async {
    final cubit = context.read<ServicesCubit>();
    mode = PaginationMode.classification;
    currentClassification = classification;
    pageNo = 1;
    isLoadingMore = false;
    await cubit.getServicesWithClassifications(
      pageNo: pageNo,
      classification: classification,
      perPage: 10,
    );
  }

  // Helper to start normal listing (by category)
  void _startNormalListing({int? catId}) {
    final cubit = context.read<ServicesCubit>();
    mode = PaginationMode.normal;
    currentClassification = null;
    currentSearchKeyword = null;
    pageNo = 1;
    isLoadingMore = false;
    categoryId = catId ?? categoryId;
    cubit.getServices(pageNo: pageNo, categoryId: categoryId ?? 0);
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: FixedLeadingAppBar(),
      body: Stack(
        children: [
          // Map background
          Opacity(
            opacity: 0.7,
            child:
                _kGooglePlex == null
                    ? const Center(child: CircularProgressIndicator())
                    : GoogleMap(
                      mapType: MapType.normal,
                      initialCameraPosition: _kGooglePlex!,
                      onMapCreated: (GoogleMapController controller) async {
                        if (!_controller.isCompleted) {
                          _controller.complete(controller);
                        }
                      },
                      markers: markers,
                    ),
          ),

          // Foreground content with scroll controller
          ListView(
            controller: _scrollController,
            padding: const EdgeInsets.only(top: 15.0),
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 15.0, right: 15.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Expanded(
                      child: SearchBar(
                        onChanged: (value) {
                          if (value.isNotEmpty) {
                            _startSearch(value);
                          } else {
                            // restore normal listing
                            _startNormalListing(catId: categoryId);
                          }
                        },
                        controller: _searchCntoller,
                        backgroundColor: WidgetStateProperty.all<Color>(
                          AppColors.white,
                        ),
                        hintStyle: WidgetStateProperty.all<TextStyle>(
                          AppTextStyles.styles14w500.copyWith(
                            color: AppColors.hintColor,
                          ),
                        ),
                        shape: WidgetStatePropertyAll(
                          RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30.0),
                          ),
                        ),
                        elevation: WidgetStateProperty.all<double>(0.0),
                        trailing: [
                          InkWell(
                            onTap: () {
                              final txt = _searchCntoller.text;
                              if (txt.isNotEmpty) {
                                _startSearch(txt);
                              }
                            },
                            child: Container(
                              height: 40.0,
                              width: 40.0,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: AppColors.primaryColor,
                              ),
                              child: SvgPicture.asset(
                                AppImages.searchSVG,
                                height: 30.0,
                                width: 30.0,
                              ),
                            ),
                          ),
                        ],
                        hintText: translateLang(context, "search"),
                      ),
                    ),
                    const SizedBox(width: 10.0),
                    FilterButton(
                      radius: 12.0,
                      onTap: () {
                        _showFilterSheet(
                          context.read<ServicesCubit>(),
                          context,
                        );
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10.0),
              Container(
                height: 60.0,
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                decoration: BoxDecoration(
                  color: AppColors.backgroundColor.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(16.0),
                ),
                child: ListView.separated(
                  separatorBuilder:
                      (context, index) => const SizedBox(width: 15.0),
                  scrollDirection: Axis.horizontal,
                  itemCount: context.read<ServicesCubit>().servicesIcons.length,
                  itemBuilder: (context, index) {
                    final service =
                        context.read<ServicesCubit>().servicesIcons[index];
                    return InkWell(
                      onTap: () async {
                        // start classification mode
                        await _startClassification(
                          context.read<ServicesCubit>().classifications[index],
                        );
                      },
                      child: SvgPicture.asset(service),
                    );
                  },
                ),
              ),
              SizedBox(height: height * 0.02),
              Column(
                children: [
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      Container(
                        alignment: Alignment.center,
                        height: 262.0,
                        width: 262.0,
                        decoration: BoxDecoration(
                          //color: Color(0xFFE4FF),
                          color: AppColors.primaryColor.withValues(alpha: 0.1),
                          shape: BoxShape.circle,
                          border: Border.all(
                            width: 1.0,
                            color: AppColors.primaryColor,
                          ),
                        ),
                        child: GestureDetector(
                          onTap: () {
                            Navigator.of(
                              context,
                            ).pushNamed(AppPagesNames.EDIT_PROFILE);
                          },
                          child: CircleAvatar(
                            radius: MediaQuery.sizeOf(context).width * 0.09,
                            backgroundImage:
                                CacheHelper.getAvatar()!.isEmpty
                                    ? AssetImage(AppImages.profileImage)
                                    : NetworkImage(CacheHelper.getAvatar()!),
                          ),
                        ),
                      ),
                    ],
                  ),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      GestureDetector(
                        onTap: () {
                          returnToCurrentPosition();
                        },
                        child: SvgPicture.asset(AppImages.target),
                      ),
                    ],
                  ),
                ],
              ),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(16.0),
                    topRight: Radius.circular(16.0),
                  ),
                ),
                child: BlocConsumer<ServicesCubit, ServicesState>(
                  listener: (context, state) async {
                    if (state is GetServicessuccesState) {
                      final cubit = context.read<ServicesCubit>();
                      // Keep current_position, add new markers
                      Set<Marker> updatedMarkers = <Marker>{};
                      updatedMarkers.addAll(
                        markers.where(
                          (m) => m.markerId.value == 'current_position',
                        ),
                      );

                      for (var i = 0; i < state.services.length; i++) {
                        final service = state.services[i];
                        if (service.location != null &&
                            service.location!.lat != null &&
                            service.location!.lng != null) {
                          final lat = double.tryParse(
                            service.location!.lat!.toString(),
                          );
                          final lng = double.tryParse(
                            service.location!.lng!.toString(),
                          );

                          if (lat != null && lng != null) {
                            final String logoUrl =
                                service.logo ??
                                'https://images.unsplash.com/photo-1555396273-367ea4eb4db5?w=80';

                            // Try to process image URL to custom Marker icon
                            try {
                              dev.log("Generating marker $i");
                              final icon = await cubit.createCustomMarkerBitmap(
                                logoUrl,
                              );
                              updatedMarkers.add(
                                Marker(
                                  markerId: MarkerId(
                                    'service_${service.id ?? i}',
                                  ),
                                  position: LatLng(lat, lng),
                                  icon: icon,
                                ),
                              );
                            } catch (e) {
                              dev.log("Error converting widget to marker: $e");
                            }
                          }
                        }
                      }
                      dev.log(
                        "Generated ${updatedMarkers.length} markers total",
                      );
                      if (mounted) {
                        setState(() {
                          markers = updatedMarkers;
                        });
                      }
                    }
                  },
                  builder: (context, state) {
                    final cubit = context.read<ServicesCubit>();

                    if (state is GetServicesLoadingState &&
                        state.isGettingAll) {
                      return const SizedBox(
                        height: 300,
                        child: Center(child: CircularProgressIndicator()),
                      );
                    }

                    if (state is GetServicesFAilureState) {
                      return SizedBox(
                        height: 300,
                        child: Center(
                          child: Text(
                            textAlign: TextAlign.center,
                            state.message.toString(),
                            style: AppTextStyles.styles18w700.copyWith(
                              color: AppColors.lightGrey,
                            ),
                          ),
                        ),
                      );
                    }

                    // success state (or fallback) -> show list
                    final services =
                        (state is GetServicessuccesState)
                            ? state.services
                            : <Item>[];

                    final hasMore =
                        pageNo < (context.read<ServicesCubit>().lastpage ?? 1);

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Container(
                          height: 4.0,
                          width: 36.0,
                          margin: const EdgeInsets.symmetric(vertical: 20.0),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 100.0,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.lightGrey,
                            borderRadius: BorderRadius.circular(2.0),
                          ),
                        ),
                        ServicesHeaderWidget(
                          header:
                              "${translateLang(context, "list_services")} (${services.length})",
                          title: translateLang(context, "see_all"),
                          hPadding: 0.0,
                          onPressed: () {
                            Navigator.pushNamed(
                              context,
                              AppPagesNames.SERVICES,
                              arguments: {"category_id": 0},
                            );
                          },
                        ),

                        ListView.builder(
                          physics: const NeverScrollableScrollPhysics(),
                          shrinkWrap: true,
                          itemCount:
                              hasMore ? services.length + 1 : services.length,
                          itemBuilder: (context, index) {
                            if (index < services.length) {
                              return SericeItemWidget(
                                item: services[index],
                                cubit: cubit,
                              );
                            }
                            // loading indicator at list bottom
                            return Padding(
                              padding: const EdgeInsets.symmetric(
                                vertical: 16.0,
                              ),
                              child: Center(
                                child: SizedBox(
                                  width: 24,
                                  height: 24,
                                  child: CircularProgressIndicator(
                                    color: AppColors.primaryColor,
                                  ),
                                ),
                              ),
                            );
                          },
                        ),

                        // If you want some bottom spacing (optional)
                        const SizedBox(height: 80),
                      ],
                    );
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // The filter sheets below remain unchanged; keep your existing logic.

  void _showFilterSheet(ServicesCubit cubit, context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.white,
      constraints: BoxConstraints(
        maxHeight: MediaQuery.sizeOf(context).height * 0.51,
      ),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      builder: (context) {
        return BlocProvider.value(
          value: cubit,
          child: BlocBuilder<ServicesCubit, ServicesState>(
            builder: (context, state) {
              return Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10.0,
                  vertical: 16.0,
                ),
                child: Column(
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
                    Row(
                      children: [
                        Expanded(
                          flex: 2,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20.0,
                            ),
                            child: Row(
                              children: [
                                InkWell(
                                  onTap: () {
                                    Navigator.pop(context);
                                  },
                                  child: SvgPicture.asset(AppImages.close),
                                ),
                                const Spacer(),
                                Text(
                                  translateLang(context, "filter"),
                                  style: AppTextStyles.styles16w700,
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(width: 35),
                        const Spacer(flex: 1),
                      ],
                    ),
                    const SizedBox(height: 10.0),
                    Expanded(
                      child: Column(
                        // spacing is not a Column prop, you might use SizedBox between children
                        children: [
                          const SizedBox(height: 10.0),
                          FilterActionWidget(
                            text: translateLang(context, "category"),
                            onPressed: () {
                              _showcategoriesSheet(cubit, context);
                            },
                          ),
                          const SizedBox(height: 10.0),
                          const Divider(height: 1),
                          FilterActionWidget(
                            text: translateLang(context, "states"),
                            onPressed: () {
                              _showStatesSheet(cubit, context);
                            },
                          ),
                          const SizedBox(height: 10.0),
                          const Divider(height: 1),
                          FilterActionWidget(
                            text: translateLang(context, "rating"),
                            onPressed: () {
                              _showRatingSheet(cubit, context);
                            },
                          ),
                          const SizedBox(height: 15.0),
                          Row(
                            children: [
                              Expanded(
                                child: CustomElevatedButton(
                                  fun: () {
                                    Navigator.pop(context);
                                  },
                                  height: 50.0,
                                  background: const Color(0xFFF3F4F6),
                                  foreground: AppColors.black,
                                  text: translateLang(context, "cancel"),
                                ),
                              ),
                              const SizedBox(width: 10.0),
                              Expanded(
                                child: CustomElevatedButton(
                                  fun: () {
                                    if (cubit.chosenCategory == null &&
                                        cubit.chosenState == null &&
                                        cubit.chosenRating == null) {
                                      showToast(
                                        context,
                                        title: "",
                                        desc: translateLang(
                                          context,
                                          "choose_C_S_R",
                                        ),
                                        type: ToastificationType.warning,
                                      );
                                      return;
                                    }
                                    Navigator.of(context).pushNamed(
                                      AppPagesNames.FILTERATION,
                                      arguments: [
                                        cubit.chosenCategory,
                                        cubit.chosenState,
                                        cubit.chosenRating,
                                      ],
                                    );
                                  },
                                  height: 50.0,
                                  background: AppColors.primaryColor,
                                  text: translateLang(context, "filter"),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        );
      },
    );
  }

  // Keep the rest of your sheets unchanged
  void _showcategoriesSheet(ServicesCubit cubit, context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.white,
      constraints: const BoxConstraints(maxHeight: 700),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      builder: (context) {
        return BlocProvider.value(
          value: cubit,
          child: BlocConsumer<ServicesCubit, ServicesState>(
            listener: (context, state) {
              if (state is GetServicessuccesState) {
                Future.delayed(const Duration(seconds: 1), () {
                  Navigator.of(context).pop();
                });
              }
            },
            builder: (context, state) {
              return Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10.0,
                  vertical: 16.0,
                ),
                child: Column(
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
                    Row(
                      children: [
                        Expanded(
                          flex: 2,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20.0,
                            ),
                            child: Row(
                              children: [
                                InkWell(
                                  onTap: () {
                                    Navigator.pop(context);
                                  },
                                  child: SvgPicture.asset(AppImages.close),
                                ),
                                const Spacer(),
                                Text(
                                  translateLang(context, "category"),
                                  style: AppTextStyles.styles16w700,
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(width: 35),
                        const Spacer(flex: 1),
                      ],
                    ),
                    const SizedBox(height: 10.0),
                    Expanded(
                      child: ListView.separated(
                        itemCount: cubit.categories.length,
                        itemBuilder: (context, index) {
                          return InkWell(
                            onTap: () {
                              cubit.changeCategory(cubit.categories[index]);
                            },
                            child: Row(
                              children: [
                                Text(cubit.categories[index].name!),
                                const Spacer(),
                                cubit.categories[index].id ==
                                        cubit.chosenCategory
                                    ? SvgPicture.asset(AppImages.cat_checked)
                                    : SvgPicture.asset(AppImages.cat_unchecked),
                              ],
                            ),
                          );
                        },
                        separatorBuilder:
                            (context, index) => Padding(
                              padding: const EdgeInsets.symmetric(
                                vertical: 10.0,
                              ),
                              child: Divider(
                                height: 1,
                                color: AppColors.lightGrey,
                              ),
                            ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        );
      },
    );
  }

  void _showStatesSheet(ServicesCubit cubit, context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.white,
      constraints: const BoxConstraints(maxHeight: 700),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      builder: (context) {
        return BlocProvider.value(
          value: cubit,
          child: BlocConsumer<ServicesCubit, ServicesState>(
            listener: (context, state) {
              if (state is GetServicessuccesState) {
                Future.delayed(const Duration(seconds: 1), () {
                  Navigator.of(context).pop();
                });
              }
            },
            builder: (context, state) {
              return Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10.0,
                  vertical: 16.0,
                ),
                child: Column(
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
                    Row(
                      children: [
                        Expanded(
                          flex: 2,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20.0,
                            ),
                            child: Row(
                              children: [
                                InkWell(
                                  onTap: () {
                                    Navigator.pop(context);
                                  },
                                  child: SvgPicture.asset(AppImages.close),
                                ),
                                const Spacer(),
                                Text(
                                  translateLang(context, "states"),
                                  style: AppTextStyles.styles16w700,
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(width: 35),
                        const Spacer(flex: 1),
                      ],
                    ),
                    const SizedBox(height: 10.0),
                    Expanded(
                      child: ListView.separated(
                        itemCount: cubit.states.length,
                        itemBuilder: (context, index) {
                          return InkWell(
                            onTap: () {
                              cubit.changeState(cubit.states[index].id);
                            },
                            child: Row(
                              children: [
                                Text(
                                  "${cubit.states[index].name!} ( ${cubit.states[index].abbreviation!} )",
                                ),
                                const Spacer(),
                                cubit.states[index].id == cubit.chosenState
                                    ? SvgPicture.asset(AppImages.cat_checked)
                                    : SvgPicture.asset(AppImages.cat_unchecked),
                              ],
                            ),
                          );
                        },
                        separatorBuilder:
                            (context, index) => Padding(
                              padding: const EdgeInsets.symmetric(
                                vertical: 10.0,
                              ),
                              child: Divider(
                                height: 1,
                                color: AppColors.lightGrey,
                              ),
                            ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        );
      },
    );
  }

  void _showRatingSheet(ServicesCubit cubit, context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.white,
      constraints: const BoxConstraints(maxHeight: 500),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      builder: (context) {
        return BlocProvider.value(
          value: cubit,
          child: BlocConsumer<ServicesCubit, ServicesState>(
            listener: (context, state) {
              if (state is GetServicessuccesState) {
                Future.delayed(const Duration(seconds: 1), () {
                  Navigator.of(context).pop();
                });
              }
            },
            builder: (context, state) {
              return Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10.0,
                  vertical: 16.0,
                ),
                child: Column(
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
                    Row(
                      children: [
                        Expanded(
                          flex: 2,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20.0,
                            ),
                            child: Row(
                              children: [
                                InkWell(
                                  onTap: () {
                                    Navigator.pop(context);
                                  },
                                  child: SvgPicture.asset(AppImages.close),
                                ),
                                const Spacer(),
                                Text(
                                  translateLang(context, "rating"),
                                  style: AppTextStyles.styles16w700,
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(width: 35),
                        const Spacer(flex: 1),
                      ],
                    ),
                    const SizedBox(height: 10.0),
                    Expanded(
                      child: ListView.separated(
                        itemCount: cubit.rates.length,
                        itemBuilder: (context, index) {
                          return InkWell(
                            onTap: () {
                              cubit.changeRating(cubit.rates[index]);
                            },
                            child: Row(
                              children: [
                                Text(
                                  cubit.rates[index].toString(),
                                  style: AppTextStyles.styles16w600.copyWith(
                                    color: AppColors.black,
                                  ),
                                ),
                                const Spacer(),
                                cubit.rates[index] == cubit.chosenRating
                                    ? SvgPicture.asset(AppImages.cat_checked)
                                    : SvgPicture.asset(AppImages.cat_unchecked),
                              ],
                            ),
                          );
                        },
                        separatorBuilder:
                            (context, index) => Padding(
                              padding: const EdgeInsets.symmetric(
                                vertical: 10.0,
                              ),
                              child: Divider(
                                height: 1,
                                color: AppColors.lightGrey,
                              ),
                            ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        );
      },
    );
  }
}

class SericeItemWidget extends StatelessWidget {
  final Item item;
  final ServicesCubit cubit;
  const SericeItemWidget({Key? key, required this.item, required this.cubit})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.of(
          context,
        ).pushNamed(AppPagesNames.SERVICES_DETAILS, arguments: [item.id]);
      },
      child: Stack(
        fit: StackFit.passthrough,
        clipBehavior: Clip.none,
        alignment: Alignment.topRight,
        children: [
          Container(
            margin: const EdgeInsets.only(bottom: 10.0),
            padding: const EdgeInsets.all(15.0),
            decoration: BoxDecoration(
              border: Border.all(width: 1.0, color: AppColors.lightGrey),
              borderRadius: const BorderRadius.all(Radius.circular(16.0)),
            ),
            child: Row(
              children: [
                Stack(
                  alignment: Alignment.topRight,
                  clipBehavior: Clip.none,
                  fit: StackFit.passthrough,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(
                        12,
                      ), // Set your radius here
                      child: FadeInImage(
                        width: 70,
                        height: 70,
                        fit: BoxFit.cover, // Important for proper clipping
                        placeholderFit: BoxFit.cover,
                        placeholder: AssetImage("assets/images/load_image.png"),
                        image: NetworkImage(
                          item.logo!,
                          scale: 1,
                          webHtmlElementStrategy:
                              WebHtmlElementStrategy.fallback,
                        ),
                        imageErrorBuilder:
                            (context, error, stackTrace) => Icon(
                              Icons.error,
                              size: 50.0,
                              color: AppColors.borderColor,
                            ),
                      ),
                    ),
                    if (item.isPartner ?? false)
                      // Rocket badge
                      Positioned(
                        top: -5,
                        right: -5,
                        child: Container(
                          width: 25.0,
                          height: 25.0,
                          padding: const EdgeInsets.all(5.0),
                          decoration: const BoxDecoration(
                            color: Color(0xFFFF4FCB),
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: SvgPicture.asset(
                              height: 20.0,
                              width: 20.0,
                              fit: BoxFit.cover,
                              AppImages.rocket,
                              colorFilter: ColorFilter.mode(
                                Colors.white,
                                BlendMode.srcIn,
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(width: 10.0),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.businessName!,
                        style: AppTextStyles.styles18w700,
                      ),
                      Text(
                        overflow: TextOverflow.ellipsis,
                        item.location!.address!,
                        style: AppTextStyles.styles16w400,
                      ),
                      Row(
                        children: [
                          SvgPicture.asset(
                            height: 20.0,
                            width: 20.0,
                            Random().nextInt(1000) % 2 == 0
                                ? AppImages.blueClock
                                : AppImages.amberClock,
                            fit: BoxFit.cover,
                          ),
                          const SizedBox(width: 4.0),
                          Text(
                            "${item.openingHours!.openAt} - ${item.openingHours!.closeAt} ",
                            style: AppTextStyles.styles14w500,
                          ),
                          const SizedBox(width: 10.0),
                          SvgPicture.asset(
                            AppImages.stroke,
                            height: 20.0,
                            width: 20.0,
                            fit: BoxFit.cover,
                          ),
                          const SizedBox(width: 4.0),
                          Text(
                            item.averageRating!.toString(),
                            style: AppTextStyles.styles14w500,
                          ),
                        ],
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
}
