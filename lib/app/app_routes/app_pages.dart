import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';
import 'package:cgt_aesthetics/app/app_modules/application/transformation_images/binding/transformation_images_screen_binding.dart';
import 'package:cgt_aesthetics/app/app_modules/application/transformation_images/view/transformation_images_screen_view.dart';
import 'package:cgt_aesthetics/app/app_modules/no_internet/no_network_screen.dart';

class AppPages {
  static final routes = [
    // Splash Screen
    GetPage(
      name: AppRoutes.splashScreen,
      page: () => const SplashScreenView(),
      binding: SplashScreenBinding(),
    ),

    // Onboarding Screen
    GetPage(
      name: AppRoutes.onboardingScreen,
      page: () => const OnboardingScreenView(),
      binding: OnboardingScreenBinding(),
      transition: Transition.rightToLeft,
      transitionDuration: Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    ),

    GetPage(
      name: '/no-network',
      page: () => const NoNetworkScreen(),
    ),

    // Global Search Screen
    GetPage(
      name: AppRoutes.globalSearchScreen,
      page: () => const GlobalSearchView(),
      binding: GlobalSearchScreenBinding(),
      transition: Transition.rightToLeft,
      transitionDuration: Duration(milliseconds: 500),
      curve: Curves.easeInOut,
      popGesture: false,
    ),

    // Login Screen
    GetPage(
      name: AppRoutes.loginScreen,
      page: () => const LoginScreenView(),
      binding: LoginScreenBinding(),
      transition: Transition.rightToLeft,
      transitionDuration: Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    ),

    // Service List Screen
    GetPage(
      name: AppRoutes.serviceListScreen,
      page: () => const ServicesListScreenView(),
      binding: ServicesListScreenBinding(),
      transition: Transition.rightToLeft,
      transitionDuration: Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    ),

    // Staff Selection Screen Two
    GetPage(
      name: AppRoutes.staffSelectionScreenTwo,
      page: () => const StaffSelectionScreenTwoView(),
      binding: StaffSelectionScreenTwoBinding(),
      transition: Transition.rightToLeft,
      transitionDuration: Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    ),

    // Sign Up Screen
    GetPage(
      name: AppRoutes.signUpScreen,
      page: () => const SignUpScreenView(),
      binding: SignUpScreenBinding(),
      transition: Transition.rightToLeft,
      transitionDuration: Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    ),

    // Almost There Screen
    GetPage(
      name: AppRoutes.almostThereScreen,
      page: () => const AlmostThereScreenView(),
      binding: AlmostThereScreenBinding(),
      transition: Transition.rightToLeft,
      transitionDuration: Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    ),

    // Consent Form Screen
    GetPage(
      name: AppRoutes.consentFormScreen,
      page: () => const ConsentFormScreenView(),
      binding: ConsentFormScreenBinding(),
      transition: Transition.rightToLeft,
      transitionDuration: Duration(milliseconds: 500),
      curve: Curves.easeInOut,
      // popGesture: false,
    ),

    // Calender Screen
    GetPage(
      name: AppRoutes.calenderScreen,
      page: () => const CalenderScreenView(),
      binding: CalenderScreenBinding(),
      transition: Transition.rightToLeft,
      transitionDuration: Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    ),

    // Service Description Screen
    GetPage(
      name: AppRoutes.serviceDescriptionScreen,
      page: () => const ServiceDescriptionScreenView(),
      binding: ServiceDescriptionScreenBinding(),
      transition: Transition.rightToLeft,
      transitionDuration: Duration(milliseconds: 500),
      curve: Curves.easeInOut,
      popGesture: false,
    ),

    // Booking Success Screen
    GetPage(
      name: AppRoutes.bookingSuccessScreen,
      page: () => const BookingSuccessScreenView(),
      binding: BookingSuccessScreenBinding(),
      transition: Transition.rightToLeft,
      transitionDuration: Duration(milliseconds: 500),
      curve: Curves.easeInOut,
      popGesture: false,
    ),

    // Appointment History Screen
    GetPage(
      name: AppRoutes.appointmentHistoryScreen,
      page: () => const AppointmentsHistoryScreenView(),
      binding: AppointmentsHistoryScreenBinding(),
      transition: Transition.rightToLeft,
      transitionDuration: Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    ),

    // Home Screen
    GetPage(
      name: AppRoutes.homeScreen,
      page: () => const HomeScreenView(),
      binding: HomeScreenBinding(),
      transition: Transition.rightToLeft,
      transitionDuration: Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    ),

    // No Internet Screen
    GetPage(
      name: AppRoutes.noInternetScreen,
      page: () => const NoInternetScreenView(),
      binding: NoInternetScreenBinding(),
      transition: Transition.rightToLeft,
      transitionDuration: Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    ),

    // Bot Nav Bar Screen
    GetPage(
      name: AppRoutes.botNavBar,
      page: () => const BotNavBarView(),
      binding: BotNavBarBinding(),
      transition: Transition.rightToLeft,
      transitionDuration: Duration(milliseconds: 100),
      curve: Curves.easeInOut,
      popGesture: false,
    ),

    // User Profile Screen
    GetPage(
      name: AppRoutes.userProfileScreen,
      page: () => const UserProfileView(),
      binding: UserProfileBinding(),
      transition: Transition.rightToLeft,
      transitionDuration: Duration(milliseconds: 500),
      curve: Curves.easeInOut,
      popGesture: false, // To lock device back gesture in iOS
    ),

    // Forgot Password Screen
    GetPage(
      name: AppRoutes.forgotPasswordScreen,
      page: () => const ForgotPasswordScreenView(),
      binding: ForgotPasswordScreenBinding(),
      transition: Transition.rightToLeft,
      transitionDuration: Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    ),

    // Forgot Password Success Screen
    GetPage(
      name: AppRoutes.forgotPasswordSuccessScreen,
      page: () => const ForgotPasswordSuccessScreenView(),
      binding: ForgotPasswordSuccessScreenBinding(),
      transition: Transition.rightToLeft,
      transitionDuration: Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    ),

    // Signature Selection  Screen
    GetPage(
      name: AppRoutes.signatureSelectionScreen,
      page: () => const SignatureSelectionScreenView(),
      binding: SignatureSelectionScreenBinding(),
      transition: Transition.rightToLeft,
      transitionDuration: Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    ),

    // Alle Web View Screen
    GetPage(
      name: AppRoutes.alleWebViewScreen,
      page: () => const AlleWebViewScreenView(),
      binding: AlleWebViewScreenBinding(),
      transition: Transition.rightToLeft,
      transitionDuration: Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    ),

    // Custom Promotions Web View Screen
    GetPage(
      name: AppRoutes.customPromotionsScreen,
      page: () => const CustomPromotionsView(),
      binding: CustomPromotionsBinding(),
      transition: Transition.rightToLeft,
      transitionDuration: Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    ),

    // Products Web View Screen
    GetPage(
      name: AppRoutes.productsWebViewScreen,
      page: () => const ProductsScreenView(),
      binding: ProductsScreenBinding(),
      transition: Transition.rightToLeft,
      transitionDuration: Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    ),

    // Aspire Web View Screen
    GetPage(
      name: AppRoutes.aspireWebViewScreen,
      page: () => const AspireWebViewScreenView(),
      binding: AspireWebViewScreenBinding(),
      transition: Transition.rightToLeft,
      transitionDuration: Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    ),

    // Recommendations Screen
    GetPage(
      name: AppRoutes.recommendationsScreen,
      page: () => const RecommendationsScreenView(),
      binding: RecommendationsScreenBinding(),
      transition: Transition.rightToLeft,
      transitionDuration: Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    ),

    // Youtube Video Screen only for android
    GetPage(
      name: AppRoutes.youtubeVideoScreenOnlyForAndroid,
      page: () => const YoutubeVideoForOnlyAndroidView(),
      binding: YoutubeVideoForOnlyAndroidBinding(),
      transition: Transition.downToUp,
      transitionDuration: Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    ),

    // Non-Bookable Screen
    GetPage(
      name: AppRoutes.nonBookableScreen,
      page: () => const NonBookableScreenView(),
      binding: NonBookableScreenBinding(),
      transition: Transition.rightToLeft,
      transitionDuration: Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    ),

    // Invite Policy Screen
    GetPage(
      name: AppRoutes.invitePolicyScreen,
      page: () => const InvitePolicyScreenView(),
      binding: InvitePolicyScreenBinding(),
      transition: Transition.rightToLeft,
      transitionDuration: Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    ),

    // Rewards Screen
    GetPage(
      name: AppRoutes.rewardsScreen,
      page: () => const RewardsScreenView(),
      binding: RewardsScreenBinding(),
      transition: Transition.rightToLeft,
      transitionDuration: Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    ),

    // Special Rewards Screen
    GetPage(
      name: AppRoutes.specialRewardsScreen,
      page: () => const SpecialRewardsScreenView(),
      binding: SpecialRewardsScreenBinding(),
      transition: Transition.rightToLeft,
      transitionDuration: Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    ),

    // Referral History Screen
    GetPage(
      name: AppRoutes.referralHistoryScreen,
      page: () => const ReferralHistoryScreenView(),
      binding: ReferralHistoryScreenBinding(),
      transition: Transition.rightToLeft,
      transitionDuration: Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    ),

    // Redeem History Screen
    GetPage(
      name: AppRoutes.redeemHistoryScreen,
      page: () => const RedeemHistoryScreenView(),
      binding: RedeemHistoryScreenBinding(),
      transition: Transition.rightToLeft,
      transitionDuration: Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    ),

    // Gift Card Screen
    GetPage(
      name: AppRoutes.giftCardScreen,
      page: () => const GiftCardScreenView(),
      binding: GiftCardScreenBinding(),
      transition: Transition.rightToLeft,
      transitionDuration: Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    ),

    // Transformation Images Screen
    GetPage(
      name: AppRoutes.transformationImagesScreen,
      page: () => const TransformationImagesScreenView(),
      binding: TransformationImagesScreenBinding(),
      transition: Transition.rightToLeft,
      transitionDuration: Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    ),

    //Show Consent Form Screen
    GetPage(
      name: AppRoutes.showConsentFormScreen,
      page: () => const ShowConsentFormScreenView(),
      binding: ShowConsentFormScreenBinding(),
      transition: Transition.rightToLeft,
      transitionDuration: Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    ),

    // Add-ons Screen
    GetPage(
      name: AppRoutes.addonsScreen,
      page: () => const AddOnsScreenView(),
      binding: AddOnsScreenBinding(),
      transition: Transition.rightToLeft,
      transitionDuration: Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    ),
  ];
}
