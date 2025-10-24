import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

class RewardsScreenView extends GetView<RewardsScreenController> {
  const RewardsScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<RewardsScreenController>(
      builder: (rewardsScreenController) {
        return Stack(
          children: [
            Scaffold(
              backgroundColor: AppColor.appBackgroundColor,
              body: Column(
                children: [
                  SizedBox(height: screenUtils.height(context: context) / 20),
                  appAppbarWidget(
                    context: context,
                    onBackIconTapAction: () {
                      rewardsScreenController.backIconTApAction();
                    },
                    screenTitle: AppStrings.rewardsScreenTitleText,
                  ),
                  SizedBox(height: screenUtils.height(context: context) / 25),
                  Container(
                    padding: EdgeInsets.only(
                      top: screenUtils.height(context: context) / 50,
                      bottom: screenUtils.height(context: context) / 60,
                    ),
                    // height: screenUtils.height(context: context) / 7,
                    width: screenUtils.width(context: context) / 1.1,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        width: 1.5,
                        color:
                            AppColor.secondaryTextColor.withValues(alpha: 0.4),
                      ),
                    ),
                    child: Column(
                      children: [
                        appTextWidget(
                          context: context,
                          text: AppStrings.rewardsScreenReferralRewardsText,
                          fontWeight: FontWeight.bold,
                          textSize: 12,
                        ),
                        SizedBox(
                            height: screenUtils.height(context: context) / 50),
                        appTextWidget(
                          context: context,
                          text: (controller.rewardedPointsRewards == null ||
                                  controller.rewardedPointsRewards
                                      .toString()
                                      .trim()
                                      .isEmpty)
                              ? "0 Points"
                              : "${controller.rewardedPointsRewards} Points",
                          fontWeight: FontWeight.bold,
                          textSize: 23,
                        ),

                        // appTextWidget(
                        //   context: context,
                        //   text: "${controller.rewardedPointsRewards} Points",
                        //   fontWeight: FontWeight.bold,
                        //   textSize: 23,
                        // ),
                        SizedBox(
                            height: screenUtils.height(context: context) / 60),
                        Container(
                          margin: EdgeInsets.symmetric(
                              horizontal:
                                  screenUtils.width(context: context) / 25),
                          padding: EdgeInsets.symmetric(
                            vertical:
                                screenUtils.height(context: context) / 150,
                            horizontal:
                                screenUtils.width(context: context) / 30,
                          ),
                          decoration: BoxDecoration(
                            color: AppColor.referralSuccessColor
                                .withValues(alpha: 0.31),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              appTextWidget(
                                context: context,
                                text: "${controller.dollarToPointsRatio}",
                                fontWeight: FontWeight.bold,
                                textSize: 12,
                                textColor: AppColor.referralSuccessColor,
                              ),
                              appTextWidget(
                                context: context,
                                text:
                                    "Successful Referrals (${controller.successfulReferralsCount})",
                                fontWeight: FontWeight.bold,
                                textSize: 12,
                                textColor: AppColor.referralSuccessColor,
                              )
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: screenUtils.height(context: context) / 40),
                  TabBar(
                    overlayColor: WidgetStatePropertyAll(
                      AppColor.appBackgroundColor,
                    ),
                    onTap: (index) {
                      rewardsScreenController.onTabTapped(index: index);
                    },
                    indicator: UnderlineTabIndicator(
                      borderSide: BorderSide(
                        width: 5,
                        color: AppColor.primaryColor,
                      ),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    indicatorSize: TabBarIndicatorSize.tab,
                    indicatorColor: AppColor.primaryColor,
                    dividerColor: AppColor.appBackgroundColor,
                    tabAlignment: TabAlignment.start,
                    isScrollable: true,
                    controller: rewardsScreenController.tabController,
                    indicatorPadding: EdgeInsets.only(
                      bottom: screenUtils.height(context: context) / 120,
                      left: screenUtils.width(context: context) / 24,
                      right: screenUtils.width(context: context) / 24,
                    ),
                    tabs: [
                      Tab(
                        child: appTextWidget(
                          context: context,
                          text: AppStrings.rewardsScreenTab1TitleText,
                          textSize: 14,
                          fontWeight:
                              rewardsScreenController.selectedTab.value == 0
                                  ? FontWeight.bold
                                  : FontWeight.normal,
                          letterSpacing: 0.6,
                          textColor:
                              rewardsScreenController.selectedTab.value == 0
                                  ? AppColor.primaryTextColor
                                  : AppColor.secondaryTextColor,
                        ),
                      ),
                      Tab(
                        child: appTextWidget(
                          context: context,
                          text: AppStrings.rewardsScreenTab2TitleText,
                          textSize: 14,
                          fontWeight:
                              rewardsScreenController.selectedTab.value == 1
                                  ? FontWeight.bold
                                  : FontWeight.normal,
                          letterSpacing: 0.6,
                          textColor:
                              rewardsScreenController.selectedTab.value == 1
                                  ? AppColor.primaryTextColor
                                  : AppColor.secondaryTextColor,
                        ),
                      ),
                      // Tab(
                      //   child: appTextWidget(
                      //     context: context,
                      //     text: AppStrings.rewardsScreenTab3TitleText,
                      //     textSize: 14,
                      //     fontWeight:
                      //         rewardsScreenController.selectedTab.value == 2
                      //             ? FontWeight.bold
                      //             : FontWeight.normal,
                      //     letterSpacing: 0.6,
                      //     textColor:
                      //         rewardsScreenController.selectedTab.value == 2
                      //             ? AppColor.primaryTextColor
                      //             : AppColor.secondaryTextColor,
                      //   ),
                      // ),
                    ],
                  ),
                  Expanded(
                    child: TabBarView(
                      controller: rewardsScreenController.tabController,
                      physics: NeverScrollableScrollPhysics(),
                      children: [
                        SpecialRewardsScreenView(),
                        ReferralHistoryScreenView(),
                        // RedeemHistoryScreenView(),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
