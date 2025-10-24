import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';
import 'package:intl/intl.dart'; // Add this import for date formatting

class ReferralHistoryScreenView
    extends GetView<InvitePolicyScreenController> {
  const ReferralHistoryScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<InvitePolicyScreenController>(
      init: InvitePolicyScreenController(),
      builder: (invitePolicyScreenController) {
        return Stack(
          children: [
            Scaffold(
              backgroundColor: AppColor.appBackgroundColor,
              body: SingleChildScrollView(
                child: Column(
                  children: [
                    // Use Obx to reactively update the UI when referrals change
                    Obx(() {
                      // Check if referrals list is empty
                      if (controller.referrals.isEmpty) {
                        return Center(
                          child: Padding(
                            padding: EdgeInsets.only(
                              top: screenUtils.height(context: context) / 3,
                            ),
                            child: appTextWidget(
                              context: context,
                              text: "No referral history found",
                              fontWeight: FontWeight.bold,
                              textSize: 16,
                            ),
                          ),
                        );
                      }
                      
                      return ListView.separated(
                        padding: EdgeInsets.only(
                          top: screenUtils.height(context: context) / 40,
                          bottom: screenUtils.height(context: context) / 15,
                          left: screenUtils.width(context: context) / 20,
                          right: screenUtils.width(context: context) / 20,
                        ),
                        physics: NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        // Use actual referrals count instead of hardcoded 10
                        itemCount: controller.referrals.length,
                        itemBuilder: (context, index) {
                          // Get the current referral item
                          final referral = controller.referrals[index];
                          
                          // Format the date if needed
                          String formattedDate = "N/A";
                          if (referral.modifiedAt != null && referral.modifiedAt!.isNotEmpty) {
                            try {
                              // Parse the date string
                              DateTime dateTime = DateTime.parse(referral.modifiedAt!.replaceAll(" IST", ""));
                              // Format it to your desired format
                              formattedDate = DateFormat('MM/dd/yyyy').format(dateTime);
                            } catch (e) {
                              // If parsing fails, use the original string
                              formattedDate = referral.modifiedAt!;
                            }
                          }
                          
                          return Container(
                            padding: EdgeInsets.only(
                              top: screenUtils.height(context: context) / 50,
                              bottom: screenUtils.height(context: context) / 50,
                              left: screenUtils.width(context: context) / 30,
                              right: screenUtils.width(context: context) / 30,
                            ),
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
                                  clipBehavior: Clip.antiAlias,
                                  height: 50,
                                  width: 50,
                                  decoration: BoxDecoration(
                                    color: AppColor.secondaryTextColor.withValues(alpha: 0.4),
                                    shape: BoxShape.circle,
                                  ),
                                  child: appNetworkImageWidget(
                                    imageUrl:
                                        "https://static.vecteezy.com/system/resources/thumbnails/046/679/847/small_2x/shot-of-a-smiling-businessman-on-isolated-transparent-background-png.png",
                                    context: context,
                                  ),
                                ),
                                SizedBox(
                                    width:
                                        screenUtils.width(context: context) / 25),
                                SizedBox(
                                  width: screenUtils.width(context: context) / 3,
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      appTextWidget(
                                        textOverflow: TextOverflow.ellipsis,
                                        context: context,
                                        // Use actual referral name instead of hardcoded "John Doe"
                                        text: referral.referralCustomerName ?? "Unknown",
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
                                        // Use formatted date
                                        text: formattedDate,
                                        fontWeight: FontWeight.normal,
                                        textColor: AppColor.secondaryTextColor,
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(
                                    width:
                                        screenUtils.width(context: context) / 12),
                                Image.asset(
                                  AppIcons.giftIcon,
                                  scale: 4.5,
                                ),
                                SizedBox(
                                  width: screenUtils.width(context: context) / 35,
                                ),
                                SizedBox(
                                  height: 18,
                                  child: VerticalDivider(
                                    width: 0,
                                    thickness: 1.2,
                                    color: AppColor.secondaryTextColor,
                                  ),
                                ),
                                SizedBox(
                                  width: screenUtils.width(context: context) / 35,
                                ),
                                Container(
                                  alignment: Alignment.centerLeft,
                                  width:
                                      screenUtils.width(context: context) / 7.5,
                                  child: appTextWidget(
                                    textOverflow: TextOverflow.ellipsis,
                                    context: context,
                                    text: "+ ${referral.rewardedPoints}",
                                    fontWeight: FontWeight.bold,
                                    textSize: 13,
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
                      );
                    }),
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

// import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

// class ReferralHistoryScreenView
//     extends GetView<ReferralHistoryScreenController> {
//   const ReferralHistoryScreenView({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return GetBuilder<ReferralHistoryScreenController>(
//       init: ReferralHistoryScreenController(),
//       builder: (referralHistoryScreenController) {
//         return Stack(
//           children: [
//             Scaffold(
//               backgroundColor: AppColor.appBackgroundColor,
//               body: SingleChildScrollView(
//                 child: Column(
//                   children: [
//                     ListView.separated(
//                       padding: EdgeInsets.only(
//                         top: screenUtils.height(context: context) / 40,
//                         bottom: screenUtils.height(context: context) / 15,
//                         left: screenUtils.width(context: context) / 20,
//                         right: screenUtils.width(context: context) / 20,
//                       ),
//                       physics: NeverScrollableScrollPhysics(),
//                       shrinkWrap: true,
//                       itemCount: 10,
//                       itemBuilder: (context, index) {
//                         return Container(
//                           padding: EdgeInsets.only(
//                             top: screenUtils.height(context: context) / 50,
//                             bottom: screenUtils.height(context: context) / 50,
//                             left: screenUtils.width(context: context) / 30,
//                             right: screenUtils.width(context: context) / 30,
//                           ),
//                           // height: screenUtils.height(context: context) / 7,
//                           width: screenUtils.width(context: context),
//                           decoration: BoxDecoration(
//                             borderRadius: BorderRadius.circular(10),
//                             border: Border.all(
//                               width: 1,
//                               color: AppColor.secondaryTextColor
//                                   .withValues(alpha: 0.4),
//                             ),
//                           ),
//                           child: Row(
//                             children: [
//                               Container(
//                                 clipBehavior: Clip.antiAlias,
//                                 height: 50,
//                                 width: 50,
//                                 decoration: BoxDecoration(
//                                   color: AppColor.secondaryTextColor.withValues(alpha: 0.4),
//                                   shape: BoxShape.circle,
//                                 ),
//                                 child: appNetworkImageWidget(
//                                   imageUrl:
//                                       "https://static.vecteezy.com/system/resources/thumbnails/046/679/847/small_2x/shot-of-a-smiling-businessman-on-isolated-transparent-background-png.png",
//                                   context: context,
//                                 ),
//                               ),
//                               SizedBox(
//                                   width:
//                                       screenUtils.width(context: context) / 25),
//                               SizedBox(
//                                 width: screenUtils.width(context: context) / 3,
//                                 // color: Colors.green,
//                                 child: Column(
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     appTextWidget(
//                                       textOverflow: TextOverflow.ellipsis,
//                                       context: context,
//                                       text: "John Doe",
//                                       fontWeight: FontWeight.bold,
//                                       textSize: 16,
//                                     ),
//                                     SizedBox(
//                                       height:
//                                           screenUtils.height(context: context) /
//                                               120,
//                                     ),
//                                     appTextWidget(
//                                       textOverflow: TextOverflow.ellipsis,
//                                       context: context,
//                                       text: "01/01/2025",
//                                       fontWeight: FontWeight.normal,
//                                       textColor: AppColor.secondaryTextColor,
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                               SizedBox(
//                                   width:
//                                       screenUtils.width(context: context) / 12),
//                               Image.asset(
//                                 AppIcons.giftIcon,
//                                 scale: 4.5,
//                               ),
//                               SizedBox(
//                                 width: screenUtils.width(context: context) / 35,
//                               ),
//                               SizedBox(
//                                 height: 18,
//                                 child: VerticalDivider(
//                                   width: 0,
//                                   thickness: 1.2,
//                                   color: AppColor.secondaryTextColor,
//                                 ),
//                               ),
//                               SizedBox(
//                                 width: screenUtils.width(context: context) / 35,
//                               ),
//                               Container(
//                                 alignment: Alignment.centerLeft,
//                                 width:
//                                     screenUtils.width(context: context) / 7.5,
//                                 // color: Colors.green,
//                                 child: appTextWidget(
//                                   textOverflow: TextOverflow.ellipsis,
//                                   context: context,
//                                   text: "+100",
//                                   fontWeight: FontWeight.bold,
//                                   textSize: 13,
//                                 ),
//                               ),
//                             ],
//                           ),
//                         );
//                       },
//                       separatorBuilder: (context, index) {
//                         return SizedBox(
//                           height: screenUtils.height(context: context) / 50,
//                         );
//                       },
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         );
//       },
//     );
//   }
// }
