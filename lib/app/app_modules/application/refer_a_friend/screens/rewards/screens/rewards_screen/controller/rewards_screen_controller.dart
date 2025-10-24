import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

class RewardsScreenController extends GetxController
    with GetSingleTickerProviderStateMixin {
  TabController? tabController;
  var selectedTab = 0.obs;
  var dollarToPointsRatio;
var rewardedPointsRewards;


  final InvitePolicyScreenController invitePolicyController = Get.find<InvitePolicyScreenController>();
  
  // Add a getter to access the total successful referrals count
  int get successfulReferralsCount {
    return invitePolicyController.totalSuccessfulReferrals.value;
  }

  void backIconTApAction() {
    Get.back();
  }

  @override
  void onInit() async {
    super.onInit();
    tabController = TabController(vsync: this, length: 3);
    // 119713227
    var customerName = appPreferences.getCustomerFirstName();
    debugPrint("customerName: $customerName");
    rewardedPointsRewards = await appPreferences.getRewardedPoints() ?? "0";
    dollarToPointsRatio = await appPreferences.getDollarToPointsRatio() ?? "Loading...";
    debugPrint("dollarToPointsRatio: $dollarToPointsRatio");
    update();
  }

  void onTabTapped({required int index}) {
    debugPrint("Tab $index tapped");
    selectedTab.value = index;
    update();
  }
}
