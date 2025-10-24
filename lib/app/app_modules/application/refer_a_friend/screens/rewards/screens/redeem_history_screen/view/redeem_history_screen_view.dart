import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

class RedeemHistoryScreenView extends GetView<RedeemHistoryScreenController> {
  const RedeemHistoryScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<RedeemHistoryScreenController>(
      init: RedeemHistoryScreenController(),
      builder: (redeemHistoryScreenController) {
        return Stack(
          children: [
            Scaffold(
              backgroundColor: AppColor.appBackgroundColor,
              body: SingleChildScrollView(
                child: Column(
                  children: [
                    ListView.separated(
                      padding: EdgeInsets.only(
                        top: screenUtils.height(context: context) / 40,
                        bottom: screenUtils.height(context: context) / 15,
                        left: screenUtils.width(context: context) / 20,
                        right: screenUtils.width(context: context) / 20,
                      ),
                      physics: NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      itemCount: 3,
                      itemBuilder: (context, index) {
                        return Container(
                          padding: EdgeInsets.only(
                            top: screenUtils.height(context: context) / 50,
                            bottom: screenUtils.height(context: context) / 50,
                            left: screenUtils.width(context: context) / 30,
                            right: screenUtils.width(context: context) / 30,
                          ),
                          // height: screenUtils.height(context: context) / 7,
                          width: screenUtils.width(context: context),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              width: 1,
                              color: AppColor.secondaryTextColor
                                  .withValues(alpha: 0.4),
                            ),
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: screenUtils.width(context: context) / 1.25,
                                // color: Colors.green,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    appTextWidget(
                                      textOverflow: TextOverflow.ellipsis,
                                      context: context,
                                      text: "Redeemed 100 Points",
                                      fontWeight: FontWeight.bold,
                                      textSize: 16,
                                    ),
                                    SizedBox(
                                      height:
                                      screenUtils.height(context: context) /
                                          120,
                                    ),
                                    appTextWidget(
                                      textOverflow: TextOverflow.ellipsis,
                                      context: context,
                                      text: "Date: 01/01/2025",
                                      fontWeight: FontWeight.normal,
                                      textColor: AppColor.secondaryTextColor,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                      separatorBuilder: (context, index) {
                        return SizedBox(
                          height: screenUtils.height(context: context) / 50,
                        );
                      },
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
