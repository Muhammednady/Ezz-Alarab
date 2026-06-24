import 'package:ezzalarab/core/classes/dependency_injection.dart';
import 'package:ezzalarab/core/functions/show_toast.dart';
import 'package:ezzalarab/data/models/review_model.dart';
import 'package:ezzalarab/logic/cubit/reviews/reviews_cubit.dart';
import 'package:ezzalarab/presentation/widgets/custom_appbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_rating/flutter_rating.dart';
import 'package:toastification/toastification.dart';
import '../../../constants/app_colors.dart';
import '../../../constants/text_styles.dart';
import '../../../core/functions/translate.dart';
import '../../widgets/auth/custom_elevated_btn.dart';
import 'package:intl/intl.dart';

class ReviewScreen extends StatefulWidget {
  final int vendorId;
  final double averageRating;
  final int reviewCount;

  const ReviewScreen({
    super.key,
    required this.vendorId,
    required this.averageRating,
    required this.reviewCount,
  });

  @override
  State<ReviewScreen> createState() => _ReviewScreenState();
}

class _ReviewScreenState extends State<ReviewScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  late ReviewsCubit _reviewsCubit;

  // Track expanded reviews
  Set<int> expandedReviews = {};

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _reviewsCubit = locator<ReviewsCubit>();

    // Load initial reviews (Popular) بعد بناء الـ widget
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _reviewsCubit.getReviews(vendorId: widget.vendorId.toString(), isMine: 0);
    });

    // Listen to tab changes
    _tabController.addListener(() {
      if (!_tabController.indexIsChanging) {
        _onTabChanged(_tabController.index);
      }
    });
  }

  void _onTabChanged(int index) {
    setState(() {
      expandedReviews.clear(); // Reset expanded reviews when changing tabs
    });

    switch (index) {
      case 0: // Popular
        _reviewsCubit.getReviews(
          vendorId: widget.vendorId.toString(),
          isMine: 0,
        );
        break;
      case 1: // Latest
        _reviewsCubit.getReviews(
          vendorId: widget.vendorId.toString(),
          isMine: 0,
        );
        break;
      case 2: // My Review
        _reviewsCubit.getReviews(
          vendorId: widget.vendorId.toString(),
          isMine: 1,
        );
        break;
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _reviewsCubit,
      child: Scaffold(
        backgroundColor: AppColors.backgroundColor,
        appBar: FixedLeadingAppBar(),
        body: NestedScrollView(
          headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
            return [
              // Header Section
              SliverToBoxAdapter(
                child: Column(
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
                                translateLang(context, "review"),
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
                  ],
                ),
              ),

              // White Container with Rating Summary
              SliverToBoxAdapter(
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.only(top: 20.0),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(30.0),
                      topRight: Radius.circular(30.0),
                    ),
                  ),
                  child: Column(
                    children: [
                      // Rating Summary Section
                      Container(
                        margin: const EdgeInsets.symmetric(horizontal: 16.0),
                        padding: const EdgeInsets.all(20.0),
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.circular(16.0),
                        ),
                        child: Column(
                          children: [
                            // Star Rating Display
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: List.generate(
                                5,
                                (index) => Icon(
                                  index < widget.averageRating.floor()
                                      ? Icons.star
                                      : (index < widget.averageRating
                                          ? Icons.star_half
                                          : Icons.star_border),
                                  color: Color(0xFFFBBC05),
                                  size: 32.0,
                                ),
                              ),
                            ),
                            const SizedBox(height: 8.0),

                            // Rating Number
                            Text(
                              widget.averageRating.toStringAsFixed(1),
                              style: AppTextStyles.styles18w700.copyWith(
                                color: AppColors.black,
                              ),
                            ),
                            const SizedBox(height: 4.0),

                            // Total Reviews
                            BlocBuilder<ReviewsCubit, ReviewsState>(
                              builder: (context, state) {
                                if (state is GetReviewsSuccessState) {
                                  
                                  return Text(
                                    "${state.reviewResponse.review!.items!.length} ${translateLang(context, "review")}",
                                    style: AppTextStyles.styles14w400.copyWith(
                                      color: AppColors.textColor,
                                    ),
                                  );
                                }
                                return SizedBox.shrink();
                              },
                            ),
                          ],
                        ),
                      ),

                      // Tabs Section
                      Container(
                        margin: const EdgeInsets.symmetric(horizontal: 16.0),
                        child: TabBar(
                          controller: _tabController,
                          indicatorColor: AppColors.primaryColor,
                          indicatorSize: TabBarIndicatorSize.tab,
                          labelColor: AppColors.primaryColor,
                          unselectedLabelColor: AppColors.textColor,
                          labelStyle: AppTextStyles.styles16w700,
                          unselectedLabelStyle: AppTextStyles.styles15w600,
                          dividerColor: Colors.transparent,
                          tabs: [
                            Tab(text: translateLang(context, "popular")),
                            Tab(text: translateLang(context, "latest")),
                            Tab(text: translateLang(context, "my_review")),
                          ],
                        ),
                      ),

                      const SizedBox(height: 16.0),
                    ],
                  ),
                ),
              ),
            ];
          },
          body: Container(
            color: AppColors.white,
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildReviewsList(sortByPopular: true),
                _buildReviewsList(sortByLatest: true),
                _buildReviewsList(isMyReview: true),
              ],
            ),
          ),
        ),

        // Add Review Button
        bottomNavigationBar: Container(
          padding: const EdgeInsets.all(16.0),
          decoration: BoxDecoration(
            color: AppColors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10.0,
                offset: const Offset(0, -5),
              ),
            ],
          ),
          child: CustomElevatedButton(
            text: translateLang(context, "add_review"),
            fun: () async {
              await _addReview(
                context,
                vendorId: widget.vendorId,
                onSuccess: () {
                  Future.delayed(Duration(milliseconds: 2000), () {
                    _onTabChanged(_tabController.index);
                  });
                },
              );
            },
            background: AppColors.primaryColor,
          ),
        ),
      ),
    );
  }

  Widget _buildReviewsList({
    bool sortByPopular = false,
    bool sortByLatest = false,
    bool isMyReview = false,
  }) {
    return BlocBuilder<ReviewsCubit, ReviewsState>(
      builder: (context, state) {
        if (state is GetReviewsLoadingState) {
          return Center(
            child: CircularProgressIndicator(color: AppColors.primaryColor),
          );
        }

        if (state is GetReviewsFailureState) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.error_outline,
                  size: 64,
                  color: AppColors.textColor.withOpacity(0.5),
                ),
                const SizedBox(height: 16),
                Text(
                  state.error,
                  style: AppTextStyles.styles14w400.copyWith(
                    color: AppColors.textColor,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () {
                    _onTabChanged(_tabController.index);
                  },
                  child: Text(translateLang(context, "retry")),
                ),
              ],
            ),
          );
        }

        if (state is GetReviewsSuccessState) {
          final reviews = state.reviewResponse.review?.items ?? [];

          if (reviews.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.rate_review_outlined,
                    size: 64,
                    color: AppColors.textColor.withOpacity(0.5),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    translateLang(context, "no_reviews_yet"),
                    style: AppTextStyles.styles16w600.copyWith(
                      color: AppColors.textColor,
                    ),
                  ),
                ],
              ),
            );
          }

          // Sort reviews based on tab
          List<ReviewItem> sortedReviews = List.from(reviews);

          if (sortByLatest) {
            sortedReviews.sort((a, b) {
              if (a.createdAt == null || b.createdAt == null) return 0;
              return b.createdAt!.compareTo(a.createdAt!);
            });
          } else if (sortByPopular) {
            sortedReviews.sort((a, b) {
              if (a.rating == null || b.rating == null) return 0;
              return b.rating!.compareTo(a.rating!);
            });
          }

          return ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            itemCount: sortedReviews.length,
            separatorBuilder: (context, index) => const SizedBox(height: 12.0),
            itemBuilder: (context, index) {
              final review = sortedReviews[index];
              return _buildReviewCard(review);
            },
          );
        }

        return const SizedBox.shrink();
      },
    );
  }

  Widget _buildReviewCard(ReviewItem review) {
    final bool isExpanded = expandedReviews.contains(review.id);
    final String reviewText =
        review.review ?? translateLang(context, "no_comment");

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
                    review.user?.avatar != null &&
                            review.user!.avatar!.isNotEmpty
                        ? NetworkImage(review.user!.avatar!)
                        : null,
                child:
                    review.user?.avatar == null || review.user!.avatar!.isEmpty
                        ? Text(
                          review.user?.name?.isNotEmpty == true
                              ? review.user!.name![0].toUpperCase()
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
                      review.user?.name ?? translateLang(context, "anonymous"),
                      style: AppTextStyles.styles16w600.copyWith(
                        color: AppColors.black,
                      ),
                    ),
                    const SizedBox(height: 4.0),
                    Row(
                      children: List.generate(
                        5,
                        (starIndex) => Icon(
                          starIndex < (review.rating?.floor() ?? 0)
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
                        expandedReviews.remove(review.id);
                      } else {
                        expandedReviews.add(review.id!);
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
              Text(
                _formatDate(review.createdAt),
                style: AppTextStyles.styles12w500.copyWith(
                  color: AppColors.textColor.withOpacity(0.6),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  String _formatDate(String? dateString) {
    if (dateString == null) return '';

    try {
      final DateTime date = DateTime.parse(dateString);
      final DateFormat formatter = DateFormat('dd MMM yyyy');
      return formatter.format(date);
    } catch (e) {
      return dateString;
    }
  }
}

Future<void> _addReview(
  BuildContext context, {
  required int vendorId,
  required VoidCallback onSuccess,
}) async {
  await showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    isDismissible: true,
    enableDrag: true,
    builder: (context) {
      final reviewController = TextEditingController();
      double currentRating = 0.0;

      return BlocProvider<ReviewsCubit>(
        create: (context) => locator<ReviewsCubit>(),
        child: StatefulBuilder(
          builder: (builderContext, setModalState) {
            return BlocConsumer<ReviewsCubit, ReviewsState>(
              listener: (context, state) {
                if (state is AddReviewSuccessState) {
                  showToast(
                    context,
                    title: "",
                    desc: state.message,
                    type: ToastificationType.success,
                  );
                  Navigator.of(context).pop();
                  onSuccess();
                }

                if (state is AddReviewFailureState) {
                  showToast(
                    context,
                    title: "",
                    desc: state.error,
                    type: ToastificationType.error,
                  );
                }
              },
              builder: (context, state) {
                if (state.rating != null) {
                  currentRating = state.rating!;
                }

                return Container(
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(24.0),
                      topRight: Radius.circular(24.0),
                    ),
                  ),
                  padding: EdgeInsets.only(
                    bottom: MediaQuery.of(context).viewInsets.bottom,
                  ),
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Handle bar
                          Center(
                            child: Container(
                              height: 4.0,
                              width: 40.0,
                              margin: const EdgeInsets.only(bottom: 20.0),
                              decoration: BoxDecoration(
                                color: AppColors.lightGrey,
                                borderRadius: BorderRadius.circular(2.0),
                              ),
                            ),
                          ),

                          // Header with close button
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                translateLang(context, "add_review"),
                                style: AppTextStyles.styles18w700.copyWith(
                                  fontFamily: AppTextStyles.ibmArabic,
                                ),
                              ),
                              IconButton(
                                onPressed: () => Navigator.pop(context),
                                icon: Icon(
                                  Icons.close,
                                  color: AppColors.textColor,
                                ),
                                padding: EdgeInsets.zero,
                                constraints: BoxConstraints(),
                              ),
                            ],
                          ),

                          const SizedBox(height: 20.0),

                          // Rating label
                          Text(
                            "${translateLang(context, "rating")} ($currentRating/5)",
                            style: AppTextStyles.styles14w700.copyWith(
                              color: AppColors.textColor,
                            ),
                          ),

                          const SizedBox(height: 12.0),

                          // Star Rating
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              StarRating(
                                mainAxisAlignment: MainAxisAlignment.start,
                                size: 40.0,
                                rating: currentRating,
                                allowHalfRating: true,
                                onRatingChanged: (rating) {
                                  setModalState(() {
                                    currentRating = rating;
                                  });
                                  context.read<ReviewsCubit>().onRatingChanged(
                                    rating,
                                  );
                                },
                              ),
                            ],
                          ),

                          const SizedBox(height: 24.0),

                          // Review label
                          Text(
                            translateLang(context, "review"),
                            style: AppTextStyles.styles14w700.copyWith(
                              color: AppColors.textColor,
                            ),
                          ),

                          const SizedBox(height: 12.0),

                          // Review TextField
                          TextField(
                            key: ValueKey('review_text_field'),
                            controller: reviewController,
                            style: AppTextStyles.styles16w500,
                            maxLines: 5,
                            textInputAction: TextInputAction.newline,
                            decoration: InputDecoration(
                              hintText: translateLang(context, "yr_message"),
                              hintStyle: AppTextStyles.styles14w400.copyWith(
                                color: AppColors.textColor.withOpacity(0.5),
                              ),
                              filled: true,
                              fillColor: AppColors.backgroundColor,
                              contentPadding: const EdgeInsets.all(16.0),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12.0),
                                borderSide: BorderSide(
                                  color: AppColors.borderColor,
                                  width: 1.0,
                                ),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12.0),
                                borderSide: BorderSide(
                                  color: AppColors.borderColor,
                                  width: 1.0,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12.0),
                                borderSide: BorderSide(
                                  color: AppColors.primaryColor,
                                  width: 1.5,
                                ),
                              ),
                            ),
                          ),

                          const SizedBox(height: 24.0),

                          // Action Buttons
                          Row(
                            children: [
                              Expanded(
                                child:
                                    state is AddReviewLoadingState
                                        ? Container(
                                          height: 50.0,
                                          decoration: BoxDecoration(
                                            color: AppColors.primaryColor,
                                            borderRadius: BorderRadius.circular(
                                              12.0,
                                            ),
                                          ),
                                          child: Center(
                                            child: SizedBox(
                                              height: 24.0,
                                              width: 24.0,
                                              child: CircularProgressIndicator(
                                                color: AppColors.white,
                                                strokeWidth: 2.5,
                                              ),
                                            ),
                                          ),
                                        )
                                        : CustomElevatedButton(
                                          fun: () {
                                            if (reviewController.text
                                                .trim()
                                                .isEmpty) {
                                              showToast(
                                                context,
                                                title: "",
                                                desc: translateLang(
                                                  context,
                                                  "field_required",
                                                ),
                                                type:
                                                    ToastificationType.warning,
                                              );
                                              return;
                                            }

                                            context
                                                .read<ReviewsCubit>()
                                                .addReview(
                                                  id: vendorId,
                                                  rating: currentRating,
                                                  name:
                                                      reviewController.text
                                                          .trim(),
                                                );
                                          },
                                          height: 50.0,
                                          background: AppColors.primaryColor,
                                          radius: 12.0,
                                          text: translateLang(context, "post"),
                                        ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 10.0),
                        ],
                      ),
                    ),
                  ),
                );
              },
            );
          },
        ),
      );
    },
  );
}
