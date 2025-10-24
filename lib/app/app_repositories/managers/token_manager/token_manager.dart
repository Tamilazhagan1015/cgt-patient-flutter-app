import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

class GuestTokenManager extends GetxController {
  bool _isRefreshing = false;
  Completer<void>? _refreshCompleter;

  Future<void> ensureGuestToken(BuildContext context) async {
    if (_isRefreshing) {
      // Wait for the current refresh to complete
      await _refreshCompleter!.future;
      return;
    }

    _isRefreshing = true;
    _refreshCompleter = Completer();

    try {
      await loginGuestUserToRefreshGuestLoginToken(context: context); // Must save the new token
      _refreshCompleter?.complete();
    } catch (e) {
      _refreshCompleter?.completeError(e);
    } finally {
      _isRefreshing = false;
    }
  }

  Future <void> loginGuestUserToRefreshGuestLoginToken({required BuildContext context}) async {
    try {
      var clientId = BookerApiConfig.clientID.trim();
      var clientSecret = BookerApiConfig.clientSecret.trim();
      var subscriptionKey = BookerApiConfig.subscriptionKey.trim();
      var scope = BookerApiConfig.scope.trim();
      var grantType = BookerApiConfig.grantType.trim();

      var response = await apiService.performAuthenticationPostRequest(
        endpoint: ApiConstants.customerGenerateAuthTokenForUnSignedUserEndpoint,
        headers: {
          "Ocp-Apim-Subscription-Key": subscriptionKey,
        },
        contentType: "application/x-www-form-urlencoded",
        credentials: {
          "client_id": clientId,
          "client_secret": clientSecret,
          "scope": scope,
          "grant_type": grantType,
        },
        successFromJson: (json) => CustomerGuestUserLoginModel.fromJson(json),
      );

      if (context.mounted) {
        if (response.accessToken == null) {
          debugPrint("Login Failed Access Token: ${response.accessToken}");
        } else {
          debugPrint("Guest User Login Access Token: ${response.accessToken}");
          await appPreferences.setGuestLoginAccessToken(guestLoginAccessToken: response.accessToken ?? "No Guest Login Access Token");
        }
      }
    } catch (error) {
      debugPrint("Guest Login Exception: $error");
    }
  }
}
