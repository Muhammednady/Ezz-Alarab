import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:ezzalarab/data/providers/language.dart';
import 'package:ezzalarab/data/providers/switch_business.dart';
import 'package:ezzalarab/data/repositories/langugae.dart';
import 'package:ezzalarab/data/repositories/switch_business.dart';
import 'package:ezzalarab/logic/cubit/switch_business/switch_business_cubit.dart';
import 'package:ezzalarab/main.dart';
import '../../data/providers/auth/forget_password.dart';
import '../../data/providers/auth/login.dart';
import '../../data/providers/auth/password_manager.dart';
import '../../data/providers/auth/reset_password.dart';
import '../../data/providers/auth/sign_up.dart';
import '../../data/providers/auth/verify_otp.dart';
import '../../data/providers/edit_profile.dart';
import '../../data/providers/home_page/favorites.dart';
import '../../data/providers/home_page/home.dart';
import '../../data/providers/jobs/applied_jobs.dart';
import '../../data/providers/jobs/jobs.dart';
import '../../data/providers/home_page/profile.dart';
import '../../data/providers/list_own_business.dart';
import '../../data/providers/reviews.dart';
import '../../data/providers/services.dart';
import '../../data/providers/services_filteration.dart';
import '../../data/repositories/auth/forget_password.dart';
import '../../data/repositories/auth/login.dart';
import '../../data/repositories/auth/password_manager.dart';
import '../../data/repositories/auth/reeset_password.dart';
import '../../data/repositories/auth/sign_up.dart';
import '../../data/repositories/auth/verify_otp.dart';
import '../../data/repositories/edit_profile.dart';
import '../../data/repositories/home_page/favorites.dart';
import '../../data/repositories/home_page/home.dart';
import '../../data/repositories/jobs/applied_jobs.dart';
import '../../data/repositories/jobs/jobs.dart';
import '../../data/repositories/home_page/profile.dart';
import '../../data/repositories/list_own_business.dart';
import '../../data/repositories/reviews.dart';
import '../../data/repositories/services.dart';
import '../../data/repositories/services_filter.dart';
import '../../logic/bloc/internet/internet_bloc.dart';
import '../../logic/cubit/applied_jobs/applied_jobs_cubit.dart';
import '../../logic/cubit/auth/forget_password/forget_password_cubit.dart';
import '../../logic/cubit/auth/reset_password/reset_password_cubit.dart';
import '../../logic/cubit/auth/verify_otp/verify_otp_cubit.dart';
import '../../logic/cubit/edit_profile/edit_profile_cubit.dart';
import '../../logic/cubit/filteration/filteration_cubit.dart';
import '../../logic/cubit/home_pages/favorite/favorite_cubit.dart';
import '../../logic/cubit/home_pages/home/home_cubit.dart';
import '../../logic/cubit/home_pages/home_page/homepage_cubit.dart';
import '../../logic/cubit/home_pages/jobs/jobs_cubit.dart';
import '../../logic/cubit/home_pages/profile/profile_cubit.dart';
import '../../logic/cubit/langugae/language_cubit.dart';
import '../../logic/cubit/list_business/list_business_cubit.dart';
import '../../logic/cubit/auth/login/login_cubit.dart';
import '../../logic/cubit/notifications/notifications_cubit.dart';
import '../../logic/cubit/auth/register/register_cubit.dart';
import '../../logic/cubit/resturant_details/resturant_details_cubit.dart';
import '../../logic/cubit/reviews/reviews_cubit.dart';
import '../../logic/cubit/services/services_cubit.dart';
import '../../logic/cubit/services_location/services_location_cubit.dart';
import '../../logic/cubit/settings/settings_cubit.dart';
import 'package:flutter/cupertino.dart';
import 'package:get_it/get_it.dart';

final locator = GetIt.instance;
// final RouteObserver<CupertinoPageRoute> routeObserver =
//     RouteObserver<CupertinoPageRoute>();

void setUpService() {
  //RouteObserver
  locator.registerLazySingleton(() => RouteObserver<ModalRoute>());

  locator.registerLazySingleton(() => Connectivity());
  locator.registerSingleton(() => InternetBloc(locator(), navigatorKey));
  // Langauge
  locator.registerLazySingleton(() => LangugeProvider());
  locator.registerLazySingleton(
    () => LangugeRepository(langugaeProvider: locator()),
  );
  locator.registerLazySingleton(() => LanguageCubit(locator()));

  //LogIn
  locator.registerLazySingleton(() => LoginProvider());
  locator.registerLazySingleton(
    () => LogInRepository(loginProvider: locator()),
  );
  locator.registerFactory(() => LoginCubit(logInRepository: locator()));

  //Register
  locator.registerLazySingleton(() => SignUpProvider());
  locator.registerLazySingleton(
    () => SignUpRepository(signUpProvider: locator()),
  );

  // ForgetPassword
  locator.registerLazySingleton(() => ForgetPasswordProvider());
  locator.registerLazySingleton(
    () => ForgetPasswordRepository(forgetPasswordProvider: locator()),
  );
  locator.registerFactory(() => ForgetPasswordCubit(locator()));

  // VerifyOtp
  locator.registerLazySingleton(() => VerifyOtpProvider());
  locator.registerLazySingleton(
    () => VerifyOtpRepository(verifyOtpProvider: locator()),
  );
  locator.registerFactory(() => VerifyOtpCubit(locator()));

  // ResetPasword
  locator.registerLazySingleton(() => ResetPasswordProvider());
  locator.registerLazySingleton(
    () => ResetPasswordRepository(resetPasswordProvider: locator()),
  );
  locator.registerFactory(() => ResetPasswordCubit(locator()));

  locator.registerFactory(() => RegisterCubit(locator()));

  locator.registerFactory(() => HomepageCubit());

  // Home
  locator.registerLazySingleton(() => HomeProvider());
  locator.registerLazySingleton(() => HomeRepository(homeProvider: locator()));
  locator.registerFactory(() => HomeCubit(locator()));

  // Favorites
  locator.registerLazySingleton(() => FavoritesProvider());
  locator.registerLazySingleton(
    () => FavoritesRepository(favoritesProvider: locator<FavoritesProvider>()),
  );
  locator.registerFactory(() => FavoriteCubit(locator<FavoritesRepository>()));

  // profile
  locator.registerLazySingleton(() => ProfileProvider());
  locator.registerLazySingleton(
    () => ProfileRepository(profileProvider: locator()),
  );
  locator.registerFactory(() => ProfileCubit(locator()));

  // Editprofile
  locator.registerLazySingleton(() => EditProfileProvider());
  locator.registerLazySingleton(
    () => EditProfileRepository(editProfileProvider: locator()),
  );
  locator.registerFactory(() => EditProfileCubit(locator()));
  // Jobs
  locator.registerLazySingleton(() => JobsProvider());
  locator.registerLazySingleton(() => JobsRepository(jobsProvider: locator()));
  locator.registerFactory(() => JobsCubit(jobsRepository: locator()));

  // appied Jobs
  locator.registerLazySingleton(() => AppliedJobsProvider());
  locator.registerLazySingleton(
    () => AppliedJobsRepository(appliedJobsProvider: locator()),
  );
  locator.registerFactory(
    () => AppliedJobsCubit(appliedJobsRepository: locator()),
  );

  // services
  locator.registerLazySingleton(() => ServicesProvider());
  locator.registerLazySingleton(
    () => ServicesRepository(servicesProvider: locator()),
  );
  locator.registerFactory(() => ServicesCubit(locator()));

  // reviews
  locator.registerLazySingleton(() => ReviewsProvider());
  locator.registerLazySingleton(
    () => ReviewsRepository(reviewsProvider: locator()),
  );
  locator.registerFactory(() => ReviewsCubit(locator()));

  // services Filter
  locator.registerLazySingleton(() => ServicesFilterProvider());
  locator.registerLazySingleton(
    () => ServicesFilterRepository(
      servicesFilterProvider: locator<ServicesFilterProvider>(),
    ),
  );
  locator.registerFactory(
    () => ServicesFilterCubit(
      servicesFilterRepository: locator<ServicesFilterRepository>(),
    ),
  );

  // Password manager
  locator.registerLazySingleton(() => PasswordManagerProvider());
  locator.registerLazySingleton(
    () => PasswordManagerRepository(passwordManagerProvider: locator()),
  );
  locator.registerFactory(
    () => SettingsCubit(passwordManagerRepository: locator()),
  );

  // ListOwnBusiness
  locator.registerLazySingleton(() => ListOwnBusinessProvider());
  locator.registerLazySingleton(
    () => ListOwnBusinessRepository(listOwnBusinessProvider: locator()),
  );
  locator.registerFactory(
    () => ListBusinessCubit(locator<ListOwnBusinessRepository>()),
  );

  // ListOwnBusiness
  locator.registerLazySingleton(() => SwitchBusinessProvider());
  locator.registerLazySingleton(
    () => SwitchBusinessRepository(switchBusinessProvider: locator()),
  );
  locator.registerFactory(
    () => SwitchBusinessCubit(locator<SwitchBusinessRepository>()),
  );

  locator.registerFactory(() => ServicesLocationCubit());

  locator.registerFactory(() => NotificationsCubit());

  locator.registerFactory(() => ResturantDetailsCubit());
}
