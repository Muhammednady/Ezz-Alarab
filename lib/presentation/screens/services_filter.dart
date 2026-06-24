import 'package:ezzalarab/presentation/screens/services/services.dart';
import 'package:ezzalarab/presentation/widgets/custom_appbar.dart';

import '../../constants/app_colors.dart';
import '../../constants/app_images_path.dart';
import '../../constants/app_pages_names.dart';
import '../../constants/text_styles.dart';
import '../../core/functions/translate.dart';
import '../../logic/cubit/filteration/filteration_cubit.dart';
import '../../logic/cubit/filteration/filteration_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:svg_flutter/svg_flutter.dart';

class ServicesFilterScreen extends StatefulWidget {
  const ServicesFilterScreen({super.key});

  @override
  State<ServicesFilterScreen> createState() => _ServicesScreenState();
}

class _ServicesScreenState extends State<ServicesFilterScreen> {
  final ScrollController _scrollController = ScrollController();
  late int? category;
  late int? state;
  late int? rating;
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final arguments = ModalRoute.of(context)!.settings.arguments as List;

      if (arguments.length == 3 &&
          arguments[0] != null ||
          arguments[1] != null ||
          arguments[2] != null) {
        category = arguments[0];
        state = arguments[1];
        rating = arguments[2];

        context.read<ServicesFilterCubit>().getServices(
          pageNo: pageNo,
          state: state,
          rating: rating,
          categoryId: category,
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
        if (pageNo < context.read<ServicesFilterCubit>().lastpage) {
          context.read<ServicesFilterCubit>().getMoreServices(
            pageNo: ++pageNo,
            state: state,
            rating: rating,
            categoryId: category,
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
      body: BlocBuilder<ServicesFilterCubit, ServicesFilterState>(
        builder: (context, state) {
          final cubit = BlocProvider.of<ServicesFilterCubit>(context);
          if (state is GetServicesFilterLoadingState) {
            return Center(child: CircularProgressIndicator());
          }
          if (state is GetServicesFilterFAilureState) {
            return Center(
              child: Text(state.message, style: AppTextStyles.styles16w600),
            );
          }
          if ((state as GetServicesFiltersuccesState).services.isEmpty) {
            return Center(
              child: Text(
                "No Services available Yet !!!",
                style: AppTextStyles.styles16w600,
              ),
            );
          }
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 15.0),
              InkWell(
                onTap: () {
                  //clear all services
                  cubit.clearAllServices();
                },
                child: Container(
                  height: 80.0,
                  margin: const EdgeInsets.symmetric(horizontal: 20.0),
                  padding: const EdgeInsets.all(10.0),
                  decoration: BoxDecoration(
                    color: AppColors.amberColor.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(20.0),
                    border: Border.all(width: 1.0, color: AppColors.amberColor),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Row(
                      children: [
                        Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [SvgPicture.asset(AppImages.info)],
                        ),
                        const SizedBox(width: 10.0),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              translateLang(context, "filteration"),
                              style: AppTextStyles.styles16w700.copyWith(
                                color: AppColors.amberColor,
                              ),
                            ),
                            InkWell(
                              onTap: () {
                                //clear all services
                                cubit.clearAllServices();
                              },
                              child: Text(
                                "clear all",
                                style: AppTextStyles.styles12w500.copyWith(
                                  color: AppColors.amberColor,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const Spacer(),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            InkWell(
                              onTap: () {},
                              child: SvgPicture.asset(AppImages.amberClose),
                            ),
                          ],
                        ),
                      ],
                    ),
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
                    border: Border.all(
                      color: AppColors.borderColor,
                      width: 1.0,
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15.0),
                    child: ListView.builder(
                      controller: _scrollController,
                      physics: BouncingScrollPhysics(),
                      //spacing: 15.0,
                      itemCount:
                          pageNo < cubit.lastpage
                              ? (state).services.length + 1
                              : (state).services.length,
                      itemBuilder: (context, index) {
                        if (index < state.services.length) {
                          return ServicesWidget(
                            onPressed: () {
                              Navigator.of(context).pushNamed(
                                AppPagesNames.SERVICES_DETAILS,
                                arguments: [state.services[index].id],
                              );
                            },
                            image: (state).services[index].logo ?? ' ',
                            //"assets/test/street.png",
                            serviceName: (state).services[index].businessName!,
                            address: (state).services[index].location!.address!,
                            timing:
                                "${(state).services[index].openingHours!.openAt} - ${(state).services[index].openingHours!.closeAt}",
                            rating:
                                (state).services[index].averageRating!
                                    .toString(),
                            isPartner:
                                (state).services[index].isPartner ?? false,
                          );
                        }
                        return Center(child: CircularProgressIndicator());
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
