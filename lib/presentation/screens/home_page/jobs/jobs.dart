import '../../../../constants/app_colors.dart';
import '../../../../constants/app_images_path.dart';
import '../../../../constants/app_pages_names.dart';
import '../../../../constants/text_styles.dart';
import '../../../../core/classes/cache_helper.dart';
import '../../../../core/functions/translate.dart';
import '../../../../logic/cubit/edit_profile/edit_profile_cubit.dart';
import '../../../../logic/cubit/home_pages/jobs/jobs_cubit.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import '../../Business/job/widget/job_widget.dart';

class JobsScreen extends StatefulWidget {
  const JobsScreen({super.key});

  @override
  State<JobsScreen> createState() => _JobsScreenState();
}

class _JobsScreenState extends State<JobsScreen> {
  int pageNo = 1;
  final TextEditingController _searchCntroller = TextEditingController();
  final _scrollController = ScrollController();
  @override
  void initState() {
    super.initState();
    context.read<JobsCubit>().getJobs(pageNo: 1, perPage: 10);
    _getMoreJobs();
  }

  _getMoreJobs() {
    _scrollController.addListener(() {
      if (_scrollController.offset >=
          _scrollController.position.maxScrollExtent - 200) {
        if (pageNo < context.read<JobsCubit>().lastpage) {
          context.read<JobsCubit>().getMoreJobs(pageNo: ++pageNo, perPage: 10);
        }
      }
    });
  }

  @override
  void dispose() {
    _searchCntroller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return Scaffold(
      body: CustomScrollView(
        controller: _scrollController,
        slivers: [
          SliverAppBar(
            expandedHeight: height * 0.13,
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
                                Navigator.of(
                                  context,
                                ).pushNamed(AppPagesNames.EDIT_PROFILE);
                              },
                              child:  CircleAvatar(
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
                                  children: [
                                    const SizedBox(height: 20.0),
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
                                                      .styles16w500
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

                            // IconButton(
                            //   icon: Image.asset(AppImages.switch_user),
                            //   onPressed: () {
                            //     _showSwitchBusiness(
                            //       context,
                            //       1,
                            //       context.read<HomepageCubit>(),
                            //     );
                            //   },
                            // ),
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
                    ],
                  ),
                ),
              ),
            ),
          ),
          SliverList(
                delegate: SliverChildListDelegate.fixed([
                  Container(
                    width: double.infinity,
                    //height: height * 0.2,
                    color: AppColors.primaryColor,
                    child: Container(
                      width: double.infinity,
                      //height: height * 0.2,
                      margin: const EdgeInsets.only(top: 10.0),
                      padding: const EdgeInsets.all(15.0),
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.only(
                          topRight: Radius.circular(16.0),
                          topLeft: Radius.circular(16.0),
                        ),
                      ),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Container(
                                  padding: const EdgeInsets.all(10.0),
                                  decoration: BoxDecoration(
                                    //color:Color(0xFFF1F5F9),
                                    color: AppColors.receiverColor,
                                    borderRadius: BorderRadius.horizontal(
                                      left: Radius.circular(16.0),
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceEvenly,
                                    children: [
                                      SvgPicture.asset(AppImages.briefCase),
                                      const SizedBox(width: 5.0),
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Text(
                                            translateLang(context, "job_type"),
                                            style: TextStyle(
                                              fontSize: 12.0,
                                              fontWeight: FontWeight.w700,
                                              color: AppColors.primaryColor,
                                            ),
                                          ),
                                          const SizedBox(height: 10.0),
                                          Text(
                                            '${translateLang(context, "full")} / ${translateLang(context, "part_time")}',
                                            style: TextStyle(
                                              fontSize: 12.0,
                                              fontWeight: FontWeight.w500,
                                              color: AppColors.heavyGrey,
                                            ),
                                          ),
                                        ],
                                      ),
                                      const Spacer(),
                                      Icon(
                                        Icons.arrow_forward_ios_outlined,
                                        color: AppColors.hintColor,
                                        size: 20.0,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              const SizedBox(width: 1.0),
                              Expanded(
                                child: Container(
                                  padding: const EdgeInsets.all(10.0),
                                  decoration: BoxDecoration(
                                    //color:Color(0xFFF1F5F9),
                                    color: AppColors.receiverColor,
                                    borderRadius: BorderRadius.horizontal(
                                      right: Radius.circular(16.0),
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceEvenly,
                                    children: [
                                      SvgPicture.asset(
                                        "assets/svg/marker-location.svg",
                                      ),
                                      const SizedBox(width: 5.0),
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Text(
                                            translateLang(context, "location"),
                                            style: TextStyle(
                                              fontSize: 12.0,
                                              fontWeight: FontWeight.w700,
                                              color: AppColors.primaryColor,
                                            ),
                                          ),
                                          const SizedBox(height: 10.0),
                                          Text(
                                            '${translateLang(context, "remote")} / ${translateLang(context, "on_site")}',
                                            style: TextStyle(
                                              fontSize: 12.0,
                                              fontWeight: FontWeight.w500,
                                              color: AppColors.heavyGrey,
                                            ),
                                          ),
                                        ],
                                      ),
                                      const Spacer(),
                                      Icon(
                                        Icons.arrow_forward_ios_outlined,
                                        color: AppColors.hintColor,
                                        size: 20.0,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16.0),
                          SearchBar(
                            controller: _searchCntroller,
                            backgroundColor: WidgetStateProperty.all<Color>(
                              AppColors.receiverColor,
                            ),
                            hintStyle: WidgetStateProperty.all<TextStyle>(
                              AppTextStyles.styles14w500.copyWith(
                                color: AppColors.hintColor,
                              ),
                            ),
                            shape: WidgetStatePropertyAll(
                              RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12.0),
                                // side: BorderSide(color: AppColors.borderColor, width: 1.0),
                              ),
                            ),
                            onSubmitted:
                                (value) =>
                                    context.read<JobsCubit>().searchJobs(value),
                            onChanged: (value) {
                              if (value.isEmpty) {
                                context.read<JobsCubit>().getJobs(
                                  pageNo: 1,
                                  perPage: 5,
                                );
                                //_getMoreJobs();
                              }
                            },
                            elevation: WidgetStateProperty.all<double>(0.0),
                            trailing: [
                              Container(
                                decoration: BoxDecoration(
                                  color: AppColors.primaryColor,
                                  borderRadius: BorderRadius.circular(12.0),
                                ),
                                child: IconButton(
                                  icon: SvgPicture.asset(
                                    AppImages.searchSVG,
                                    height: 30.0,
                                    width: 30.0,
                                  ),
                                  onPressed: () {
                                    // Handle search button press
                                    context.read<JobsCubit>().searchJobs(
                                      _searchCntroller.text,
                                    );
                                  },
                                ),
                              ),
                            ],
                            hintText: translateLang(context, "search"),
                          ),
                          SizedBox(height: 16.0),
                          ElevatedButton.icon(
                            style: ElevatedButton.styleFrom(
                              maximumSize: Size(double.infinity, 60.0),
                              minimumSize: Size(double.infinity, 60.0),
                              backgroundColor: AppColors.primaryColor,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10.0),
                              ),
                            ),
                            onPressed: () {
                              context.read<JobsCubit>().searchJobs(
                                _searchCntroller.text,
                              );
                            },

                            label: Text(
                              translateLang(context, "search_job"),
                              style: AppTextStyles.styles16w700.copyWith(
                                color: AppColors.white,
                              ),
                            ),
                            icon: Icon(
                              Icons.search,
                              color: AppColors.white,
                              size: 24.0,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 5.0),

                  JobsHeaderWidget(
                    header: translateLang(context, "Suggested_Jobs"),
                    title: translateLang(context, "see_all"),
                    onPressed: () {
                      Navigator.of(context).pushNamed(AppPagesNames.ALL_JOBS);
                    },
                  ),
                  SizedBox(height: 22.0),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: BlocBuilder<JobsCubit, JobsState>(
                      builder: (context, state) {
                        if (state is GetJobsLoadingState) {
                          return Center(
                            child: CircularProgressIndicator(
                              color: AppColors.primaryColor,
                            ),
                          );
                        }
                        if (state is GetJobsSuccessState) {
                          return state.jobs.isEmpty
                              ? Center(
                                child: Text(
                                  translateLang(context, "no_jobs_available"),
                                  style: AppTextStyles.styles18w500.copyWith(
                                    color: AppColors.borderColor,
                                  ),
                                ),
                              )
                              : ListView.builder(
                                padding: EdgeInsets.zero,
                                physics: NeverScrollableScrollPhysics(),
                                shrinkWrap: true,
                                itemCount:
                                    pageNo < context.read<JobsCubit>().lastpage
                                        ? state.jobs.length + 1
                                        : state.jobs.length,
                                itemBuilder: (context, index) {
                                  if (index < state.jobs.length) {
                                    final job = state.jobs[index];
                                    return JobsWidget(
                                      onPressed: () {
                                        Navigator.pushNamed(
                                          context,
                                          AppPagesNames.job_details,
                                          arguments: job.id,
                                        );
                                      },
                                      key: UniqueKey(),
                                      image: job.logo ?? '',
                                      jobName: job.jobTitle ?? '',
                                      location: job.location ?? '',
                                      vendorName: job.vendorName ?? '',
                                      jobType: job.jobType ?? '',
                                      jobLocationType:
                                          job.jobLocationType ?? '',
                                    );
                                  }
                                  return Center(
                                    child: CircularProgressIndicator(
                                      color: AppColors.primaryColor,
                                    ),
                                  );
                                },
                              );
                        }
                        return SizedBox.shrink();
                      },
                    ),
                  ),
                  //SizedBox(height: 100,)
                ]),
              ),
        ],
      ),
    );
  }
}

class JobsHeaderWidget extends StatelessWidget {
  final String header;
  final String title;
  final double hPadding;
  final VoidCallback onPressed;
  const JobsHeaderWidget({
    super.key,
    this.hPadding = 20.0,
    required this.header,
    required this.title,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final isEnglish = CacheHelper.getLang() == 'en';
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
            style: TextButton.styleFrom(
              padding: EdgeInsets.zero,
              minimumSize: Size(0, 0),
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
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
