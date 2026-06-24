import '../../../constants/app_colors.dart';
import '../../../constants/app_images_path.dart';
import '../../../constants/app_pages_names.dart';
import '../../../constants/text_styles.dart';
import '../../../core/functions/translate.dart';
import '../../../logic/cubit/lawyer/lawyer_cubit.dart';
import '../auth/login.dart';
import '../../widgets/auth/custom_elevated_btn.dart';
import '../../widgets/back_btn.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

class LawyerDetailsScreen extends StatefulWidget {
  const LawyerDetailsScreen({super.key});

  @override
  State<LawyerDetailsScreen> createState() => _LawyerDetailsScreenState();
}

class _LawyerDetailsScreenState extends State<LawyerDetailsScreen> {
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    // final width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: Stack(
        children: [
          CustomScrollView(
            slivers: [
              SliverAppBar(
                expandedHeight: height * 0.28,
                leading: SizedBox.shrink(),
                backgroundColor: AppColors.primaryColor,
                flexibleSpace: FlexibleSpaceBar(
                  background: Container(
                    height: height * 0.2,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage("assets/test/african.png"),
                        fit: BoxFit.cover,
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
                            margin: const EdgeInsets.symmetric(vertical: 4.0),
                            decoration: BoxDecoration(
                              color: AppColors.lightGrey,
                              borderRadius: BorderRadius.circular(2.0),
                            ),
                          ),
                        ),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Mohamed Alaa",
                                  style: AppTextStyles.styles18w700.copyWith(
                                    fontFamily: AppTextStyles.ibmArabic,
                                  ),
                                ),
                                const SizedBox(height: 10.0),
                                Text(
                                  "ID No: # 2346732235",
                                  style: AppTextStyles.styles17w400.copyWith(
                                    color: Color(0xFF1F2A37),
                                  ),
                                ),
                              ],
                            ),
                            const Spacer(),
                            Container(
                              padding: const EdgeInsets.all(10.0),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Color(0xFFF1F5F9),
                                border: Border.all(
                                  width: 1.0,
                                  color: Color(0xFFE2E8F0),
                                ),
                              ),
                              child: SvgPicture.asset(AppImages.blackHeart),
                            ),
                          ],
                        ),
                        //CustomPaint(painter: DottedLinePainter()),
                        DottedLineWidget(width: double.infinity),
                        //const SizedBox(height: 1.0,),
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
                                Text(
                                  "8342 Persond Rd.NewYork,Maine1244",
                                  style: AppTextStyles.styles16w400.copyWith(
                                    color: AppColors.black,
                                    fontFamily: AppTextStyles.ibmArabic,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 9.0),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                SvgPicture.asset(
                                  AppImages.blueStar,
                                  height: 20.0,
                                  width: 20.0,
                                ),
                                const SizedBox(width: 5.0),
                                Text(
                                  "4.8 (234)",
                                  style: AppTextStyles.styles16w400.copyWith(
                                    color: AppColors.black,
                                    fontFamily: AppTextStyles.ibmArabic,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        //CustomPaint(painter: DottedLinePainter()),
                        DottedLineWidget(width: double.infinity),
                        //const SizedBox(height: 1.0,),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                                    text: "+ 03",
                                    style: AppTextStyles.styles16w500.copyWith(
                                      color: AppColors.primaryColor,
                                    ),
                                    children: [
                                      TextSpan(
                                        text: " Yr",
                                        style: AppTextStyles.styles16w500
                                            .copyWith(
                                              color: AppColors.textColor,
                                            ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            Column(
                              children: [
                                Text(
                                  translateLang(context, "achievements"),
                                  style: AppTextStyles.styles18w700,
                                ),
                                const SizedBox(height: 10.0),
                                RichText(
                                  text: TextSpan(
                                    text: "+ 50",
                                    style: AppTextStyles.styles16w500.copyWith(
                                      color: AppColors.primaryColor,
                                    ),
                                    children: [
                                      TextSpan(
                                        text: " Cases",
                                        style: AppTextStyles.styles16w500
                                            .copyWith(
                                              color: AppColors.textColor,
                                            ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            Column(
                              children: [
                                Text(
                                  translateLang(context, "lawsuits"),
                                  style: AppTextStyles.styles18w700,
                                ),
                                const SizedBox(height: 10.0),
                                RichText(
                                  text: TextSpan(
                                    text: "+ 30",
                                    style: AppTextStyles.styles16w500.copyWith(
                                      color: AppColors.primaryColor,
                                    ),
                                    children: [
                                      TextSpan(
                                        text: " Clients",
                                        style: AppTextStyles.styles16w500
                                            .copyWith(
                                              color: AppColors.textColor,
                                            ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: 1.0),
                        Builder(
                          builder: (context) {
                            final cubit = context.read<LawyerCubit>();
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
                                      onTap: () {
                                        if (cubit.localActions[index].title
                                                .toLowerCase() ==
                                            "website") {
                                          _showAvailableSheet(context);
                                          _showUnavailableSheet(context);
                                        }
                                        if (cubit.localActions[index].title
                                                .toLowerCase() ==
                                            "share") {
                                          _showShareSheet(context);
                                        }
                                        if (cubit.localActions[index].title
                                                .toLowerCase() ==
                                            "messages") {
                                          Navigator.of(
                                            context,
                                          ).pushNamed(AppPagesNames.messages);
                                        }
                                      },
                                      //cubit.localActions[index].onPressed,
                                      child: Column(
                                        children: [
                                          SvgPicture.asset(
                                            cubit.localActions[index].icon,
                                          ),
                                          const SizedBox(height: 5.0),
                                          Text(
                                            cubit.localActions[index].title,
                                            style: AppTextStyles.styles14w500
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
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Text(
                              textAlign: TextAlign.left,
                              "About Us",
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
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                "users can assess which doctor best fits their needs. Additionally, ratings and feedback from previous,Additionally, ratings and feedback from ",
                                style: AppTextStyles.styles17w400.copyWith(
                                  color: Color(0xFF191D23),
                                ),
                              ),
                            ),
                          ],
                        ),

                        ShowMoreLessWidget(
                          title: translateLang(context, "show_more"),
                          onPressed: () {},
                          image: AppImages.belowArrow,
                        ),
                        // TextButton.icon(
                        //   iconAlignment: IconAlignment.end,
                        //   onPressed: () {
                        //     //changeTextAppearance();
                        //   },
                        //   label: Align(
                        //     alignment: Alignment.centerLeft,
                        //     child: Text(
                        //       translateLang(context, "show_more"),
                        //       style: AppTextStyles.styles16w400.copyWith(
                        //         color: AppColors.primaryColor,
                        //       ),
                        //     ),
                        //   ),
                        //   icon: SvgPicture.asset(AppImages.belowArrow),
                        // ),
                        Text(
                          translateLang(context, "review"),
                          style: AppTextStyles.styles18w700,
                        ),
                        Container(
                          margin: const EdgeInsets.only(bottom: 10.0),
                          padding: const EdgeInsets.all(15.0),
                          decoration: BoxDecoration(
                            border: Border.all(
                              width: 1.0,
                              color: AppColors.lightGrey,
                            ),
                            borderRadius: BorderRadius.all(
                              Radius.circular(16.0),
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Image.asset(
                                    "assets/test/Avatar.png",
                                    height: 60.0,
                                    width: 60.0,
                                    fit: BoxFit.cover,
                                  ),
                                  const SizedBox(width: 15.0),
                                  Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      const SizedBox(height: 10.0),
                                      Text(
                                        "Samantha Payne",
                                        style: AppTextStyles.styles16w600,
                                      ),
                                      const SizedBox(height: 10.0),
                                      Row(
                                        children: [
                                          ...List.generate(
                                            4,
                                            (index) => SvgPicture.asset(
                                              AppImages.vector,
                                              height: 20.0,
                                              width: 20.0,
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                          SvgPicture.asset(
                                            AppImages.halfVector,
                                            height: 20.0,
                                            width: 20.0,
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 5.0),
                                    ],
                                  ),
                                ],
                              ),
                              Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      maxLines: 4,
                                      overflow: TextOverflow.ellipsis,
                                      "Lorem ipsum dolor sit amet, consectetur adipiscing elit ut aliquam, purus sit amet luctus venenatis, lectus magna fringilla urna, porttitor rhoncus dolor purus non enim praesent elementum facilisis leo, vel",
                                      style: AppTextStyles.styles16w500,
                                    ),
                                  ),
                                ],
                              ),

                              // TextButton.icon(
                              //   iconAlignment: IconAlignment.end,
                              //   style: ButtonStyle(alignment: Alignment.bottomLeft),
                              //   onPressed: () {
                              //     //changeTextAppearance();
                              //   },
                              //   label: Text(
                              //     translateLang(context, "show_more"),
                              //     style: AppTextStyles.styles16w500.copyWith(
                              //       color: AppColors.primaryColor,
                              //     ),
                              //   ),
                              //   icon: SvgPicture.asset(AppImages.belowArrow),
                              // ),
                              ShowMoreLessWidget(
                                title: translateLang(context, "show_more"),
                                onPressed: () {},
                                image: AppImages.belowArrow,
                              ),
                              Text(
                                "23 Nov 2021",
                                style: AppTextStyles.styles14w500,
                              ),
                            ],
                          ),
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
        ],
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

void _showAvailableSheet(context) {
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
                      // Navigator.of(
                      //   context,
                      // ).pushNamed(AppPagesNames.FILTERATION);
                    },
                    height: 50.0,
                    background: AppColors.primaryColor,
                    text: translateLang(context, "confirm"),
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
            SvgPicture.asset(image),
          ],
        ),
      ),
    );
  }
}
