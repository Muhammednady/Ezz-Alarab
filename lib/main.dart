import 'package:ezzalarab/constants/app_pages_names.dart';
import 'package:ezzalarab/core/classes/deep_linking.dart';
import 'package:ezzalarab/logic/cubit/home_pages/favorite/favorite_cubit.dart';
import 'package:ezzalarab/logic/cubit/services/services_cubit.dart';
import 'package:ezzalarab/presentation/screens/services/services_details.dart';
import 'app_router.dart';
import 'constants/app_colors.dart';
import 'core/classes/cache_helper.dart';
import 'core/classes/dependency_injection.dart';
import 'core/classes/dio_helper.dart';
import 'core/localizations/app_localizations_setup.dart';
import 'logic/bloc/internet/internet_bloc.dart';
import 'logic/cubit/edit_profile/edit_profile_cubit.dart';
import 'logic/cubit/langugae/language_cubit.dart';
import 'presentation/screens/internet_connection.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  ErrorWidget.builder = (FlutterErrorDetails details) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.white,
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Text(
              textAlign: TextAlign.center,
              details.exception.toString(),
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: Colors.black,
              ),
            ),
          ),
        ),
      ),
    );
  };
  setUpService();
  await CacheHelper.init();
  await DioHelper.init();
  //await NotificationService.instance.initialize();
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    super.initState();
    DeepLinkService.init();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => locator<InternetBloc>()),
        BlocProvider(create: (context) => locator<LanguageCubit>()),
        BlocProvider(create: (context) => locator<EditProfileCubit>()),
        BlocProvider(create: (context) => locator<ServicesCubit>()),
        BlocProvider(create: (context) => locator<FavoriteCubit>()),
      ],
      child: Builder(
        builder: (context) {
          context.watch<LanguageCubit>();

          return NotificationListener(
            onNotification: (ScrollNotification scrollInfo) {
              if (scrollInfo.metrics.pixels ==
                  scrollInfo.metrics.maxScrollExtent) {
                FocusScope.of(context).unfocus();
              }
              return true;
            },
            child: MaterialApp(
              // showPerformanceOverlay: true,
              debugShowCheckedModeBanner: false,
              title: 'Ezz Al Arab',
              theme: ThemeData(
                fontFamily: 'Cairo',
                colorScheme: ColorScheme.fromSeed(
                  seedColor: AppColors.primaryColor,
                ),
              ),
              //locale: Locale(CacheHelper.getLang()),
              navigatorObservers: [locator<RouteObserver<ModalRoute>>()],
              navigatorKey: navigatorKey,
              locale: Locale(CacheHelper.getLang()),
              supportedLocales: AppLocalizationsSetup.supportedLocales,
              localizationsDelegates:
                  AppLocalizationsSetup.localizationsDelegate,
              localeResolutionCallback:
                  AppLocalizationsSetup.localResolutionCallback,
              themeAnimationCurve: Curves.bounceInOut,
              routes: {
                AppPagesNames.SERVICES_DETAILS:
                    (_) => ServicesDetailsScreen(serviceId: 100),
                '/internetConnect':
                    (context) => const InternetConnectionScreen(),
              },
              onGenerateRoute: AppRouter.routeTo,

              //initialRoute: AppPagesNames.SPLASH,
            ),
          );
        },
      ),
    );
  }
}
