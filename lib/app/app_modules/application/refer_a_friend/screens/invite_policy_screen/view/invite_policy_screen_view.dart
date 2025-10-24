import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

class InvitePolicyScreenView extends GetView<InvitePolicyScreenController> {
  const InvitePolicyScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<InvitePolicyScreenController>(
      builder: (invitePolicyScreenController) {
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
                      invitePolicyScreenController.backIconTapAction();
                    },
                    screenTitle: AppStrings.invitePolicyScreenTitleText,
                  ),
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                              height:
                                  screenUtils.height(context: context) / 20),
                          SizedBox(
                            // color: Colors.green,
                            width: screenUtils.width(context: context),
                            child: appTextWidget(
                              textAlign: TextAlign.start,
                              context: context,
                              text:
                                  AppStrings.invitePolicyScreenInviteTitleText,
                              textSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(
                              height:
                                  screenUtils.height(context: context) / 28),
                          SizedBox(
                            // color: Colors.green,
                            width: screenUtils.width(context: context),
                            child: appTextWidget(
                              textAlign: TextAlign.start,
                              context: context,
                              text: AppStrings.howItWorksText,
                              textSize: 17.5,
                              fontWeight: FontWeight.normal,
                            ),
                          ),
                          SizedBox(
                              height:
                                  screenUtils.height(context: context) / 30),
                          ListView.separated(
                            padding: EdgeInsets.zero,
                            physics: NeverScrollableScrollPhysics(),
                            shrinkWrap: true,
                            itemCount: 3,
                            itemBuilder: (context, index) {
                              return Row(
                                children: [
                                  Image.asset(
                                    invitePolicyScreenController
                                            .invitePolicyHowItWorksImagesList[
                                        index],
                                    scale: 3.6,
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(left: 10.0),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Container(
                                          // padding: EdgeInsets.only(
                                          //     left: screenUtils.width(
                                          //             context: context) /
                                          //         25),
                                          // color: Colors.green,
                                          // width: screenUtils.width(
                                          //         context: context) /
                                          //     1.3,
                                          child: appTextWidget(
                                            textAlign: TextAlign.start,
                                            context: context,
                                            text: (index == 1 || index == 2)
                                                ? "${invitePolicyScreenController.invitePolicyHowItWorksTitlesList[index]} ${invitePolicyScreenController.rewardPoints} points"
                                                : invitePolicyScreenController
                                                        .invitePolicyHowItWorksTitlesList[
                                                    index],
                                            // text: invitePolicyScreenController
                                            //         .invitePolicyHowItWorksTitlesList[
                                            //     index],
                                            textSize: 16,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        SizedBox(
                                            height: screenUtils.height(
                                                    context: context) /
                                                100),
                                        Container(
                                          // padding: EdgeInsets.only(
                                          //     left: screenUtils.width(
                                          //             context: context) /
                                          //         25),
                                          // // color: Colors.green,
                                          width: screenUtils.width(
                                                  context: context) /
                                              1.4,
                                          child: appTextWidget(
                                            textAlign: TextAlign.start,
                                            context: context,
                                            text: index == 1
                                                ? "${invitePolicyScreenController.invitePolicyHowItWorksSubTitlesList[index]} ${controller.rewardDollars} Off their first service."
                                                : invitePolicyScreenController
                                                        .invitePolicyHowItWorksSubTitlesList[
                                                    index],
                                            // text: invitePolicyScreenController
                                            //         .invitePolicyHowItWorksSubTitlesList[
                                            //     index],
                                            textSize: 15,
                                            fontWeight: FontWeight.normal,
                                            textColor:
                                                AppColor.secondaryTextColor,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              );
                            },
                            separatorBuilder: (context, index) {
                              return SizedBox(
                                height:
                                    screenUtils.height(context: context) / 25,
                              );
                            },
                          ),
                        ],
                      ).paddingSymmetric(
                          horizontal: screenUtils.width(context: context) / 20),
                    ),
                  ),
                ],
              ),
              bottomNavigationBar: Container(
                margin: EdgeInsets.symmetric(
                    horizontal: screenUtils.width(context: context) / 30),
                height: screenUtils.height(context: context) / 5.2,
                decoration: BoxDecoration(
                  // color: Colors.green,
                  border: Border(
                    top: BorderSide(
                      width: 0.3,
                      color: AppColor.secondaryTextColor,
                    ),
                  ),
                ),
                child: Column(
                  children: [
                    SizedBox(height: screenUtils.height(context: context) / 40),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        appOutlinedButtonWidget3(
                          borderColor: AppColor.primaryColor,
                          horizontalPadding:
                              screenUtils.width(context: context) / 15,
                          borderRadius: 5,
                          context: context,
                          buttonName:
                              AppStrings.invitePolicyScreenOutlinedButtonText,
                          onPressed: () {
                            invitePolicyScreenController
                                .showCodeButtonTapAction(context: context);
                          },
                        ),
                        SizedBox(
                            width: screenUtils.width(context: context) / 18),
                        appElevatedButtonWidget2(
                          horizontalPadding:
                              screenUtils.width(context: context) / 13.5,
                          borderRadius: 5,
                          context: context,
                          buttonName:
                              AppStrings.invitePolicyScreenElevatedButtonText,
                          onPressed: () {
                            invitePolicyScreenController
                                .shareLinkButtonTapAction();
                          },
                        ),
                      ],
                    ),
                    SizedBox(height: screenUtils.height(context: context) / 35),
                    GestureDetector(
                      onTap: () {
                        invitePolicyScreenController
                            .myRewardsHyperLintTapAction();
                      },
                      child: appTextWidget(
                        letterSpacing: 0.5,
                        context: context,
                        text: AppStrings.invitePolicyScreenHyperLinkText,
                        textSize: 16,
                        fontWeight: FontWeight.normal,
                        textColor: AppColor.primaryTextColor,
                        isUnderlined: true,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
