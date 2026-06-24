import 'dart:math';
import 'package:ezzalarab/presentation/widgets/custom_appbar.dart';
import '../../../constants/app_colors.dart';
import '../../../constants/app_images_path.dart';
import '../../../constants/app_pages_names.dart';
import '../../../constants/text_styles.dart';
import '../../../core/functions/translate.dart';
import '../../../logic/cubit/services/services_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:svg_flutter/svg_flutter.dart';

class ServicesScreen extends StatefulWidget {
  const ServicesScreen({super.key});

  @override
  State<ServicesScreen> createState() => _ServicesScreenState();
}

class _ServicesScreenState extends State<ServicesScreen> {
  final ScrollController _scrollController = ScrollController();
  int? categoryId;
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      categoryId =
          (ModalRoute.of(context)!.settings.arguments
              as Map<String, dynamic>)["category_id"];

      if (categoryId != null) {
        context.read<ServicesCubit>().getServices(
          pageNo: pageNo,
          categoryId: categoryId!,
        );
      }
    });
    _getMoreServices();
  }

  int pageNo = 1;
  _getMoreServices() {
    _scrollController.addListener(() {
      if (_scrollController.offset ==
          _scrollController.position.maxScrollExtent) {
        if (pageNo < context.read<ServicesCubit>().lastpage!) {
          context.read<ServicesCubit>().getMoreServices(
            pageNo: ++pageNo,
            categoryId: categoryId!,
          );
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: FixedLeadingAppBar(),
      body: BlocConsumer<ServicesCubit, ServicesState>(
        listener: (context, state) {
          // if (state is GetServicesLoadingState && state.isGettingAll) {
          //   showLoadingDialogue(context);
          // }
          // if (state is GetServicessuccesState && state.isGettingAll) {
          //   Navigator.of(context).pop();
          // }
        },
        builder: (context, state) {
          final cubit = BlocProvider.of<ServicesCubit>(context);
          if (state is GetServicesLoadingState) {
            return Center(child: CircularProgressIndicator());
          }
          if (state is GetServicesFAilureState) {
            return Center(
              child: Text(state.message, style: AppTextStyles.styles18w500),
            );
          }
          return Column(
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
                          translateLang(context, "services"),
                          style: AppTextStyles.styles18w700.copyWith(
                            fontFamily: AppTextStyles.ibmArabic,
                          ),
                        ),
                        const Spacer(),
                      ],
                    ),
                    const SizedBox(height: 10.0),
                    Text(
                      translateLang(context, "access_available_services"),
                      style: AppTextStyles.styles16w400.copyWith(
                        color: AppColors.hintColor,
                      ),
                    ),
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
                    border: Border.all(
                      color: AppColors.borderColor,
                      width: 1.0,
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15.0),
                    child:
                        (state as GetServicessuccesState).services.isEmpty
                            ? Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons
                                        .inbox_outlined, // or Icons.folder_open, Icons.search_off
                                    size: 90,
                                    color: Colors.blue.shade400,
                                  ),
                                  const SizedBox(height: 16),
                                  Text(
                                    textAlign: TextAlign.center,
                                    translateLang(context, "no_services_avl"),
                                    style: TextStyle(
                                      fontSize: 16,
                                      color: Colors.blueGrey.shade600,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            )
                            : ListView.builder(
                              padding: const EdgeInsets.only(top: 10.0),
                              controller: _scrollController,
                              physics: BouncingScrollPhysics(),
                              //spacing: 15.0,
                              itemCount:
                                  pageNo < cubit.lastpage!
                                      ? (state)
                                              .services
                                              .length +
                                          1
                                      : (state)
                                          .services
                                          .length,
                              itemBuilder: (context, index) {
                                if (index < state.services.length) {
                                  return ServicesWidget(
                                    onPressed: () {
                                      Navigator.of(context).pushNamed(
                                        AppPagesNames.SERVICES_DETAILS,
                                        arguments: [state.services[index].id],
                                      );
                                    },
                                    image:
                                        (state).services[index].logo ??
                                        ' ', //"assets/test/street.png",
                                    serviceName:
                                        (state).services[index].businessName!,
                                    address:
                                        (state)
                                            .services[index]
                                            .location!
                                            .address!,
                                    timing:
                                        "${(state).services[index].openingHours!.openAt} - ${(state).services[index].openingHours!.closeAt}",
                                    rating:
                                        (state).services[index].averageRating!
                                            .toString(),
                                    isPartner:
                                        (state).services[index].isPartner!,
                                  );
                                }
                                return Center(
                                  child: CircularProgressIndicator(),
                                );
                              },
                            ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class ServicesWidget extends StatelessWidget {
  final String image;
  final String serviceName;
  final String address;
  final String timing;
  final String rating;
  final bool isPartner;
  final VoidCallback onPressed;
  const ServicesWidget({
    super.key,
    required this.image,
    required this.serviceName,
    required this.address,
    required this.timing,
    required this.rating,
    required this.onPressed,
    required this.isPartner,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10.0),
        padding: const EdgeInsets.all(15.0),
        decoration: BoxDecoration(
          border: Border.all(width: 1.0, color: AppColors.lightGrey),
          borderRadius: BorderRadius.all(Radius.circular(16.0)),
        ),
        child: Row(
          children: [
            Stack(
              fit: StackFit.passthrough,
              clipBehavior: Clip.none,
              alignment: Alignment.topRight,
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
                      image,
                      scale: 1,
                      webHtmlElementStrategy: WebHtmlElementStrategy.fallback,
                    ),
                    imageErrorBuilder:
                        (context, error, stackTrace) => Icon(
                          Icons.error,
                          size: 50.0,
                          color: AppColors.borderColor,
                        ),
                  ),
                ),
                if (isPartner)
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
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(serviceName, style: AppTextStyles.styles18w700),
                  const SizedBox(height: 5.0),
                  Text(
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    address,
                    style: AppTextStyles.styles16w400.copyWith(
                      color: Color(0xFF1F2A37),
                    ),
                  ),
                  const SizedBox(height: 5.0),
                  Row(
                    children: [
                      SvgPicture.asset(
                        height: 20.0,
                        width: 20.0,
                        Random().nextInt(100) % 2 == 0
                            ? AppImages.blueClock
                            : AppImages.amberClock,
                        fit: BoxFit.cover,
                      ),
                      const SizedBox(width: 4.0),
                      Text(timing, style: AppTextStyles.styles14w500),
                      const SizedBox(width: 10.0),

                      SvgPicture.asset(
                        AppImages.stroke,
                        height: 20.0,
                        width: 20.0,
                        fit: BoxFit.cover,
                      ),
                      const SizedBox(width: 4.0),
                      Text(rating, style: AppTextStyles.styles14w500),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
