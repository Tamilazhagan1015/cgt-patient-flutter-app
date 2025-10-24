// App Exports
export 'package:flutter/material.dart';
export 'package:flutter/services.dart';
export 'package:cgt_aesthetics/my_app.dart';
export 'package:flutter/foundation.dart';
export 'package:cgt_aesthetics/default_firebase_options.dart';
export 'package:flutter/gestures.dart';

// Export Third Parties
export 'package:readmore/readmore.dart';
export 'package:get/get.dart';
export 'dart:async';
export 'package:shared_preferences/shared_preferences.dart';
export 'package:fluttertoast/fluttertoast.dart';
export 'package:permission_handler/permission_handler.dart';
export 'package:firebase_core/firebase_core.dart';
export 'package:firebase_messaging/firebase_messaging.dart';
export 'package:flutter_local_notifications/flutter_local_notifications.dart';
export 'package:device_info_plus/device_info_plus.dart';
export 'package:image_picker/image_picker.dart';
export 'package:font_awesome_flutter/font_awesome_flutter.dart';
export 'package:table_calendar/table_calendar.dart';
export 'package:carousel_slider/carousel_slider.dart';
export 'package:cached_network_image/cached_network_image.dart';
export 'package:connectivity_plus/connectivity_plus.dart';
export 'package:smooth_page_indicator/smooth_page_indicator.dart';
export 'package:flutter_secure_storage/flutter_secure_storage.dart';
export 'package:device_calendar/device_calendar.dart';
export 'package:youtube_player_flutter/youtube_player_flutter.dart';
export 'package:url_launcher/url_launcher.dart';
export 'package:flutter_markdown/flutter_markdown.dart';
export 'package:share_plus/share_plus.dart';

// Export Custom widgets
export 'package:cgt_aesthetics/app/app_widgets/app_buttons/app_elevated_button_widget/app_elevated_button_widget.dart';
export 'package:cgt_aesthetics/app/app_widgets/app_buttons/app_outlined_button_widget/app_outlined_button_widget.dart';
export 'package:cgt_aesthetics/app/app_widgets/app_buttons/app_text_button_widget/app_text_button_widget.dart';
export 'package:cgt_aesthetics/app/app_widgets/app_texts/app_text_widget/app_text_widget.dart';
export 'package:cgt_aesthetics/app/app_widgets/app_dialogs/app_permission_dialog_widget/app_permission_dialog_widget.dart';
export 'package:cgt_aesthetics/app/app_widgets/app_text_fields/app_underlined_text_field_widget/app_underlined_text_field_widget.dart';
export 'package:cgt_aesthetics/app/app_widgets/app_texts/app_authentication_rich_text_widget/app_authentication_rich_text_widget.dart';
export 'package:cgt_aesthetics/app/app_widgets/app_bars/app_appbar_widget.dart';
export 'package:cgt_aesthetics/app/app_widgets/app_notifications/app_toast_message_widget/app_toast_message_widget.dart';
export 'package:cgt_aesthetics/app/app_widgets/app_loader_widget/app_loader_widget.dart';
export 'package:cgt_aesthetics/app/app_widgets/appImageWidgets/appNetworkImageWidget/appNetworkImageWidget.dart';
export 'package:cgt_aesthetics/app/app_widgets/app_dialogs/app_delete_confirmation_dialog_widget/app_delete_confirmation_dialog_widget.dart';
export 'package:cgt_aesthetics/app/app_widgets/app_dialogs/app_logout_confirmation_dialog_widget/app_logout_confirmation_dialog_widget.dart';
export 'package:cgt_aesthetics/app/app_widgets/app_dialogs/app_internet_alert_dialog/app_internet_alert_dialog.dart';
export 'package:cgt_aesthetics/app/app_widgets/treatment_card_details_rich_text_widget/treatment_card_details_rich_text_widget.dart';
export 'package:cgt_aesthetics/app/app_widgets/app_dialogs/app_common_dialog_widget/app_common_dialog_widget.dart';

// Export Constant files
export 'package:cgt_aesthetics/app/app_constants/api_constants/api_constants.dart';
export 'package:cgt_aesthetics/app/app_constants/app_colors/app_colors.dart';
export 'package:cgt_aesthetics/app/app_constants/app_fonts/app_fonts.dart';
export 'package:cgt_aesthetics/app/app_constants/app_strings/app_strings.dart';
export 'package:cgt_aesthetics/app/app_constants/regex/regex.dart';
export 'package:cgt_aesthetics/app/app_constants/app_logo/app_logo.dart';
export 'package:cgt_aesthetics/app/app_constants/app_images/app_images.dart';
export 'package:cgt_aesthetics/app/app_constants/app_icons/app_icons.dart';

// Export Repository files
export 'package:cgt_aesthetics/app/app_repositories/local/app_preferences/app_preferences.dart';
export 'package:cgt_aesthetics/app/app_repositories/utils/screen_utils/screen_utils.dart';
export 'package:cgt_aesthetics/app/app_repositories/managers/notification_manager/notification_manager.dart';
export 'package:cgt_aesthetics/app/app_repositories/managers/permission_manager/permission_manager.dart';
export 'package:cgt_aesthetics/app/app_repositories/global/platform_specific/platform_specific.dart';
export 'package:cgt_aesthetics/app/app_repositories/device_information/device_information.dart';
export 'package:cgt_aesthetics/app/app_repositories/common/app_validations/app_validations.dart';
export 'package:cgt_aesthetics/app/app_repositories/common/app_loading_controller/app_loading_controller.dart';
export 'package:cgt_aesthetics/app/app_repositories/network/service/api_service/api_service.dart';
export 'package:cgt_aesthetics/app/app_repositories/local/app_secured_preferences/app_secured_preferences.dart';
export 'package:cgt_aesthetics/app/app_repositories/utils/network_utils/network_utils.dart';
export 'package:cgt_aesthetics/app/app_repositories/managers/token_manager/token_manager.dart';
export 'package:cgt_aesthetics/app/app_repositories/utils/orientation_utils/orientation_utils.dart';

// Export Success Model Files
export 'package:cgt_aesthetics/app/app_repositories/network/models/success_models/customer_login_model/customer_login_model.dart';
export 'package:cgt_aesthetics/app/app_repositories/network/models/success_models/customer_guest_user_login_model/customer_guest_user_login_model.dart';
export 'package:cgt_aesthetics/app/app_repositories/network/models/success_models/customer_sign_up_model/customer_sign_up_model.dart';
export 'package:cgt_aesthetics/app/app_repositories/network/models/success_models/customer_employees_model/customer_employees_model.dart';
export 'package:cgt_aesthetics/app/app_repositories/network/models/success_models/staff_available_dates_model/staff_available_dates_model.dart';
export 'package:cgt_aesthetics/app/app_repositories/network/models/success_models/customer_treatment_model/customer_treatment_model.dart' hide Category;
export 'package:cgt_aesthetics/app/app_repositories/network/models/success_models/customer_logout_model/customer_logout_model.dart';


// Export Error Model Files

// Export Service file

// Export Controller files
export 'package:cgt_aesthetics/app/app_modules/application/services/screens/show_consent_form_screen/controller/show_consent_form_screen_controller.dart';
export 'package:cgt_aesthetics/app/app_modules/application/services/screens/add_ons_screen/controller/add_ons_screen_controller.dart';
export 'package:cgt_aesthetics/app/app_modules/splash_screen/controller/splash_screen_controller.dart';
export 'package:cgt_aesthetics/app/app_modules/onboarding_screen/controller/onboarding_screen_controller.dart';
export 'package:cgt_aesthetics/app/app_modules/authentication/login/screens/controller/login_screen_controller.dart';
export 'package:cgt_aesthetics/app/app_modules/application/services/screens/almost_there_screen/controller/almost_there_screen_controller.dart';
export 'package:cgt_aesthetics/app/app_modules/authentication/sign_up/screens/controller/sign_up_screen_controller.dart';
export 'package:cgt_aesthetics/app/app_modules/application/services/screens/consent_form_screen/controller/consent_form_screen_controller.dart';
export 'package:cgt_aesthetics/app/app_modules/application/services/screens/staff_selection_screen_two/controller/staff_selection_screen_controller.dart';
export 'package:cgt_aesthetics/app/app_modules/no_internet_screen/controller/no_internet_screen_controller.dart';
export 'package:cgt_aesthetics/app/app_modules/application/services/screens/services_list_screen/controller/services_list_screen_controller.dart';
export 'package:cgt_aesthetics/app/app_modules/application/services/screens/service_description_screen/controller/service_description_screen_controller.dart';
export 'package:cgt_aesthetics/app/app_modules/application/services/screens/calender_screen/controller/calender_screen_controller.dart';
export 'package:cgt_aesthetics/app/app_modules/application/services/screens/booking_success_screen/controller/booking_success_screen_controller.dart';
export 'package:cgt_aesthetics/app/app_modules/application/appointments/screens/appointments_history_screen/controller/appointments_history_screen_controller.dart';
export 'package:cgt_aesthetics/app/app_modules/application/appointments/screens/appointments_booked_screen/controller/appointments_booked_screen_controller.dart';
export 'package:cgt_aesthetics/app/app_modules/application/appointments/screens/appointments_completed_screen/controller/appointments_completed_screen_controller.dart';
export 'package:cgt_aesthetics/app/app_modules/application/appointments/screens/appointments_cancelled_screen/controller/appointments_cancelled_screen_controller.dart';
export 'package:cgt_aesthetics/app/app_modules/application/home/screens/home_screen/controller/home_screen_controller.dart';
export 'package:cgt_aesthetics/app/app_modules/application/bot_nav_bar/controller/bot_nav_bar_controller.dart';
export 'package:cgt_aesthetics/app/app_modules/application/user_profile/screens/controller/user_profile_controller.dart';
export 'package:cgt_aesthetics/app/app_modules/authentication/forgot_password/screens/forgot_password_screen/controller/forgot_password_screen_controller.dart';
export 'package:cgt_aesthetics/app/app_modules/authentication/forgot_password/screens/forgot_password_success_screen/controller/forgot_password_success_screen_controller.dart';
export 'package:cgt_aesthetics/app/app_modules/application/loyalty_points/screens/alle_web_view_screen/controller/alle_web_view_screen_controller.dart';
export 'package:cgt_aesthetics/app/app_modules/application/loyalty_points/screens/aspire_web_view_screen/controller/aspire_web_view_screen_controller.dart';
export 'package:cgt_aesthetics/app/app_modules/application/recommendations/screens/controller/recommendations_screen_controller.dart';
export 'package:cgt_aesthetics/app/app_modules/application/youtube_video_for_only_android/controller/youtube_video_for_only_android_controller.dart';
export 'package:cgt_aesthetics/app/app_modules/application/home/screens/non_bookable_screen/controller/non_bookable_screen_controller.dart';
export 'package:cgt_aesthetics/app/app_modules/application/refer_a_friend/screens/invite_policy_screen/controller/invite_policy_screen_controller.dart';
export 'package:cgt_aesthetics/app/app_modules/application/refer_a_friend/screens/rewards/screens/rewards_screen/controller/rewards_screen_controller.dart';
export 'package:cgt_aesthetics/app/app_modules/application/refer_a_friend/screens/rewards/screens/redeem_history_screen/controller/redeem_history_screen_controller.dart';
export 'package:cgt_aesthetics/app/app_modules/application/refer_a_friend/screens/rewards/screens/referral_history_screen/controller/referral_history_screen_controller.dart';
export 'package:cgt_aesthetics/app/app_modules/application/refer_a_friend/screens/rewards/screens/special_rewards_screen/controller/special_rewards_screen_controller.dart';
export 'package:cgt_aesthetics/app/app_modules/application/gift_card/screens/controller/gift_card_screen_controller.dart';
export 'package:cgt_aesthetics/app/app_modules/application/signature_selection/screens/controller/signature_selection_screen_controller.dart';
export 'package:cgt_aesthetics/app/app_modules/application/home/screens/custom_promotions/controller/custom_promotions_controller.dart';

export 'package:cgt_aesthetics/app/app_modules/application/services/screens/global_search_screen/controller/global_search_controller.dart';

// Export Binding files
export 'package:cgt_aesthetics/app/app_modules/application/services/screens/show_consent_form_screen/binding/show_consent_form_screen_binding.dart';
export 'package:cgt_aesthetics/app/app_modules/application/services/screens/add_ons_screen/binding/add_ons_screen_binding.dart';
export 'package:cgt_aesthetics/app/app_modules/splash_screen/binding/splash_screen_binding.dart';
export 'package:cgt_aesthetics/app/app_modules/onboarding_screen/binding/onboarding_screen_binding.dart';
export 'package:cgt_aesthetics/app/app_modules/authentication/login/screens/binding/login_screen_binding.dart';
export 'package:cgt_aesthetics/app/app_modules/application/services/screens/services_list_screen/binding/services_list_screen_binding.dart';
export 'package:cgt_aesthetics/app/app_modules/application/services/screens/almost_there_screen/binding/almost_there_screen_binding.dart';
export 'package:cgt_aesthetics/app/app_modules/authentication/sign_up/screens/binding/sign_up_screen_binding.dart';
export 'package:cgt_aesthetics/app/app_modules/application/services/screens/consent_form_screen/binding/consent_form_screen_binding.dart';
export 'package:cgt_aesthetics/app/app_modules/application/services/screens/staff_selection_screen_two/binding/staff_selection_screen_binding.dart';
export 'package:cgt_aesthetics/app/app_modules/application/services/screens/calender_screen/binding/calender_screen_binding.dart';
export 'package:cgt_aesthetics/app/app_modules/application/services/screens/service_description_screen/binding/service_description_screen_binding.dart';
export 'package:cgt_aesthetics/app/app_modules/application/services/screens/booking_success_screen/binding/booking_success_screen_binding.dart';
export 'package:cgt_aesthetics/app/app_modules/no_internet_screen/binding/no_internet_screen_binding.dart';
export 'package:cgt_aesthetics/app/app_modules/application/appointments/screens/appointments_history_screen/binding/appointments_history_screen_binding.dart';
export 'package:cgt_aesthetics/app/app_modules/application/home/screens/home_screen/binding/home_screen_binding.dart';
export 'package:cgt_aesthetics/app/app_modules/application/bot_nav_bar/binding/bot_nav_bar_binding.dart';
export 'package:cgt_aesthetics/app/app_modules/application/user_profile/screens/binding/user_profile_binding.dart';
export 'package:cgt_aesthetics/app/app_modules/authentication/forgot_password/screens/forgot_password_screen/binding/forgot_password_screen_binding.dart';
export 'package:cgt_aesthetics/app/app_modules/authentication/forgot_password/screens/forgot_password_success_screen/binding/forgot_password_success_screen_binding.dart';
export 'package:cgt_aesthetics/app/app_modules/application/loyalty_points/screens/alle_web_view_screen/binding/alle_web_view_screen_binding.dart';
export 'package:cgt_aesthetics/app/app_modules/application/loyalty_points/screens/aspire_web_view_screen/binding/aspire_web_view_screen_binding.dart';
export 'package:cgt_aesthetics/app/app_modules/application/recommendations/screens/binding/recommendations_screen_binding.dart';
export 'package:cgt_aesthetics/app/app_modules/application/youtube_video_for_only_android/binding/youtube_video_for_only_android_binding.dart';
export 'package:cgt_aesthetics/app/app_modules/application/home/screens/non_bookable_screen/binding/non_bookable_screen_binding.dart';
export 'package:cgt_aesthetics/app/app_modules/application/products/screens/product_screen/binding/products_screen_binding.dart';
export 'package:cgt_aesthetics/app/app_modules/application/refer_a_friend/screens/invite_policy_screen/binding/invite_policy_screen_binding.dart';
export 'package:cgt_aesthetics/app/app_modules/application/refer_a_friend/screens/rewards/screens/rewards_screen/binding/rewards_screen_binding.dart';
export 'package:cgt_aesthetics/app/app_modules/application/signature_selection/screens/binding/signature_selection_screen_binding.dart';
export 'package:cgt_aesthetics/app/app_modules/application/refer_a_friend/screens/rewards/screens/redeem_history_screen/binding/redeem_history_screen_binding.dart';
export 'package:cgt_aesthetics/app/app_modules/application/refer_a_friend/screens/rewards/screens/referral_history_screen/binding/referral_history_screen_binding.dart';
export 'package:cgt_aesthetics/app/app_modules/application/refer_a_friend/screens/rewards/screens/special_rewards_screen/binding/special_rewards_screen_binding.dart';
export 'package:cgt_aesthetics/app/app_modules/application/gift_card/screens/binding/gift_card_screen_binding.dart';
export 'package:cgt_aesthetics/app/app_modules/application/home/screens/custom_promotions/binding/custom_promotions_binding.dart';

export 'package:cgt_aesthetics/app/app_modules/application/services/screens/global_search_screen/binding/global_search_screen_binding.dart';

// Export View files
export 'package:cgt_aesthetics/app/app_modules/application/services/screens/show_consent_form_screen/view/show_consent_form_screen_view.dart';
export 'package:cgt_aesthetics/app/app_modules/application/services/screens/add_ons_screen/view/add_ons_screen_view.dart';
export 'package:cgt_aesthetics/app/app_modules/splash_screen/view/splash_screen_view.dart';
export 'package:cgt_aesthetics/app/app_modules/onboarding_screen/view/onboarding_screen_view.dart';
export 'package:cgt_aesthetics/app/app_modules/authentication/login/screens/view/login_screen_view.dart';
export 'package:cgt_aesthetics/app/app_modules/application/services/screens/services_list_screen/view/services_list_screen_view.dart';
export 'package:cgt_aesthetics/app/app_modules/application/services/screens/almost_there_screen/view/almost_there_screen_view.dart';
export 'package:cgt_aesthetics/app/app_modules/authentication/sign_up/screens/view/sign_up_screen_view.dart';
export 'package:cgt_aesthetics/app/app_modules/application/services/screens/consent_form_screen/view/consent_form_screen_view.dart';
export 'package:cgt_aesthetics/app/app_modules/application/services/screens/staff_selection_screen_two/view/staff_selection_screen_view.dart';
export 'package:cgt_aesthetics/app/app_modules/application/services/screens/calender_screen/view/calender_screen_view.dart';
export 'package:cgt_aesthetics/app/app_modules/application/services/screens/service_description_screen/view/service_description_screen_view.dart';
export 'package:cgt_aesthetics/app/app_modules/application/services/screens/booking_success_screen/view/booking_success_screen_view.dart';
export 'package:cgt_aesthetics/app/app_modules/no_internet_screen/view/no_internet_screen_view.dart';
export 'package:cgt_aesthetics/app/app_modules/application/appointments/screens/appointments_history_screen/view/appointments_history_screen_view.dart';
export 'package:cgt_aesthetics/app/app_modules/application/bot_nav_bar/view/bot_nav_bar_view.dart';
export 'package:cgt_aesthetics/app/app_modules/application/appointments/screens/appointments_booked_screen/view/appointments_booked_screen_view.dart';
export 'package:cgt_aesthetics/app/app_modules/application/home/screens/home_screen/view/home_screen_view.dart';
export 'package:cgt_aesthetics/app/app_modules/application/products/screens/product_screen/view/products_screen_view.dart';
export 'package:cgt_aesthetics/app/app_modules/application/user_profile/screens/view/user_profile_view.dart';
export 'package:cgt_aesthetics/app/app_modules/authentication/forgot_password/screens/forgot_password_screen/view/forgot_password_screen_view.dart';
export 'package:cgt_aesthetics/app/app_modules/authentication/forgot_password/screens/forgot_password_success_screen/view/forgot_password_success_screen_view.dart';
export 'package:cgt_aesthetics/app/app_modules/application/loyalty_points/screens/alle_web_view_screen/view/alle_web_view_screen_view.dart';
export 'package:cgt_aesthetics/app/app_modules/application/loyalty_points/screens/aspire_web_view_screen/view/aspire_web_view_screen_view.dart';
export 'package:cgt_aesthetics/app/app_modules/application/recommendations/screens/view/recommendations_screen_view.dart';
export 'package:cgt_aesthetics/app/app_modules/application/youtube_video_for_only_android/view/youtube_video_for_only_android_view.dart';
export 'package:cgt_aesthetics/app/app_modules/application/home/screens/non_bookable_screen/view/non_bookable_screen_view.dart';
export 'package:cgt_aesthetics/app/app_modules/application/refer_a_friend/screens/invite_policy_screen/view/invite_policy_screen_view.dart';
export 'package:cgt_aesthetics/app/app_modules/application/refer_a_friend/screens/rewards/screens/rewards_screen/view/rewards_screen_view.dart';
export 'package:cgt_aesthetics/app/app_modules/application/signature_selection/screens/view/signature_selection_view.dart';
export 'package:cgt_aesthetics/app/app_modules/application/refer_a_friend/screens/rewards/screens/redeem_history_screen/view/redeem_history_screen_view.dart';
export 'package:cgt_aesthetics/app/app_modules/application/refer_a_friend/screens/rewards/screens/referral_history_screen/view/referral_history_screen_view.dart';
export 'package:cgt_aesthetics/app/app_modules/application/refer_a_friend/screens/rewards/screens/special_rewards_screen/view/special_rewards_screen_view.dart';
export 'package:cgt_aesthetics/app/app_modules/application/gift_card/screens/view/gift_card_screen_view.dart';
export 'package:cgt_aesthetics/app/app_modules/application/home/screens/custom_promotions/view/custom_promotions_view.dart';

export 'package:cgt_aesthetics/app/app_modules/application/services/screens/global_search_screen/view/global_search_view.dart';

// Export Route files
export 'package:cgt_aesthetics/app/app_routes/app_routes.dart';
export 'package:cgt_aesthetics/app/app_routes/app_pages.dart';

// Booker API Config
export 'package:cgt_aesthetics/app/booker_api_config/booker_api_config.dart';

