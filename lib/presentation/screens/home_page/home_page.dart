import 'package:ezzalarab/logic/cubit/home_pages/home_page/homepage_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:ezzalarab/core/classes/dependency_injection.dart';
import 'package:ezzalarab/core/functions/translate.dart';
import 'package:ezzalarab/constants/app_colors.dart';
import 'package:ezzalarab/constants/app_images_path.dart';
import 'package:ezzalarab/data/providers/business/business.dart';
import 'package:ezzalarab/data/providers/business/insghts.dart';
import 'package:ezzalarab/data/providers/jobs/job_list.dart';
import 'package:ezzalarab/data/repositories/business/business.dart';
import 'package:ezzalarab/data/repositories/business/insghts.dart';
import 'package:ezzalarab/data/repositories/jobs/job_list.dart';
import 'package:ezzalarab/logic/cubit/business_profile/business_profile_cubit.dart';
import 'package:ezzalarab/logic/cubit/edit_profile/edit_profile_cubit.dart';
import 'package:ezzalarab/logic/cubit/insghts/insghts_cubit.dart';
import 'package:ezzalarab/logic/cubit/jobs/job_list.dart/jobs_list_cubit.dart';
import 'package:ezzalarab/logic/cubit/home_pages/favorite/favorite_cubit.dart';
import 'package:ezzalarab/logic/cubit/home_pages/home/home_cubit.dart';
import 'package:ezzalarab/logic/cubit/home_pages/jobs/jobs_cubit.dart';
import 'package:ezzalarab/logic/cubit/home_pages/profile/profile_cubit.dart';
import 'package:ezzalarab/logic/cubit/services/services_cubit.dart';
import 'package:ezzalarab/presentation/screens/Business/home/home_business_screen.dart'
    show HomeBusinessScreen;
import 'package:ezzalarab/presentation/screens/Business/job/job_business_screen.dart';
import 'package:ezzalarab/presentation/screens/Business/profile/Business_profile_screen.dart';
import 'favorite.dart';
import 'home.dart';
import 'jobs/jobs.dart';
import 'profile.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  HomeCubit? _homeCubit;
  ServicesCubit? _servicesCubit;
  JobsCubit? _jobsCubit;
  FavoriteCubit? _favoriteCubit;
  ProfileCubit? _profileCubit;

  InsightsCubit? _insightsCubit;
  EditProfileCubit? _editProfileCubit;
  JobsListCubit? _jobsListCubit;
  BusinessProfileCubit? _businessProfileCubit;
  JobsListCubit? _jobsListCubitForProfile;

  bool? _isVendor;
  bool _isInitialized = false;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _isVendor = ModalRoute.of(context)!.settings.arguments as bool;
        context.read<HomepageCubit>().changeRole(isVendor: _isVendor!);

        if (_isVendor == true) {
          _initVendorCubits();
        } else {
          _initUserCubits();
        }
        _isInitialized = true;
        setState(() {});
      }
    });
  }

  void _initUserCubits() {
    _disposeVendorCubits();

    _homeCubit = locator<HomeCubit>();
    _servicesCubit = locator<ServicesCubit>();
    _jobsCubit = locator<JobsCubit>();
    _favoriteCubit = locator<FavoriteCubit>();
    _profileCubit = locator<ProfileCubit>();
  }

  void _initVendorCubits() {
    _disposeUserCubits();

    _insightsCubit = InsightsCubit(
      insightsRepository: InsightsRepository(
        insightsProvider: InsightsProvider(),
      ),
    );
    _editProfileCubit = locator<EditProfileCubit>();
    _jobsListCubit = JobsListCubit(
      jobsListRepository: JobsListRepository(
        jobsListProvider: JobsListProvider(),
      ),
    )..getJobs(filter: 'all', skipCache: true);
    _businessProfileCubit = BusinessProfileCubit(
      businessRepository: BusinessRepository(
        businessProvider: BusinessProvider(),
      ),
    );
    _jobsListCubitForProfile = JobsListCubit(
      jobsListRepository: JobsListRepository(
        jobsListProvider: JobsListProvider(),
      ),
    );
  }

  void _disposeUserCubits() {
    // _homeCubit?.close();
    // _servicesCubit?.close();
    // _jobsCubit?.close();
    // _favoriteCubit?.close();
    // _profileCubit?.close();

    _homeCubit = null;
    _servicesCubit = null;
    _jobsCubit = null;
    _favoriteCubit = null;
    _profileCubit = null;
  }

  void _disposeVendorCubits() {
    // _insightsCubit?.close();
    // _editProfileCubit?.close();
    // _jobsListCubit?.close();
    // _businessProfileCubit?.close();
    // _jobsListCubitForProfile?.close();

    _insightsCubit = null;
    _editProfileCubit = null;
    _jobsListCubit = null;
    _businessProfileCubit = null;
    _jobsListCubitForProfile = null;
  }

  @override
  void dispose() {
    _disposeUserCubits();
    _disposeVendorCubits();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!_isInitialized || _isVendor == null) {
      return Scaffold(
        backgroundColor: AppColors.white,
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return BlocBuilder<HomepageCubit, HomepageState>(
      builder: (context, state) {
        if (_isVendor != null && state.isVendor != _isVendor) {
          _isVendor = state.isVendor;

          if (state.isVendor) {
            _initVendorCubits();
          } else {
            _initUserCubits();
          }

          Future.microtask(() {
            if (mounted) setState(() {});
          });

          return Scaffold(
            backgroundColor: AppColors.white,
            body: Center(child: CircularProgressIndicator()),
          );
        }

        return state.isVendor
            ? _buildVendorScaffold(state)
            : _buildUserScaffold(state);
      },
    );
  }

  Widget _buildUserScaffold(HomepageState state) {
    if (_homeCubit == null ||
        _servicesCubit == null ||
        _jobsCubit == null ||
        _favoriteCubit == null ||
        _profileCubit == null) {
      return Scaffold(
        backgroundColor: AppColors.white,
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: _homeCubit!),
        BlocProvider.value(value: _servicesCubit!),
        BlocProvider.value(value: _jobsCubit!),
        BlocProvider.value(value: _favoriteCubit!),
        BlocProvider.value(value: _profileCubit!),
      ],
      child: Scaffold(
        backgroundColor: AppColors.white,
        body: IndexedStack(index: state.currentStep, children: _userScreens()),
        bottomNavigationBar: _buildBottomNavUser(state),
      ),
    );
  }

  Widget _buildVendorScaffold(HomepageState state) {
    if (_insightsCubit == null ||
        _editProfileCubit == null ||
        _jobsListCubit == null ||
        _businessProfileCubit == null ||
        _jobsListCubitForProfile == null) {
      return Scaffold(
        backgroundColor: AppColors.white,
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: _insightsCubit!),
        BlocProvider.value(value: _editProfileCubit!),
        BlocProvider.value(value: _jobsListCubit!),
        BlocProvider.value(value: _businessProfileCubit!),
        BlocProvider.value(value: _jobsListCubitForProfile!),
      ],
      child: Scaffold(
        backgroundColor: AppColors.white,
        body: IndexedStack(
          index: state.currentStep,
          children: _vendorScreens(),
        ),
        bottomNavigationBar: _buildBottomNavVendor(state),
      ),
    );
  }

  List<Widget> _userScreens() {
    return [HomeScreen(), JobsScreen(), FavoriteScreen(), ProfileScreen()];
  }

  List<Widget> _vendorScreens() {
    return [HomeBusinessScreen(), JobBusinessScreen(), BusinessProfileScreen()];
  }

  Widget _buildBottomNavUser(HomepageState state) {
    return BottomNavigationBar(
      items: [
        _navItem(0, state.currentStep, AppImages.home, 'home'),
        _navItem(1, state.currentStep, AppImages.jobs, 'jobs'),
        _navItem(2, state.currentStep, AppImages.favorite, 'favorite'),
        _navItem(3, state.currentStep, AppImages.profile, 'profile'),
      ],
      currentIndex: state.currentStep,
      onTap: (value) => context.read<HomepageCubit>().changeStep(value),
      type: BottomNavigationBarType.fixed,
      backgroundColor: AppColors.white,
      selectedItemColor: AppColors.primaryColor,
      unselectedItemColor: const Color(0xFF94A3B8),
      selectedFontSize: 16.0,
      unselectedFontSize: 14.0,
      showUnselectedLabels: true,
      selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w700),
      unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.w700),
    );
  }

  Widget _buildBottomNavVendor(HomepageState state) {
    return BottomNavigationBar(
      items: [
        _navItem(0, state.currentStep, AppImages.home, 'home'),
        _navItem(1, state.currentStep, AppImages.jobs, 'jobs'),
        _navItem(2, state.currentStep, AppImages.profile, 'profile'),
      ],
      currentIndex: state.currentStep,
      onTap: (value) => context.read<HomepageCubit>().changeStep(value),
      type: BottomNavigationBarType.fixed,
      backgroundColor: AppColors.white,
      selectedItemColor: AppColors.primaryColor,
      unselectedItemColor: const Color(0xFF94A3B8),
      selectedFontSize: 16.0,
      unselectedFontSize: 14.0,
      showUnselectedLabels: true,
      selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w700),
      unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.w700),
    );
  }

  BottomNavigationBarItem _navItem(
    int index,
    int current,
    String icon,
    String label,
  ) {
    return BottomNavigationBarItem(
      icon: SvgPicture.asset(
        icon,
        height: 30,
        width: 30,
        colorFilter: ColorFilter.mode(
          current == index ? AppColors.primaryColor : Colors.grey,
          BlendMode.srcIn,
        ),
      ),
      label: translateLang(context, label),
    );
  }
}
