import 'package:ezzalarab/data/models/jobs/job_applicants.dart';
import 'package:ezzalarab/data/providers/jobs/details_of_job.dart';
import 'package:ezzalarab/data/repositories/jobs/details_of_job.dart';
import 'package:ezzalarab/logic/cubit/jobs/details_of_job/details_of_job_cubit.dart';

import 'package:ezzalarab/logic/cubit/switch_business/switch_business_cubit.dart';
import 'package:ezzalarab/presentation/screens/Business/home/home_business_screen.dart';
import 'package:ezzalarab/presentation/screens/Business/job/Candidate_Detaile_Screen.dart';
import 'package:ezzalarab/presentation/screens/Business/job/add_new_job_screen.dart';
import 'package:ezzalarab/presentation/screens/Business/job/job_business_detailes_screen.dart';
import 'package:ezzalarab/presentation/screens/Business/home/personal_business_screen.dart';
import 'package:ezzalarab/presentation/screens/Business/job/widget/edit_job.dart';
import 'package:ezzalarab/presentation/screens/Business/profile/edit_business_profile.dart';
import 'package:ezzalarab/presentation/screens/Business/profile/verfication_screen.dart';
import 'package:ezzalarab/presentation/screens/Business/profile/widget/checkout_screen.dart';
import 'package:ezzalarab/presentation/screens/internet_connection.dart';
import 'package:ezzalarab/presentation/screens/list_bussiness/list_own_business.dart';
import 'package:ezzalarab/presentation/screens/add_business.dart';
import 'constants/app_pages_names.dart';
import 'core/classes/dependency_injection.dart';
import 'logic/cubit/applied_jobs/applied_jobs_cubit.dart';
import 'logic/cubit/auth/forget_password/forget_password_cubit.dart';
import 'logic/cubit/auth/reset_password/reset_password_cubit.dart';
import 'logic/cubit/auth/verify_otp/verify_otp_cubit.dart';
import 'logic/cubit/edit_profile/edit_profile_cubit.dart';
import 'logic/cubit/filteration/filteration_cubit.dart';
import 'logic/cubit/help_feedback/help_and_feed_back_cubit.dart';
import 'logic/cubit/home_pages/favorite/favorite_cubit.dart';
import 'logic/cubit/home_pages/home/home_cubit.dart';
import 'logic/cubit/home_pages/home_page/homepage_cubit.dart';
import 'logic/cubit/home_pages/jobs/jobs_cubit.dart';
import 'logic/cubit/home_pages/profile/profile_cubit.dart';
import 'logic/cubit/lawyer/lawyer_cubit.dart';
import 'logic/cubit/list_business/list_business_cubit.dart';
import 'logic/cubit/auth/login/login_cubit.dart';
import 'logic/cubit/messages/messages_cubit.dart';
import 'logic/cubit/notifications/notifications_cubit.dart';
import 'logic/cubit/auth/register/register_cubit.dart';
import 'logic/cubit/services/services_cubit.dart';
import 'logic/cubit/settings/settings_cubit.dart';
import 'presentation/screens/auth/forget_password.dart';
import 'presentation/screens/auth/login.dart';
import 'presentation/screens/auth/reset_password.dart';
import 'presentation/screens/auth/signup.dart';
import 'presentation/screens/auth/verify_otp.dart';
import 'presentation/screens/services_filter.dart';
import 'presentation/screens/home_page/favorite.dart';
import 'presentation/screens/home_page/home.dart';
import 'presentation/screens/home_page/home_page.dart';
import 'presentation/screens/home_page/jobs/all_jobs_screen.dart';
import 'presentation/screens/home_page/jobs/applied_jobs.dart';
import 'presentation/screens/home_page/jobs/job_details.dart';
import 'presentation/screens/home_page/jobs/jobs.dart';
import 'presentation/screens/home_page/profile.dart';
import 'presentation/screens/lawyers/lawyer_details.dart';
import 'presentation/screens/lawyers/lawyers.dart';
import 'presentation/screens/messages.dart';
import 'presentation/screens/notifications.dart';
import 'presentation/screens/profile/edit_profile.dart';
import 'presentation/screens/profile/help_feedback.dart';
import 'presentation/screens/profile/language.dart';
import 'presentation/screens/profile/password_manager.dart';
import 'presentation/screens/profile/settings.dart';
import 'presentation/screens/services/services_details.dart';
import 'presentation/screens/services/services.dart';
import 'presentation/screens/services/review_screen.dart';
import 'presentation/screens/services_location.dart';
import 'presentation/screens/splash_screen.dart';
import 'presentation/screens/logo_splash_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AppRouter {
  static Route? routeTo(RouteSettings settings) {
    switch (settings.name) {
      case AppPagesNames.INITIAL:
        return CupertinoPageRoute(
          builder: (_) => const LogoSplashScreen(),
          // builder: (_) => const ReviewScreen(),
          settings: settings,
        );

      case AppPagesNames.SPLASH:
        return _fadeRoute(const SplashScreen(), settings);

      case AppPagesNames.LOGIN:
        return CupertinoPageRoute(
          builder:
              (_) => BlocProvider(
                create: (context) => locator<LoginCubit>(),
                child: const LogInScreen(),
              ),
          settings: settings,
        );

      case AppPagesNames.INTERNET_CONNECTION:
        return CupertinoPageRoute(
          builder: (_) => const InternetConnectionScreen(),
          settings: settings,
        );

      case AppPagesNames.SIGNUP:
        return CupertinoPageRoute(
          builder:
              (_) => MultiBlocProvider(
                providers: [
                  BlocProvider(create: (context) => locator<RegisterCubit>()),
                  BlocProvider(create: (context) => locator<LoginCubit>()),
                ],
                child: const SignUpScreen(),
              ),
          settings: settings,
        );
      case AppPagesNames.HOMEPAGE:
        return _fadeRoute(
          BlocProvider(
            create: (context) => locator<HomepageCubit>(),
            child: const HomePage(),
          ),
          settings,
        );

      case AppPagesNames.HOME:
        return CupertinoPageRoute(
          builder:
              (_) => MultiBlocProvider(
                providers: [
                  BlocProvider<ServicesCubit>(
                    create: (context) => locator<ServicesCubit>(),
                  ),
                  BlocProvider<HomeCubit>(
                    create: (context) => locator<HomeCubit>(),
                  ),
                ],
                child: Builder(
                  builder: (context) {
                    return const HomeScreen();
                  },
                ),
              ),
          settings: settings,
        );
      case AppPagesNames.FORGETPASSWORD:
        return CupertinoPageRoute(
          builder:
              (_) => BlocProvider(
                create: (context) => locator<ForgetPasswordCubit>(),
                child: const ForgotPasswordScreen(),
              ),
          settings: settings,
        );
      case AppPagesNames.RESETPASSWORD:
        return CupertinoPageRoute(
          builder:
              (_) => BlocProvider(
                create: (_) => locator<ResetPasswordCubit>(),
                child: const ResetPasswordScreen(),
              ),
          settings: settings,
        );
      case AppPagesNames.VERIFYOTP:
        return CupertinoPageRoute(
          builder:
              (_) => MultiBlocProvider(
                providers: [
                  BlocProvider<VerifyOtpCubit>(
                    create: (_) => locator<VerifyOtpCubit>(),
                  ),
                  BlocProvider<ForgetPasswordCubit>(
                    create: (_) => locator<ForgetPasswordCubit>(),
                  ),
                ],
                child: const VerifyOtpScreen(),
              ),
          settings: settings,
        );
      case AppPagesNames.FAVORITE:
        return CupertinoPageRoute(
          builder:
              (_) => BlocProvider(
                create: (context) => locator<FavoriteCubit>(),
                child: const FavoriteScreen(),
              ),
          settings: settings,
        );

      case AppPagesNames.JOBS:
        return CupertinoPageRoute(
          builder:
              (_) => BlocProvider(
                create: (context) => locator<JobsCubit>(),
                child: const JobsScreen(),
              ),
          settings: settings,
        );

      case AppPagesNames.PROFILE:
        return CupertinoPageRoute(
          builder:
              (_) => BlocProvider<ProfileCubit>(
                create: (context) => locator<ProfileCubit>(),
                child: const ProfileScreen(),
              ),
          settings: settings,
        );

      case AppPagesNames.services_location:
        return CupertinoPageRoute(
          builder:
              (_) => BlocProvider(
                create: (context) => locator<ServicesCubit>(),
                child: const ServicesLocationScreen(),
              ),
          settings: settings,
        );

      case AppPagesNames.LISTBUSINESS:
        return CupertinoPageRoute(
          builder:
              (_) => BlocProvider(
                create: (context) => locator<ListBusinessCubit>(),
                child: const ListBusinessScreen(),
              ),
          settings: settings,
        );

      case AppPagesNames.personalBusiness:
        return CupertinoPageRoute(
          builder:
              (_) => BlocProvider(
                create: (context) => locator<SwitchBusinessCubit>(),
                child: const PersonalBusinessScreen(),
              ),
          settings: settings,
        );

      case AppPagesNames.NOTIFICATIONS:
        return CupertinoPageRoute(
          builder:
              (_) => BlocProvider(
                create: (context) => locator<NotificationsCubit>(),
                child: const NotificationsScreen(),
              ),
          settings: settings,
        );
      case AppPagesNames.FILTERATION:
        return CupertinoPageRoute(
          builder:
              (_) => BlocProvider(
                create: (context) => locator<ServicesFilterCubit>(),
                child: const ServicesFilterScreen(),
              ),
          settings: settings,
        );

      case AppPagesNames.SERVICES:
        return CupertinoPageRoute(
          builder:
              (_) => BlocProvider(
                create: (context) => locator<ServicesCubit>(),
                child: const ServicesScreen(),
              ),
          settings: settings,
        );

      case AppPagesNames.SERVICES_DETAILS:
        final result = settings.arguments as List;
        int serviceId = result[0];
        return CupertinoPageRoute(
          builder:
              (_) => MultiBlocProvider(
                providers: [
                  BlocProvider<ServicesCubit>(
                    create: (context) => locator<ServicesCubit>(),
                  ),
                  BlocProvider<FavoriteCubit>(
                    create: (context) => locator<FavoriteCubit>(),
                  ),
                ],
                child: ServicesDetailsScreen(serviceId: serviceId),
              ),
          settings: settings,
        );

      case AppPagesNames.LAWYERS:
        return CupertinoPageRoute(
          builder: (_) => const LawyersScreen(),
          settings: settings,
        );

      case AppPagesNames.LAWYERS_DETAILS:
        return CupertinoPageRoute(
          builder:
              (_) => BlocProvider(
                create: (context) => LawyerCubit(),
                child: const LawyerDetailsScreen(),
              ),
          settings: settings,
        );

      case AppPagesNames.messages:
        return CupertinoPageRoute(
          builder:
              (_) => BlocProvider(
                create: (context) => MessagesCubit(),
                child: const MessagesScreen(),
              ),
          settings: settings,
        );

      case AppPagesNames.job_details:
        return CupertinoPageRoute(
          builder:
              (_) => BlocProvider(
                create: (context) => locator<JobsCubit>(),
                child: const JobDetailsScreen(),
              ),
          settings: settings,
        );

      case AppPagesNames.applied_jobs:
        return CupertinoPageRoute(
          builder:
              (_) => BlocProvider(
                create: (context) => locator<AppliedJobsCubit>(),
                child: const AppliedJobsScreen(),
              ),
          settings: settings,
        );
      case AppPagesNames.EDIT_PROFILE:
        return CupertinoPageRoute(
          builder:
              (_) => BlocProvider(
                create: (context) => locator<EditProfileCubit>(),
                child: const EditProfileScreen(),
              ),
          settings: settings,
        );

      case AppPagesNames.HELP_FEEDBACK:
        return CupertinoPageRoute(
          builder:
              (_) => BlocProvider(
                create: (context) => HelpAndFeedBackCubit(),
                child: const HelpAndFeedBackScreen(),
              ),
          settings: settings,
        );

      case AppPagesNames.LANGUAGE:
        return CupertinoPageRoute(
          builder: (_) => const LanguageScreen(),
          settings: settings,
        );

      case AppPagesNames.SETTINGS:
        return CupertinoPageRoute(
          builder:
              (_) => BlocProvider(
                create: (context) => locator<SettingsCubit>(),
                child: const SettingsScreen(),
              ),
          settings: settings,
        );
      case AppPagesNames.HOME_BUSINESS:
        return CupertinoPageRoute(
          builder: (_) => const HomeBusinessScreen(),
          settings: settings,
        );

      case AppPagesNames.PASSWORD_MANAGER:
        return CupertinoPageRoute(
          builder:
              (_) => BlocProvider(
                create: (context) => locator<SettingsCubit>(),
                child: const PasswordManagerScreen(),
              ),
          settings: settings,
        );

      case AppPagesNames.DETAILS_BUSINESS:
        final jobId = settings.arguments as int;

        return CupertinoPageRoute(
          builder:
              (_) => BlocProvider(
                create:
                    (_) => DetailsOfJobCubit(
                      detailsOfJobRepository: DetailsOfJobRepository(
                        detailsOfJobProvider: DetailsOfJobProvider(),
                      ),
                    )..getJobDetails(id: jobId),
                child: JobBusinessDetailesScreen(jobId: jobId),
              ),
        );

      case AppPagesNames.CANDIDATE_DETAILS:
        final applicant = settings.arguments as ApplicantItem?;

        return CupertinoPageRoute(
          builder:
              (_) => CandidateDetailsScreen(
                applicant: applicant ?? ApplicantItem(),
              ),
          settings: settings,
        );

      case AppPagesNames.ADD_NEW_JOB:
        return CupertinoPageRoute(
          builder: (_) => const AddNewJobScreen(),
          settings: settings,
        );

      case AppPagesNames.EDIT_BUSINESS_PROFILE:
        return CupertinoPageRoute(
          builder: (context) => const EditBusinessProfileScreen(),
          settings: settings,
        );

      case AppPagesNames.VERIFICATION:
        return CupertinoPageRoute(
          builder: (context) => const VerficationScreen(),
          settings: settings,
        );

      case AppPagesNames.CHECKOUT:
        return CupertinoPageRoute(
          builder:
              (context) => const CheckoutVerificationScreen(
                packageName: 'Freebie',
                price: '50',
                period: 'For 2 month',
              ),
          settings: settings,
        );

      case AppPagesNames.ADD_BUSINESS:
        return CupertinoPageRoute(
          builder: (context) => const AddBusinessScreen(),
          settings: settings,
        );

      case AppPagesNames.EDIT_JOB:
        return CupertinoPageRoute(
          builder: (context) => const EditJobScreen(),
          settings: settings,
        );

      case AppPagesNames.ALL_JOBS:
        return CupertinoPageRoute(
          builder:
              (_) => BlocProvider(
                create: (context) => locator<JobsCubit>(),
                child: const AllJobsScreen(),
              ),
          settings: settings,
        );

      case AppPagesNames.REVIEW:
        final args = settings.arguments as Map<String, dynamic>;
        return CupertinoPageRoute(
          builder:
              (_) => ReviewScreen(
                vendorId: args['vendorId'] as int,
                averageRating: args['averageRating'] as double,
                reviewCount: args['reviewCount'] as int,
              ),
          settings: settings,
        );
    }

    return null;
  }

  static PageRouteBuilder _fadeRoute(Widget page, RouteSettings settings) {
    return PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return FadeTransition(opacity: animation, child: child);
      },
      settings: settings,
      transitionDuration: const Duration(milliseconds: 600),
    );
  }
}
