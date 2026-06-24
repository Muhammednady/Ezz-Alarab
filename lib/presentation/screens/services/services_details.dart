import 'dart:developer';
import 'dart:math' as math;
import 'package:ezzalarab/logic/cubit/home_pages/favorite/favorite_cubit.dart';
import 'package:ezzalarab/presentation/screens/services/service_location_map.dart';
import 'package:ezzalarab/presentation/widgets/custom_appbar.dart';
import 'package:ezzalarab/core/classes/guest_mode_helper.dart';
import 'package:share_plus/share_plus.dart';
import '../../../constants/app_colors.dart';
import '../../../constants/app_images_path.dart';
import '../../../constants/text_styles.dart';
import '../../../core/classes/dependency_injection.dart';
import '../../../core/functions/contacts.dart';
import '../../../core/functions/show_toast.dart';
import '../../../core/functions/translate.dart';
import '../../../data/models/service_item.dart';
import '../../../logic/cubit/reviews/reviews_cubit.dart';
import '../../../logic/cubit/services/services_cubit.dart';
import '../auth/login.dart';
import '../../widgets/auth/custom_elevated_btn.dart';
import '../../widgets/back_btn.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:svg_flutter/svg_flutter.dart';
import 'package:toastification/toastification.dart';
import 'package:url_launcher/url_launcher.dart';
import 'review_screen.dart';

class ServicesDetailsScreen extends StatefulWidget {
  final int serviceId;
  const ServicesDetailsScreen({super.key, required this.serviceId});

  @override
  State<ServicesDetailsScreen> createState() => _ServicesDetailsScreenState();
}

class _ServicesDetailsScreenState extends State<ServicesDetailsScreen>
    with RouteAware {
  int linesNum = 2;
  late int serviceId = 1;
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      serviceId = (ModalRoute.of(context)!.settings.arguments as List)[0];
      context.read<ServicesCubit>().getServiceItem(serviceId);
      if (!GuestModeHelper.isGuest()) {
        context.read<FavoriteCubit>().checkFavorite(serviceId);
      }
    });
  }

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

  @override
  void didPopNext() {
    super.didPopNext();
    // context.read<ServicesCubit>().getServiceItem(serviceId);
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    // final width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      floatingActionButton: BlocBuilder<ServicesCubit, ServicesState>(
        builder: (context, state) {
          if (state is GetServiceItemSuccessState) {
            final item = state.vendor;
            return FloatingActionButton.extended(
              backgroundColor: AppColors.white,
              onPressed: () {
                if (GuestModeHelper.isGuest()) {
                  GuestModeHelper.showLoginRequiredDialog(
                    context,
                    message: translateLang(context, "sign_in_to_review"),
                  );
                  return;
                }
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder:
                        (context) => ReviewScreen(
                          vendorId: serviceId,
                          averageRating: item.averageRating ?? 0.0,
                          reviewCount: item.reviewCount ?? 0,
                        ),
                  ),
                );
              },
              label: Text(
                translateLang(context, "add_review"),
                style: AppTextStyles.styles16w700.copyWith(
                  color: AppColors.primaryColor,
                ),
              ),
              icon: Icon(
                CupertinoIcons.add_circled,
                color: AppColors.primaryColor,
              ),
            );
          }
          return SizedBox.shrink();
        },
      ),
      body: BlocBuilder<ServicesCubit, ServicesState>(
        builder: (context, state) {
          if (state is GetServiceItemLoadingState) {
            return Center(child: CircularProgressIndicator());
          }
          if (state is GetServiceItemErrorState) {
            return Scaffold(
              appBar: FixedLeadingAppBar(),
              body: Center(
                child: Column(
                  spacing: 10.0,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SvgPicture.asset(
                      AppImages.unavailable,
                      height: 150.0,
                      width: 150.0,
                      fit: BoxFit.cover,
                    ),
                    Text(
                      state.message.replaceAll(".", " "),
                      style: AppTextStyles.styles18w700.copyWith(
                        color: Colors.grey.shade400,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }
          if (state is GetServiceItemSuccessState) {
            final item = state.vendor;
            log("item.background ======>>>>> ${item.background}");
            return Stack(
              children: [
                CustomScrollView(
                  slivers: [
                    SliverAppBar(
                      expandedHeight: height * 0.28,
                      leading: SizedBox.shrink(),
                      backgroundColor: AppColors.borderColor,
                      flexibleSpace: FlexibleSpaceBar(
                        background: Container(
                          height: height * 0.2,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            image: DecorationImage(
                              fit: BoxFit.cover,
                              image:
                                  (item.background == null ||
                                          item.background == "null" ||
                                          item.background!.trim().isEmpty)
                                      ? const AssetImage(
                                        'assets/images/logo-ezz-alarab.png',
                                      )
                                      : NetworkImage(item.background!),
                            ),
                          ),
                        ),
                      ),
                    ),
                    SliverPadding(
                      padding: const EdgeInsets.only(top: 10.0),
                      sliver: SliverToBoxAdapter(
                        child: Container(
                          width: double.infinity,
                          // height: double.infinity,
                          padding: const EdgeInsets.symmetric(horizontal: 15.0),
                          decoration: BoxDecoration(
                            color: AppColors.white,
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(24.0),
                              topRight: Radius.circular(24.0),
                            ),
                            border: Border.all(
                              color: AppColors.borderColor,
                              width: 1.0,
                            ),
                          ),
                          child: Column(
                            spacing: 15.0,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              const SizedBox.shrink(),
                              Center(
                                child: Container(
                                  height: 4.0,
                                  width: 36.0,
                                  margin: const EdgeInsets.symmetric(
                                    vertical: 4.0,
                                  ),
                                  decoration: BoxDecoration(
                                    color: AppColors.lightGrey,
                                    borderRadius: BorderRadius.circular(2.0),
                                  ),
                                ),
                              ),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          children: [
                                            Expanded(
                                              child: Text(
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                                item.businessName!,
                                                style: AppTextStyles
                                                    .styles18w700
                                                    .copyWith(
                                                      fontFamily:
                                                          AppTextStyles
                                                              .ibmArabic,
                                                    ),
                                              ),
                                            ),
                                            const SizedBox(width: 5.0),
                                            isServiceOpen(
                                                  item.openingHours!.openAt!
                                                      .replaceAll("PM", "")
                                                      .replaceAll("AM", ""),
                                                  item.openingHours!.closeAt!
                                                      .replaceAll("PM", "")
                                                      .replaceAll("AM", ""),
                                                )
                                                ? Container(
                                                  padding: const EdgeInsets.all(
                                                    5.0,
                                                  ),
                                                  decoration: BoxDecoration(
                                                    color: AppColors
                                                        .lightGreenColor
                                                        .withValues(alpha: 0.2),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          10.0,
                                                        ),
                                                  ),
                                                  child: Row(
                                                    children: [
                                                      Container(
                                                        height: 5.0,
                                                        width: 5.0,
                                                        decoration: BoxDecoration(
                                                          color:
                                                              AppColors
                                                                  .lightGreenColor,
                                                          shape:
                                                              BoxShape.circle,
                                                        ),
                                                      ),
                                                      const SizedBox(
                                                        width: 5.0,
                                                      ),
                                                      Text(
                                                        item.serviceType!
                                                                    .toLowerCase() ==
                                                                'organization'
                                                            ? translateLang(
                                                              context,
                                                              "open",
                                                            )
                                                            : translateLang(
                                                              context,
                                                              "available",
                                                            ),
                                                        style: AppTextStyles
                                                            .styles12w500
                                                            .copyWith(
                                                              color:
                                                                  AppColors
                                                                      .lightGreenColor,
                                                            ),
                                                      ),
                                                    ],
                                                  ),
                                                )
                                                : Container(
                                                  padding: const EdgeInsets.all(
                                                    5.0,
                                                  ),
                                                  decoration: BoxDecoration(
                                                    color: AppColors.amberColor
                                                        .withValues(alpha: 0.2),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          10.0,
                                                        ),
                                                  ),
                                                  child: Row(
                                                    children: [
                                                      Container(
                                                        height: 5.0,
                                                        width: 5.0,
                                                        decoration: BoxDecoration(
                                                          color:
                                                              AppColors
                                                                  .amberColor,
                                                          shape:
                                                              BoxShape.circle,
                                                        ),
                                                      ),
                                                      const SizedBox(
                                                        width: 5.0,
                                                      ),
                                                      Text(
                                                        item.serviceType!
                                                                    .toLowerCase() ==
                                                                'organization'
                                                            ? translateLang(
                                                              context,
                                                              "closed",
                                                            )
                                                            : translateLang(
                                                              context,
                                                              "unavailable",
                                                            ),
                                                        style: AppTextStyles
                                                            .styles12w500
                                                            .copyWith(
                                                              color:
                                                                  AppColors
                                                                      .amberColor,
                                                            ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                          ],
                                        ),
                                        const SizedBox(height: 10.0),
                                        Text(
                                          // maxLines: 1,
                                          // overflow: TextOverflow.ellipsis,
                                          item.description!,
                                          style: AppTextStyles.styles16w400
                                              .copyWith(
                                                color: Color(0xFF1F2A37),
                                              ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              DottedLineWidget(width: double.infinity),
                              Column(
                                children: [
                                  Row(
                                    // spacing: 2.0,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      SvgPicture.asset(
                                        AppImages.locationMarker,
                                        height: 20.0,
                                        width: 20.0,
                                        fit: BoxFit.cover,
                                      ),
                                      const SizedBox(width: 5.0),
                                      Expanded(
                                        child: Text(
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          item.location!.address!,
                                          style: AppTextStyles.styles16w400
                                              .copyWith(
                                                color: AppColors.black,
                                                fontFamily:
                                                    AppTextStyles.ibmArabic,
                                              ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 9.0),
                                  Row(
                                    children: [
                                      Expanded(
                                        flex: 2,
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          children: [
                                            SvgPicture.asset(
                                              AppImages.blueClock,
                                              height: 20.0,
                                              width: 20.0,
                                            ),
                                            const SizedBox(width: 5.0),
                                            Text(
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              "${item.openingHours!.openAt} - ${item.openingHours!.closeAt}",
                                              style: AppTextStyles.styles16w400
                                                  .copyWith(
                                                    color: AppColors.black,
                                                    fontFamily:
                                                        AppTextStyles.ibmArabic,
                                                  ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(width: 10.0),
                                      Expanded(
                                        flex: 1,
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          children: [
                                            SvgPicture.asset(
                                              AppImages.blueStar,
                                              height: 20.0,
                                              width: 20.0,
                                            ),
                                            const SizedBox(width: 5.0),
                                            Text(
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              "${item.averageRating!.toString()}",
                                              style: AppTextStyles.styles16w400
                                                  .copyWith(
                                                    color: AppColors.black,
                                                    fontFamily:
                                                        AppTextStyles.ibmArabic,
                                                  ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),

                              // const SizedBox(height: 1.0),
                              if (item.serviceType!.toLowerCase() ==
                                  'personal') ...[
                                DottedLineWidget(width: double.infinity),
                                Row(
                                  spacing: 20.0,
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceAround,
                                  children: [
                                    Column(
                                      children: [
                                        Text(
                                          translateLang(context, "experiences"),
                                          style: AppTextStyles.styles18w700,
                                        ),
                                        const SizedBox(height: 10.0),
                                        RichText(
                                          text: TextSpan(
                                            text: item.yearsOfExperience ?? '0',
                                            style: AppTextStyles.styles16w500
                                                .copyWith(
                                                  color: AppColors.primaryColor,
                                                ),
                                            children: [
                                              TextSpan(
                                                text:
                                                    " ${translateLang(context, "yr")}",
                                                style: AppTextStyles
                                                    .styles16w500
                                                    .copyWith(
                                                      color:
                                                          AppColors.textColor,
                                                    ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                    // Column(
                                    //   children: [
                                    //     Text(
                                    //       translateLang(
                                    //         context,
                                    //         "achievements",
                                    //       ),
                                    //       style: AppTextStyles.styles18w700,
                                    //     ),
                                    //     const SizedBox(height: 10.0),
                                    //     RichText(
                                    //       text: TextSpan(
                                    //         text: "+ 50",
                                    //         style: AppTextStyles.styles16w500
                                    //             .copyWith(
                                    //               color: AppColors.primaryColor,
                                    //             ),
                                    //         children: [
                                    //           TextSpan(
                                    //             text: " A",
                                    //             style: AppTextStyles
                                    //                 .styles16w500
                                    //                 .copyWith(
                                    //                   color:
                                    //                       AppColors.textColor,
                                    //                 ),
                                    //           ),
                                    //         ],
                                    //       ),
                                    //     ),
                                    //   ],
                                    // ),
                                    Column(
                                      children: [
                                        Text(
                                          translateLang(context, "languages"),
                                          style: AppTextStyles.styles18w700,
                                        ),
                                        const SizedBox(height: 10.0),
                                        RichText(
                                          text: TextSpan(
                                            text: item.languages!.join("/"),
                                            style: AppTextStyles.styles16w500
                                                .copyWith(
                                                  color: AppColors.primaryColor,
                                                ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ],

                              DottedLineWidget(width: double.infinity),
                              Builder(
                                builder: (context) {
                                  final cubit = context.read<ServicesCubit>();
                                  return Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10.0,
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        ...List.generate(
                                          cubit.localActions.length,
                                          (index) => InkWell(
                                            onTap: () async {
                                              if (cubit
                                                      .localActions[index]
                                                      .title
                                                      .toLowerCase() ==
                                                  "website") {
                                                if (await canLaunchUrl(
                                                  Uri.parse(
                                                    item.website ??
                                                        item.instagram ??
                                                        item.facebook ??
                                                        '',
                                                  ),
                                                )) {
                                                  _showAvailableSheet(
                                                    context,
                                                    item.website ??
                                                        item.instagram ??
                                                        item.facebook!,
                                                  );
                                                  return;
                                                }

                                                _showUnavailableSheet(context);
                                              }
                                              if (cubit
                                                      .localActions[index]
                                                      .title
                                                      .toLowerCase() ==
                                                  "share") {
                                                // _showShareSheet(context);
                                                final deepLink =
                                                    Uri(
                                                      scheme: "https",
                                                      host:
                                                          "ezzalarabs.com",
                                                      pathSegments: [
                                                        "api",
                                                        "service",
                                                        serviceId.toString(),
                                                      ],
                                                    ).toString();

                                                final params = ShareParams(
                                                  text:
                                                      "Service URL: $deepLink",
                                                );

                                                await SharePlus.instance.share(
                                                  params,
                                                );
                                              }

                                              if (cubit
                                                      .localActions[index]
                                                      .title
                                                      .toLowerCase() ==
                                                  "messages") {
                                                openWhatsApp(
                                                  item.contact!.whatsapp ??
                                                      item.contact!.phone ??
                                                      '01153661128',
                                                  "Hi,how can i help you?",
                                                );
                                                // Navigator.of(context).pushNamed(
                                                //   AppPagesNames.messages,
                                                // );
                                              }
                                              if (cubit
                                                      .localActions[index]
                                                      .title
                                                      .toLowerCase() ==
                                                  "call") {
                                                callNumber(
                                                  item.contact!.phone!,
                                                );
                                              }
                                              if (cubit
                                                      .localActions[index]
                                                      .title
                                                      .toLowerCase() ==
                                                  "direction") {
                                                log(
                                                  double.parse(
                                                    item.location!.lat!,
                                                  ).toString(),
                                                );
                                                log(
                                                  double.parse(
                                                    item.location!.lng!,
                                                  ).toString(),
                                                );

                                                Navigator.push(
                                                  context,
                                                  CupertinoPageRoute(
                                                    builder:
                                                        (_) => MapRouteScreen(
                                                          targetLat:
                                                              double.parse(
                                                                item
                                                                    .location!
                                                                    .lat!,
                                                              ),
                                                          targetLng:
                                                              double.parse(
                                                                item
                                                                    .location!
                                                                    .lng!,
                                                              ),
                                                        ),
                                                  ),
                                                );

                                                //     var lat = double.tryParse(
                                                //       item.location!.lat!
                                                //           .toString(),
                                                //     );
                                                //     var lng = double.tryParse(
                                                //       item.location!.lng!
                                                //           .toString(),
                                                //     );

                                                //     print(
                                                //       "Location coordinates: $lat, $lng",
                                                //     );

                                                //     if (lat != null &&
                                                //         lng != null) {
                                                //       try {
                                                //         await openMaps(
                                                //           lat,
                                                //           lng,
                                                //           item.businessName ??
                                                //               "N/M",
                                                //         );
                                                //       } catch (e) {
                                                //         if (mounted) {
                                                //           _showUnavailableSheet(
                                                //             context,
                                                //           );
                                                //         }
                                                //       }
                                                //     } else {
                                                //       _showUnavailableSheet(
                                                //         context,
                                                //       );
                                                //     }
                                              }
                                            },
                                            //cubit.localActions[index].onPressed,
                                            child: Column(
                                              children: [
                                                SvgPicture.asset(
                                                  // height: 24.0,
                                                  // width: 24.0,
                                                  cubit
                                                      .localActions[index]
                                                      .icon,
                                                  // colorFilter: ColorFilter.mode(
                                                  //   AppColors.primaryColor,
                                                  //   BlendMode.src,
                                                  // ),
                                                ),
                                                const SizedBox(height: 5.0),
                                                Text(
                                                  translateLang(
                                                    context,
                                                    cubit
                                                        .localActions[index]
                                                        .title,
                                                  ),
                                                  style: AppTextStyles
                                                      .styles14w500
                                                      .copyWith(
                                                        color: AppColors.black,
                                                      ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              ),
                              const SizedBox(height: 1.0),
                              if (state.vendor.promoCode != null)
                                Container(
                                  alignment: Alignment.center,
                                  height: 46.0,
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                    image: DecorationImage(
                                      fit: BoxFit.cover,
                                      image: AssetImage(AppImages.package),
                                    ),
                                    borderRadius: BorderRadius.circular(20.0),
                                    gradient: LinearGradient(
                                      colors: [
                                        Color(0xFFCD3AA0),
                                        Color(
                                          0xFFCD3AA0,
                                        ).withValues(alpha: 0.3),
                                        Color(
                                          0xFF2337FE,
                                        ).withValues(alpha: 0.3),
                                        Color(0xFF2337FE),
                                      ],
                                    ),
                                  ),
                                  child: Text(
                                    textAlign: TextAlign.center,
                                    translateLang(
                                      context,
                                      "nearest_package_to_you",
                                    ),
                                    style: AppTextStyles.styles14w700.copyWith(
                                      color: AppColors.white,
                                    ),
                                  ),
                                ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Text(
                                    textAlign: TextAlign.left,
                                    translateLang(context, "about_us"),
                                    style: AppTextStyles.styles18w700.copyWith(
                                      fontFamily: AppTextStyles.ibmArabic,
                                    ),
                                  ),
                                ],
                              ),
                              Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      maxLines: linesNum,
                                      overflow: TextOverflow.ellipsis,
                                      translateLang(
                                        context,
                                        "rating_service_desc",
                                      ),
                                      style: AppTextStyles.styles17w400
                                          .copyWith(color: Color(0xFF191D23)),
                                    ),
                                  ),
                                ],
                              ),

                              ShowMoreLessWidget(
                                title:
                                    linesNum == 2
                                        ? translateLang(context, "show_more")
                                        : translateLang(context, "show_less"),
                                onPressed: () {
                                  setState(() {
                                    linesNum == 2 ? linesNum = 4 : linesNum = 2;
                                  });
                                },
                                image: AppImages.belowArrow,
                              ),
                              if (item.reviews!.isEmpty) SizedBox(height: 30.0),
                              if (item.reviews!.isNotEmpty)
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      translateLang(context, "review"),
                                      style: AppTextStyles.styles18w700,
                                    ),
                                    TextButton.icon(
                                      iconAlignment: IconAlignment.end,
                                      onPressed: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder:
                                                (context) => ReviewScreen(
                                                  vendorId: serviceId,
                                                  averageRating:
                                                      item.averageRating ?? 0.0,
                                                  reviewCount:
                                                      item.reviewCount ?? 0,
                                                ),
                                          ),
                                        );
                                      },
                                      icon: Icon(
                                        Icons.keyboard_arrow_right,

                                        color: AppColors.primaryColor,
                                      ),
                                      label: Text(
                                        translateLang(context, "see_all"),
                                        style: AppTextStyles.styles14w500
                                            .copyWith(
                                              color: AppColors.primaryColor,
                                            ),
                                      ),
                                    ),
                                  ],
                                ),
                              if (item.reviews!.isNotEmpty)
                                ListView.separated(
                                  padding: const EdgeInsets.only(bottom: 20.0),
                                  physics: NeverScrollableScrollPhysics(),
                                  shrinkWrap: true,
                                  itemCount: 2,
                                  itemBuilder:
                                      (context, index) => Container(
                                        child: ReviewWidget(
                                          review: item.reviews![index],
                                          serviceId: serviceId,
                                        ),
                                      ),
                                  separatorBuilder:
                                      (context, index) =>
                                          const SizedBox(height: 10.0),
                                ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                Positioned(
                  top: 50.0,
                  left: 20.0,
                  child: AppBackButton(space: 0.0, size: 40.0),
                ),
                Positioned(
                  top: 60.0,
                  right: 20.0,
                  child: GuestModeHelper.isGuest()
                      ? GestureDetector(
                          onTap: () {
                            GuestModeHelper.showLoginRequiredDialog(context);
                          },
                          child: Container(
                            height: 30,
                            width: 30,
                            decoration: BoxDecoration(
                              color: AppColors.white,
                              borderRadius: BorderRadius.circular(50.0),
                            ),
                            child: Icon(
                              Icons.favorite_border_outlined,
                              color: AppColors.borderColor,
                              size: 25.0,
                            ),
                          ),
                        )
                      : BlocConsumer<FavoriteCubit, FavoriteState>(
                    listener: (context, state) {
                      if (state is AddFavoritesSuccessState) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              translateLang(context, "service_add_fav"),
                            ),
                            duration: const Duration(seconds: 2),
                            action: SnackBarAction(
                              label: translateLang(context, "close"),
                              onPressed: () {
                                ScaffoldMessenger.of(
                                  context,
                                ).hideCurrentSnackBar();
                              },
                            ),
                            backgroundColor: AppColors.primaryColor,
                          ),
                        );

                        context.read<FavoriteCubit>().checkFavorite(serviceId);
                      }

                      if (state is DeleteFavoritesSuccessState) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              translateLang(context, "service_removed_fav"),
                            ),
                            duration: const Duration(seconds: 2),
                            action: SnackBarAction(
                              label: translateLang(context, "close"),
                              onPressed: () {
                                ScaffoldMessenger.of(
                                  context,
                                ).hideCurrentSnackBar();
                              },
                            ),
                            backgroundColor: AppColors.primaryColor,
                          ),
                        );

                        context.read<FavoriteCubit>().checkFavorite(serviceId);
                      }
                    },
                    builder: (context, state) {
                      if (state is CheckFavoritesLoadingState) {
                        return SizedBox.shrink();
                      }
                      if (state is CheckFavoritesSuccessState) {
                        if (state.isInFavorites) {
                          return GestureDetector(
                            onTap: () {
                              context.read<FavoriteCubit>().deleteFavorite(
                                serviceId,
                              );
                            },
                            child: Container(
                              height: 35,
                              width: 35,
                              decoration: BoxDecoration(
                                color: AppColors.white,
                                borderRadius: BorderRadius.circular(50.0),
                              ),
                              child: Icon(
                                Icons.favorite,
                                color: Colors.red,
                                size: 25,
                              ),
                            ),
                          );
                        }
                        return GestureDetector(
                          onTap: () {
                            context.read<FavoriteCubit>().addFavorite(
                              serviceId,
                            );
                          },
                          child: Container(
                            height: 30,
                            width: 30,
                            decoration: BoxDecoration(
                              color: AppColors.white,
                              borderRadius: BorderRadius.circular(50.0),
                            ),
                            child: Icon(
                              Icons.favorite_border_outlined,
                              color: AppColors.borderColor,
                              size: 25.0,
                            ),
                          ),
                        );
                      }
                      return SizedBox.shrink();
                    },
                  ),
                ),
              ],
            );
          }
          return SizedBox.shrink();
        },
      ),
    );
  }

  void _showShareSheet(context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.white,
      constraints: const BoxConstraints(maxHeight: 750),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 16.0),
          child: Column(
            spacing: 10.0,
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  height: 4.0,
                  width: 36.0,
                  margin: const EdgeInsets.symmetric(vertical: 20.0),
                  decoration: BoxDecoration(
                    color: AppColors.lightGrey,
                    borderRadius: BorderRadius.circular(2.0),
                  ),
                ),
              ),
              Row(
                children: [
                  const SizedBox(width: 20.0),
                  InkWell(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: SvgPicture.asset(AppImages.close),
                  ),
                  const Spacer(),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(20.0),
                        decoration: BoxDecoration(
                          color: Colors.grey[100],
                          borderRadius: BorderRadius.circular(5.0),
                        ),
                        child: SvgPicture.asset(AppImages.airDrop),
                      ),
                      Text(
                        "Air Drop",
                        style: AppTextStyles.styles14w500.copyWith(
                          color: Color(0xFF0F172A),
                        ),
                      ),
                    ],
                  ),
                  ...List.generate(3, (index) {
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Stack(
                          children: [
                            CircleAvatar(
                              radius: 35.0,
                              backgroundImage: AssetImage(
                                "assets/test/african.png",
                              ),
                            ),
                            Positioned(
                              bottom: 1.0,
                              right: -1.0,
                              child: Image.asset(
                                "assets/test/place.png",
                                height: 30.0,
                                width: 30.0,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 5.0),
                        Text(
                          "first last",
                          style: AppTextStyles.styles14w500.copyWith(
                            color: Color(0xFF0F172A),
                          ),
                        ),
                      ],
                    );
                  }),
                ],
              ),
              const SizedBox(height: 10.0),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ...List.generate(4, (index) {
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Image.asset(
                          "assets/test/place.png",
                          height: 70.0,
                          width: 70.0,
                        ),

                        const SizedBox(height: 5.0),
                        Text(
                          "App Name",
                          style: AppTextStyles.styles14w500.copyWith(
                            color: Color(0xFF0F172A),
                          ),
                        ),
                      ],
                    );
                  }),
                ],
              ),
              Container(
                width: double.infinity,
                height: 60.0,
                padding: const EdgeInsets.all(10.0),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(5.0),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: Row(
                    children: [
                      Text(translateLang(context, "copy_link")),
                      const Spacer(),
                      SvgPicture.asset(AppImages.file),
                    ],
                  ),
                ),
              ),

              //other items
              Container(
                width: double.infinity,
                //height: 60.0,
                padding: const EdgeInsets.symmetric(
                  horizontal: 10.0,
                  vertical: 20.0,
                ),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(5.0),
                ),
                child: Column(
                  children: [
                    _listItem(
                      context,
                      translateLang(context, "add_to_R_lst"),
                      AppImages.glassess,
                    ),
                    _divider(),
                    _listItem(
                      context,
                      translateLang(context, "add_to_BM"),
                      AppImages.book,
                    ),
                    _divider(),
                    _listItem(
                      context,
                      translateLang(context, "add_to_Fav"),
                      AppImages.star,
                    ),
                    _divider(),
                    _listItem(
                      context,
                      translateLang(context, "find_on_page"),
                      AppImages.blackSearch,
                    ),
                  ],
                ),
              ),
              TextButton(
                onPressed: () {},
                child: Text(
                  "${translateLang(context, "edit_actions")}.....",
                  style: AppTextStyles.styles16w400.copyWith(
                    color: AppColors.primaryColor,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class ReviewWidget extends StatefulWidget {
  final Reviews review;
  final int serviceId;

  const ReviewWidget({
    super.key,
    required this.review,
    required this.serviceId,
  });

  @override
  State<ReviewWidget> createState() => _ReviewWidgetState();
}

class _ReviewWidgetState extends State<ReviewWidget> {
  @override
  Widget build(BuildContext context) {
    Set<int> expandedReviews = {};

    final bool isExpanded = expandedReviews.contains(widget.review.id);
    final String reviewText =
        widget.review.review ?? translateLang(context, "no_comment");

    // Count lines in the review text
    final int lineCount = '\n'.allMatches(reviewText).length + 1;
    final bool shouldShowMore = lineCount > 4 || reviewText.length > 200;

    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16.0),
        border: Border.all(color: AppColors.borderColor, width: 1.0),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              // Avatar
              CircleAvatar(
                radius: 20.0,
                backgroundColor: AppColors.primaryColor.withOpacity(0.1),
                backgroundImage:
                    widget.review.avatar != null &&
                            widget.review.avatar!.isNotEmpty
                        ? NetworkImage(widget.review.avatar!)
                        : null,
                child:
                    widget.review.avatar == null ||
                            widget.review.avatar!.isEmpty
                        ? Text(
                          widget.review.userName?.isNotEmpty == true
                              ? widget.review.userName![0].toUpperCase()
                              : '?',
                          style: AppTextStyles.styles16w700.copyWith(
                            color: AppColors.primaryColor,
                          ),
                        )
                        : null,
              ),
              const SizedBox(width: 12.0),

              // Name and Rating
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.review.userName ??
                          translateLang(context, "anonymous"),
                      style: AppTextStyles.styles16w600.copyWith(
                        color: AppColors.black,
                      ),
                    ),
                    const SizedBox(height: 4.0),
                    Row(
                      children: List.generate(
                        5,
                        (starIndex) => Icon(
                          starIndex < (widget.review.rating?.floor() ?? 0)
                              ? Icons.star
                              : Icons.star_border,
                          color: Color(0xFFFBBC05),
                          size: 16.0,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12.0),

          // Comment
          Text(
            reviewText,
            style: AppTextStyles.styles14w400.copyWith(
              color: AppColors.textColor,
              height: 1.5,
            ),
            maxLines: isExpanded ? null : 4,
            overflow: isExpanded ? TextOverflow.visible : TextOverflow.ellipsis,
          ),
          const SizedBox(height: 8.0),

          // Show more and Date
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              if (shouldShowMore)
                TextButton(
                  onPressed: () {
                    setState(() {
                      if (isExpanded) {
                        expandedReviews.remove(widget.review.id);
                      } else {
                        expandedReviews.add(widget.review.id!);
                      }
                    });
                  },
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.zero,
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: Text(
                    isExpanded
                        ? translateLang(context, "show_less")
                        : translateLang(context, "show_more"),
                    style: AppTextStyles.styles14w700.copyWith(
                      color: AppColors.primaryColor,
                    ),
                  ),
                )
              else
                const SizedBox.shrink(),
            ],
          ),
        ],
      ),
    );
  }
}

_listItem(context, String title, String image) => Padding(
  padding: const EdgeInsets.symmetric(horizontal: 8.0),
  child: Row(
    children: [
      Text(title, style: TextStyle(fontSize: 16.0)),
      const Spacer(),
      SvgPicture.asset(image),
    ],
  ),
);
_divider() => Padding(
  padding: const EdgeInsets.symmetric(vertical: 8.0),
  child: Divider(color: AppColors.heavyGrey, thickness: 1.0),
);

void _deleteReview(context, {required int serviceId, required Reviews review}) {
  showDialog(
    context: context,
    builder:
        (context) => BlocProvider<ReviewsCubit>(
          create: (context) => locator<ReviewsCubit>(),
          child: BlocConsumer<ReviewsCubit, ReviewsState>(
            listener: (context, state) {
              if (state is DeleteReviewSuccessState) {
                showToast(
                  context,
                  title: "",
                  desc: state.message,
                  type: ToastificationType.success,
                );
                Navigator.of(context).pop();
              }

              if (state is DeleteReviewFailureState) {
                showToast(
                  context,
                  title: "",
                  desc: state.error,
                  type: ToastificationType.error,
                );
                Navigator.of(context).pop();
              }
            },
            builder: (context, state) {
              return AlertDialog(
                insetPadding: const EdgeInsets.all(30.0),
                backgroundColor: AppColors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16.0),
                ),
                content: Text(
                  translateLang(context, "sure_to_dlt_review"),
                  style: AppTextStyles.styles16w500,
                ),
                //contentPadding: const EdgeInsets.symmetric(vertical: 10.0),
                actionsAlignment: MainAxisAlignment.start,
                actionsOverflowDirection: VerticalDirection.down,
                //actionsOverflowButtonSpacing: 5.0,
                actions: [
                  CustomElevatedButton(
                    fun: () {
                      Navigator.pop(context);
                    },
                    height: 50.0,
                    background: Color(0xFFF3F4F6),
                    foreground: AppColors.black,
                    text: translateLang(context, "cancel"),
                  ),
                  const SizedBox(height: 10),
                  state is DeleteReviewLoadingState
                      ? Center(child: CircularProgressIndicator())
                      : CustomElevatedButton(
                        fun: () {
                          context.read<ReviewsCubit>().deleteReview(
                            id: serviceId,
                            reviewID: review.id!,
                            rating: review.rating ?? 0.0,
                            name: review.review ?? '',
                          );
                        },
                        height: 50.0,
                        background: AppColors.redColor,
                        text: translateLang(context, "delete"),
                      ),
                ],
              );
            },
          ),
        ),
  );
}

void _showAvailableSheet(context, String url) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: AppColors.white,
    constraints: const BoxConstraints(maxHeight: 345),
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(20),
        topRight: Radius.circular(20),
      ),
    ),
    builder: (context) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 16.0),
        child: Column(
          spacing: 10.0,
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.start,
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
                const SizedBox(width: 20.0),
                InkWell(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: SvgPicture.asset(AppImages.close),
                ),
                const Spacer(),
              ],
            ),
            SvgPicture.asset(AppImages.available),

            Text(
              translateLang(context, "avlb_webs"),
              softWrap: true,
              textWidthBasis: TextWidthBasis.parent,
              style: AppTextStyles.styles18w500,
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 15),
              child: Text(
                textAlign: TextAlign.center,
                translateLang(context, "rest_web_dec"),
                style: AppTextStyles.styles16w400,
              ),
            ),

            Row(
              children: [
                Expanded(
                  child: CustomElevatedButton(
                    fun: () {
                      Navigator.pop(context);
                    },
                    height: 50.0,
                    background: Color(0xFFF3F4F6),
                    foreground: AppColors.black,
                    text: translateLang(context, "cancel"),
                  ),
                ),
                const SizedBox(width: 10.0),
                Expanded(
                  child: CustomElevatedButton(
                    fun: () {
                      launchWebsite(url);
                      // Navigator.of(
                      //   context,
                      // ).pushNamed(AppPagesNames.FILTERATION);
                    },
                    height: 50.0,
                    background: AppColors.primaryColor,
                    text: translateLang(context, "open_loc"),
                  ),
                ),
              ],
            ),
          ],
        ),
      );
    },
  );
}

bool isServiceOpen(String opensAt, String closesAt) {
  final now = DateTime.now();

  // Parse times (assuming "HH:mm" format like "09:00", "22:30")
  final openParts = opensAt.split(':');
  final closeParts = closesAt.split(':');

  final openTime = DateTime(
    now.year,
    now.month,
    now.day,
    int.parse(openParts[0]),
    int.parse(openParts[1]),
  );

  final closeTime = DateTime(
    now.year,
    now.month,
    now.day,
    int.parse(closeParts[0]),
    int.parse(closeParts[1]),
  );

  if (closeTime.isBefore(openTime)) {
    // Handle overnight case (e.g. open 20:00, close 02:00 next day)
    if (now.isAfter(openTime)) {
      return true; // between open and midnight
    } else if (now.isBefore(closeTime)) {
      return true; // between midnight and close
    } else {
      return false;
    }
  } else {
    // Normal same-day case
    return now.isAfter(openTime) && now.isBefore(closeTime);
  }
}

void _showUnavailableSheet(context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: AppColors.white,
    constraints: const BoxConstraints(maxHeight: 345),
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(20),
        topRight: Radius.circular(20),
      ),
    ),
    builder: (context) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 16.0),
        child: Column(
          spacing: 10.0,
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.start,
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
                const SizedBox(width: 20.0),
                InkWell(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: SvgPicture.asset(AppImages.close),
                ),
                const Spacer(),
              ],
            ),
            SvgPicture.asset(AppImages.unavailable),

            Text(
              translateLang(context, "unavlb_webs"),
              style: AppTextStyles.styles18w500,
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 15),
              child: Text(
                textAlign: TextAlign.center,
                translateLang(context, "rest_web_dec_not_avl"),
                style: AppTextStyles.styles16w400,
              ),
            ),

            Row(
              children: [
                Expanded(
                  child: CustomElevatedButton(
                    fun: () {
                      Navigator.pop(context);
                    },
                    height: 50.0,
                    background: Color(0xFFF3F4F6),
                    foreground: AppColors.black,
                    text: translateLang(context, "cancel"),
                  ),
                ),
                const SizedBox(width: 10.0),
                Expanded(
                  child: CustomElevatedButton(
                    fun: () {
                      Navigator.pop(context);
                      // Navigator.of(
                      //   context,
                      // ).pushNamed(AppPagesNames.FILTERATION);
                    },
                    height: 50.0,
                    background: AppColors.redColor,
                    text: translateLang(context, "back"),
                  ),
                ),
              ],
            ),
          ],
        ),
      );
    },
  );
}

class ShowMoreLessWidget extends StatelessWidget {
  final String title;
  final String image;
  final VoidCallback onPressed;
  const ShowMoreLessWidget({
    super.key,
    required this.title,
    required this.onPressed,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              title,
              style: AppTextStyles.styles16w500.copyWith(
                color: AppColors.primaryColor,
              ),
            ),
            const SizedBox(width: 5.0),
            title == translateLang(context, "show_more")
                ? SvgPicture.asset(image)
                : Transform.rotate(
                  angle: math.pi / 1.0,
                  child: SvgPicture.asset(image),
                ),
          ],
        ),
      ),
    );
  }
}
