import 'dart:convert';
import 'dart:io';
import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';
import 'package:http/http.dart' as http;

var apiService = ApiService.apiService;

class ApiService {
  ApiService._();

  static final ApiService apiService = ApiService._();

  static const Duration defaultTimeout = Duration(seconds: 60);

  Future<T> performCustomGetRequest<T>({
    required BuildContext context,
    required String endpoint,
    required T Function(dynamic) successFromJson,
    Map<String, String>? headers,
    T Function(Map<String, dynamic>)? errorFromJson,
    bool retrying = false, // 🔁 to avoid infinite retry loop
  }) async {
    final url = endpoint;
    final uri = Uri.parse(url);

    debugPrint("API Endpoint: $endpoint");
    debugPrint("Full URL: $url");

    try {
      // final response = await http.get(uri).timeout(defaultTimeout);
      final response =
          await http.get(uri, headers: headers).timeout(defaultTimeout);

      // 🔐 Check for unauthorized status
      if (context.mounted) {
        if (response.statusCode == 401 && !retrying) {
          debugPrint("GET Method 401 Error");

          // Refresh guest token
          final tokenManager = Get.find<GuestTokenManager>();
          await tokenManager.ensureGuestToken(context);
          if (context.mounted) {
            await Get.put(AlmostThereScreenController())
                .loginUserToRefreshLoginAccessToken(context: context);
          }

          debugPrint("GET Method 401 Error ensureGuestToken");

          // Retry the request once after refreshing
          if (context.mounted) {
            return await performCustomGetRequest(
              context: context,
              endpoint: endpoint,
              successFromJson: successFromJson,
              errorFromJson: errorFromJson,
              retrying: true,
            );
          }
        }

        // Handle 502 Bad Gateway
        if (response.statusCode == 502) {
          debugPrint("502 Bad Gateway");
          //
          // // 🧾 Show snackbar/toast/dialog
          // ScaffoldMessenger.of(context).showSnackBar(
          //   const SnackBar(
          //     content: Text("This service has no description."),
          //     duration: Duration(seconds: 3),
          //   ),
          // );

          // ⬅️ Navigate back
          // Future.delayed(const Duration(seconds: 1), () {
          //   if (Navigator.canPop(context)) {
          //     Navigator.pop(context);
          //   }
          // });

          // Return a fallback error object or throw if needed
          return errorFromJson != null
              ? errorFromJson({"success": false, "message": "502 Bad Gateway"})
              : throw Exception("502 Bad Gateway");
        }
      }

      // ✅ Handle valid response
      if (response.statusCode >= 200 && response.statusCode < 300) {
        if (response.bodyBytes.isNotEmpty) {
          // ✅ Decode using UTF-8 to fix character encoding issues
          var decodedBody = utf8.decode(response.bodyBytes);
          var decodedResponse = jsonDecode(decodedBody);
          return successFromJson(decodedResponse);
        } else {
          throw Exception("Empty response body");
        }
      } else {
        throw Exception("HTTP Error: ${response.statusCode}");
      }
    } on TimeoutException {
      print(" performCustomGetRequest: API Timed Out");

      appCommonDialogWidget(
          context: context, content: "Please try again later.");
      return errorFromJson != null
          ? errorFromJson({"success": false, "message": "Request timed out."})
          : throw Exception("Request timed out.");
    } catch (error) {
      return errorFromJson != null
          ? errorFromJson(
              {"success": false, "message": "An error occurred: $error"})
          : throw Exception("An error occurred: $error");
    }
  }

  Future<T> simpleGetRequest<T>({
    required String endpoint,
    required T Function(dynamic) successFromJson, // <--- accept any decoded type
    T Function(dynamic)? errorFromJson,           // <--- accept any decoded type
  }) async {
    final url = Uri.parse(endpoint);

    try {
      final response = await http
          .get(
          url,
          headers: {"Content-Type": "application/json"}
      )
          .timeout(defaultTimeout);

      final responseJson = json.decode(response.body);

      if (response.statusCode >= 200 && response.statusCode < 300) {
        return successFromJson(responseJson); // <--- now works for List or Map
      } else {
        if (errorFromJson != null) {
          return errorFromJson(responseJson);
        } else {
          throw Exception('Error: ${response.statusCode} ${response.body}');
        }
      }
    } on TimeoutException {
      return errorFromJson != null
          ? errorFromJson({"success": false, "message": "Request timed out."})
          : throw Exception("Request timed out.");
    } catch (error) {
      return errorFromJson != null
          ? errorFromJson({
        "success": false,
        "message": "An error occurred: $error",
      })
          : throw Exception("An error occurred: $error");
    }
  }

  Future<T> performGetRequest<T>({
    required BuildContext context,
    required String endpoint,
    Map<String, dynamic>? queryParams,
    required Map<String, dynamic> headers,
    required T Function(dynamic) successFromJson,
    T Function(Map<String, dynamic>)? errorFromJson,
    bool retrying = false, // 🔁 to avoid infinite retry loop
  }) async {
    final url = "${ApiConstants.baseUrl}$endpoint";
    final uri = Uri.parse(url).replace(queryParameters: queryParams);

    debugPrint("API Endpoint: $endpoint");
    debugPrint("Full URL: $url");
    try {
      Map<String, String> requestHeaders =
          headers.map((key, value) => MapEntry(key, value.toString()));
      requestHeaders.putIfAbsent("Content-Type", () => "application/json");

      final response =
          await http.get(uri, headers: requestHeaders).timeout(defaultTimeout);

      // 🔐 Check for unauthorized status
      if (context.mounted) {
        if (response.statusCode == 401 && !retrying) {
          debugPrint("GET Method 401 Error");

          // Refresh guest token
          final tokenManager = Get.find<GuestTokenManager>();
          await tokenManager.ensureGuestToken(context);
          if (context.mounted) {
            await Get.put(AlmostThereScreenController())
                .loginUserToRefreshLoginAccessToken(context: context);
          }
          debugPrint("GET Method 401 Error ensureGuestTokenr");
          // Retry the request once after refreshing
          if (context.mounted) {
            return await performGetRequest(
              context: context,
              endpoint: endpoint,
              queryParams: queryParams,
              headers: headers,
              successFromJson: successFromJson,
              errorFromJson: errorFromJson,
              retrying: true,
            );
          }
        }
      }

      // ✅ Handle valid response
      if (response.statusCode >= 200 && response.statusCode < 300) {
        if (response.body.isNotEmpty) {
          var decodedResponse = jsonDecode(response.body);
          return successFromJson(decodedResponse);
        } else {
          throw Exception("Empty response body");
        }
      } else {
        throw Exception("HTTP Error: ${response.statusCode}");
      }
    } on TimeoutException {
      print("performGetRequest: API Timed Out");

      appCommonDialogWidget(
          context: context, content: "Please try again later.");
      return errorFromJson != null
          ? errorFromJson({"success": false, "message": "Request timed out."})
          : throw Exception("Request timed out.");
    } catch (error) {
      return errorFromJson != null
          ? errorFromJson(
              {"success": false, "message": "An error occurred: $error"})
          : throw Exception("An error occurred: $error");
    }
  }

  Future<T> simplePostRequest<T>({
    required String endpoint,
    Map<String, String>? headers,
    Map<String, dynamic>? payload,
    required T Function(Map<String, dynamic>) successFromJson,
    T Function(Map<String, dynamic>)? errorFromJson,
  }) async {
    final url = Uri.parse("$endpoint");

    try {
      final Map<String, String> requestHeaders = {
        "Content-Type": "application/json",
      };

      // Merge custom headers if provided
      if (headers != null) {
        requestHeaders.addAll(headers);
      }
      final response = await http
          .post(
            url,
            headers: requestHeaders,
            body: json.encode(payload),
          )
          .timeout(defaultTimeout);

      final responseJson = json.decode(response.body);

      if (response.statusCode >= 200 && response.statusCode < 300) {
        return successFromJson(responseJson);
      } else {
        if (errorFromJson != null) {
          return errorFromJson(responseJson);
        } else {
          throw Exception('Error: ${response.statusCode} ${response.body}');
        }
      }
    } on TimeoutException {
      return errorFromJson != null
          ? errorFromJson({"success": false, "message": "Request timed out."})
          : throw Exception("Request timed out.");
    } catch (error) {
      return errorFromJson != null
          ? errorFromJson(
              {"success": false, "message": "An error occurred: $error"})
          : throw Exception("An error occurred: $error");
    }
  }

  Future<T> performPostRequest<T>({
    required String endpoint,
    Map<String, dynamic>? payload,
    Map<String, dynamic>? headers,
    Map<String, File>? files,
    Map<String, String>? queryParams,
    required T Function(Map<String, dynamic>) successFromJson,
    T Function(Map<String, dynamic>)? errorFromJson,
    String contentType = "application/json",
    required BuildContext context, // Add context parameter for token refresh
    bool retry = true, // To avoid infinite retry loop
  }) async {
    var url = "${ApiConstants.baseUrl}$endpoint";
    Uri uri = Uri.parse(url);
    if (queryParams != null && queryParams.isNotEmpty) {
      uri = uri.replace(queryParameters: queryParams);
    }

    try {
      Map<String, String> requestHeaders =
          headers?.map((key, value) => MapEntry(key, value.toString())) ?? {};
      requestHeaders["Content-Type"] = contentType;

      if (files != null && files.isNotEmpty) {
        var request = http.MultipartRequest('POST', uri);
        request.headers.addAll(requestHeaders);

        if (payload != null) {
          payload.forEach((key, value) {
            request.fields[key] = value.toString();
          });
        }

        for (var entry in files.entries) {
          request.files.add(
            await http.MultipartFile.fromPath(entry.key, entry.value.path),
          );
        }

        var streamedResponse = await request.send().timeout(defaultTimeout);
        var response = await http.Response.fromStream(streamedResponse);
        if (context.mounted) {
          if (response.statusCode == 401 && retry) {
            // Refresh token
            await Get.find<GuestTokenManager>().ensureGuestToken(context);
            // Retry request once
            if (context.mounted) {
              return await performPostRequest(
                endpoint: endpoint,
                payload: payload,
                headers: headers,
                files: files,
                queryParams: queryParams,
                successFromJson: successFromJson,
                errorFromJson: errorFromJson,
                contentType: contentType,
                context: context,
                retry: false,
              );
            }
          }
        }
        return _handleResponse(response, successFromJson, errorFromJson);
      }

      // Handle x-www-form-urlencoded
      String requestBody;
      if (contentType == "application/x-www-form-urlencoded") {
        requestBody = payload?.entries
                .map((e) =>
                    '${Uri.encodeComponent(e.key)}=${Uri.encodeComponent(e.value.toString())}')
                .join('&') ??
            "";
      } else {
        requestBody = json.encode(payload ?? {});
      }

      http.Response response = await http
          .post(uri, headers: requestHeaders, body: requestBody)
          .timeout(defaultTimeout);

      if (context.mounted) {
        if (response.statusCode == 401 && retry) {
          debugPrint("POST Method401 Error");
          // Refresh token
          await Get.find<GuestTokenManager>().ensureGuestToken(context);
          debugPrint("POST Method 401 Error ensureGuestToken");

          // Retry once
          if (context.mounted) {
            return await performPostRequest(
              endpoint: endpoint,
              payload: payload,
              headers: headers,
              files: files,
              queryParams: queryParams,
              successFromJson: successFromJson,
              errorFromJson: errorFromJson,
              contentType: contentType,
              context: context,
              retry: false,
            );
          }
        }
      }

      return _handleResponse(response, successFromJson, errorFromJson);
    } on TimeoutException {
      print("performPostRequest: API Timed Out");

      appCommonDialogWidget(
          context: context, content: "Please try again later.");
      return errorFromJson != null
          ? errorFromJson({"success": false, "message": "Request timed out."})
          : throw Exception("Request timed out.");
    } /*on SocketException catch (_) {
      appToastMessageWidget(message: "No internet connection. Please check your network.", context: Get.context!);
      return errorFromJson != null
          ? errorFromJson({"success": false, "message": "No internet connection."})
          : throw Exception("No internet connection.");
    }*/
    catch (error) {
      return errorFromJson != null
          ? errorFromJson(
              {"success": false, "message": "An error occurred: $error"})
          : throw Exception("An error occurred: $error");
    }
  }

/*  Future<T> performPutRequest<T>({
    required String endpoint,
    Map<String, dynamic>? payload,
    Map<String, dynamic>? headers,
    Map<String, File>? files,
    Map<String, String>? queryParams,
    required T Function(Map<String, dynamic>) successFromJson,
    T Function(Map<String, dynamic>)? errorFromJson,
    String contentType = "application/json",
    required BuildContext context, // Add context parameter for token refresh
    bool retry = true, // To avoid infinite retry loop
  }) async {
    var url = "${ApiConstants.baseUrl}$endpoint";
    Uri uri = Uri.parse(url);
    if (queryParams != null && queryParams.isNotEmpty) {
      uri = uri.replace(queryParameters: queryParams);
    }

    try {
      Map<String, String> requestHeaders =
          headers?.map((key, value) => MapEntry(key, value.toString())) ?? {};
      requestHeaders["Content-Type"] = contentType;

      if (files != null && files.isNotEmpty) {
        var request = http.MultipartRequest('PUT', uri);
        request.headers.addAll(requestHeaders);

        if (payload != null) {
          payload.forEach((key, value) {
            request.fields[key] = value.toString();
          });
        }

        for (var entry in files.entries) {
          request.files.add(
            await http.MultipartFile.fromPath(entry.key, entry.value.path),
          );
        }

        var streamedResponse = await request.send().timeout(defaultTimeout);
        var response = await http.Response.fromStream(streamedResponse);
        if (context.mounted) {
          if (response.statusCode == 401 && retry) {
            // Refresh token

            await Get.find<GuestTokenManager>().ensureGuestToken(context);
            // Retry request once
            if (context.mounted) {
              return await performPutRequest(
                endpoint: endpoint,
                payload: payload,
                headers: headers,
                files: files,
                queryParams: queryParams,
                successFromJson: successFromJson,
                errorFromJson: errorFromJson,
                contentType: contentType,
                context: context,
                retry: false,
              );
            }
          }
        }
        return _handleResponse(response, successFromJson, errorFromJson);
      }

      // Handle x-www-form-urlencoded
      String requestBody;
      if (contentType == "application/x-www-form-urlencoded") {
        requestBody = payload?.entries
                .map((e) =>
                    '${Uri.encodeComponent(e.key)}=${Uri.encodeComponent(e.value.toString())}')
                .join('&') ??
            "";
      } else {
        requestBody = json.encode(payload ?? {});
      }

      http.Response response = await http
          .put(uri, headers: requestHeaders, body: requestBody)
          .timeout(defaultTimeout);

      if (context.mounted) {
        if (response.statusCode == 401 && retry) {
          debugPrint("POST Method401 Error");
          // Refresh token
          await Get.find<GuestTokenManager>().ensureGuestToken(context);
          debugPrint("POST Method 401 Error ensureGuestToken");

          // Retry once
          if (context.mounted) {
            return await performPutRequest(
              endpoint: endpoint,
              payload: payload,
              headers: headers,
              files: files,
              queryParams: queryParams,
              successFromJson: successFromJson,
              errorFromJson: errorFromJson,
              contentType: contentType,
              context: context,
              retry: false,
            );
          }
        }
      }

      return _handleResponse(response, successFromJson, errorFromJson);
    } on TimeoutException {
      appCommonDialogWidget(
          context: context, content: "Please try again later.");
      return errorFromJson != null
          ? errorFromJson({"success": false, "message": "Request timed out."})
          : throw Exception("Request timed out.");
    } */ /*on SocketException catch (_) {
      appToastMessageWidget(message: "No internet connection. Please check your network.", context: Get.context!);
      return errorFromJson != null
          ? errorFromJson({"success": false, "message": "No internet connection."})
          : throw Exception("No internet connection.");
    }*/ /*
    catch (error) {
      return errorFromJson != null
          ? errorFromJson(
              {"success": false, "message": "An error occurred: $error"})
          : throw Exception("An error occurred: $error");
    }
  }*/

  Future<T> performPutRequest<T>({
    required String endpoint,
    Map<String, dynamic>? payload,
    Map<String, dynamic>? headers,
    Map<String, File>? files,
    Map<String, String>? queryParams,
    required T Function(Map<String, dynamic>) successFromJson,
    T Function(Map<String, dynamic>)? errorFromJson,
    String contentType = "application/json",
    required BuildContext context,
    bool retry = true,
  }) async {
    var url = "${ApiConstants.baseUrl}$endpoint";
    Uri uri = Uri.parse(url);

    if (queryParams != null && queryParams.isNotEmpty) {
      uri = uri.replace(queryParameters: queryParams);
    }

    try {
      Map<String, String> requestHeaders =
          headers?.map((key, value) => MapEntry(key, value.toString())) ?? {};
      requestHeaders["Content-Type"] = contentType;

      if (files != null && files.isNotEmpty) {
        var request = http.MultipartRequest('PUT', uri);
        request.headers.addAll(requestHeaders);

        if (payload != null) {
          payload.forEach((key, value) {
            request.fields[key] = value.toString();
          });
        }

        for (var entry in files.entries) {
          request.files.add(
              await http.MultipartFile.fromPath(entry.key, entry.value.path));
        }

        var streamedResponse = await request.send().timeout(defaultTimeout);
        var response = await http.Response.fromStream(streamedResponse);

        if (context.mounted && response.statusCode == 401 && retry) {
          await Get.find<GuestTokenManager>().ensureGuestToken(context);
          if (context.mounted) {
            return await performPutRequest(
              endpoint: endpoint,
              payload: payload,
              headers: headers,
              files: files,
              queryParams: queryParams,
              successFromJson: successFromJson,
              errorFromJson: errorFromJson,
              contentType: contentType,
              context: context,
              retry: false,
            );
          }
        }

        return _handleResponse(response, successFromJson, errorFromJson);
      }

      String requestBody;
      if (contentType == "application/x-www-form-urlencoded") {
        requestBody = payload?.entries
                .map((e) =>
                    '${Uri.encodeComponent(e.key)}=${Uri.encodeComponent(e.value.toString())}')
                .join('&') ??
            "";
      } else {
        requestBody = json.encode(payload ?? {});
      }

      http.Response response = await http
          .put(uri, headers: requestHeaders, body: requestBody)
          .timeout(defaultTimeout);

      if (context.mounted && response.statusCode == 401 && retry) {
        await Get.find<GuestTokenManager>().ensureGuestToken(context);
        if (context.mounted) {
          return await performPutRequest(
            endpoint: endpoint,
            payload: payload,
            headers: headers,
            files: files,
            queryParams: queryParams,
            successFromJson: successFromJson,
            errorFromJson: errorFromJson,
            contentType: contentType,
            context: context,
            retry: false,
          );
        }
      }

      return _handleResponse(response, successFromJson, errorFromJson);
    } on TimeoutException {
      print("performPutRequest: API Timed Out");

      appCommonDialogWidget(
          context: context, content: "Please try again later.");
      return errorFromJson != null
          ? errorFromJson({"success": false, "message": "Request timed out."})
          : throw Exception("Request timed out.");
    } catch (error) {
      return errorFromJson != null
          ? errorFromJson(
              {"success": false, "message": "An error occurred: $error"})
          : throw Exception("An error occurred: $error");
    }
  }

  Future<T> performDeleteRequest<T>({
    required String endpoint,
    Map<String, dynamic>? requestBody,
    required T Function(Map<String, dynamic>) successFromJson,
    required T Function(Map<String, dynamic>) errorFromJson,
  }) async {
    var url = "${ApiConstants.baseUrl}$endpoint";
    Uri uri = Uri.parse(url);

    var bearerToken = appPreferences.getAccessToken();

    if (bearerToken == null) {
      return errorFromJson({
        "success": false,
        "message": "Authorization token is missing.",
      });
    }

    Map<String, String> headers = {
      "Content-Type": "application/json",
      "Authorization": "Bearer $bearerToken",
    };

    try {
      String body = json.encode(requestBody);

      http.Request request = http.Request("DELETE", uri)
        ..headers.addAll(headers)
        ..body = body;

      http.Response response =
          await http.Response.fromStream(await request.send())
              .timeout(defaultTimeout);

      Map<String, dynamic> serverResponse = json.decode(response.body);

      if (response.statusCode == 200) {
        return successFromJson(serverResponse);
      } else {
        return errorFromJson(serverResponse);
      }
    } on TimeoutException catch (_) {
      print("performDeleteRequest: API Timed Out");

      appCommonDialogWidget(
          context: Get.context!, content: "Please try again later.");
      return errorFromJson({
        "success": false,
        "message": "Request timed out.",
      });
    } catch (error) {
      return errorFromJson(
        {"success": false, "message": "An error occurred: $error"},
      );
    }
  }

  Future<T> performPatchRequest<T>({
    required String endpoint,
    Map<String, dynamic>? requestBody,
    Map<String, File>? files,
    required T Function(Map<String, dynamic>) successFromJson,
    required T Function(Map<String, dynamic>) errorFromJson,
  }) async {
    var url = "${ApiConstants.baseUrl}$endpoint";
    Uri uri = Uri.parse(url);

    var bearerToken = await appPreferences.getAccessToken();

    if (bearerToken == null) {
      return errorFromJson({
        "success": false,
        "message": "Authorization token is missing.",
      });
    }

    try {
      Map<String, String> headers = {
        "Authorization": "Bearer $bearerToken",
      };

      if (files != null && files.isNotEmpty) {
        var request = http.MultipartRequest('PATCH', uri);
        request.headers.addAll(headers);

        if (requestBody != null) {
          requestBody.forEach((key, value) {
            request.fields[key] = value.toString();
          });
        }

        for (var entry in files.entries) {
          var fileKey = entry.key;
          var file = entry.value;

          request.files.add(
            await http.MultipartFile.fromPath(
              fileKey,
              file.path,
            ),
          );
        }

        var streamedResponse = await request.send().timeout(defaultTimeout);
        var response = await http.Response.fromStream(streamedResponse);

        Map<String, dynamic> serverResponse = json.decode(response.body);
        if (response.statusCode == 200) {
          return successFromJson(serverResponse);
        } else {
          return errorFromJson(serverResponse);
        }
      } else {
        headers["Content-Type"] = "application/json";

        http.Response response = await http
            .patch(
              uri,
              headers: headers,
              body: json.encode(requestBody ?? {}),
            )
            .timeout(defaultTimeout);

        Map<String, dynamic> serverResponse = json.decode(response.body);
        if (response.statusCode == 200) {
          return successFromJson(serverResponse);
        } else {
          return errorFromJson(serverResponse);
        }
      }
    } on TimeoutException catch (_) {
      print("performPatchRequest: API Timed Out");

      appCommonDialogWidget(
          context: Get.context!, content: "Please try again later.");
      return errorFromJson({
        "success": false,
        "message": "Request timed out.",
      });
    } catch (error) {
      return errorFromJson({
        "success": false,
        "message": "An error occurred: $error",
      });
    }
  }

  Future<T> performAuthenticationPostRequest<T>({
    required String endpoint,
    Map<String, dynamic>? credentials,
    Map<String, dynamic>? headers,
    Map<String, File>? files,
    required T Function(Map<String, dynamic>) successFromJson,
    T Function(Map<String, dynamic>)? errorFromJson,
    String contentType = "application/json",
  }) async {
    var url = "${ApiConstants.baseUrl}$endpoint";
    Uri uri = Uri.parse(url);

    try {
      Map<String, String> requestHeaders =
          headers?.map((key, value) => MapEntry(key, value.toString())) ?? {};
      requestHeaders["Content-Type"] = contentType;

      if (files != null && files.isNotEmpty) {
        var request = http.MultipartRequest('POST', uri);
        request.headers.addAll(requestHeaders);

        if (credentials != null) {
          credentials.forEach((key, value) {
            request.fields[key] = value.toString();
          });
        }

        for (var entry in files.entries) {
          request.files.add(
            await http.MultipartFile.fromPath(entry.key, entry.value.path),
          );
        }

        var streamedResponse = await request.send().timeout(defaultTimeout);
        var response = await http.Response.fromStream(streamedResponse);

        return _handleResponse(response, successFromJson, errorFromJson);
      }

      // Handle x-www-form-urlencoded
      String requestBody;
      if (contentType == "application/x-www-form-urlencoded") {
        requestBody = credentials?.entries
                .map((e) =>
                    '${Uri.encodeComponent(e.key)}=${Uri.encodeComponent(e.value.toString())}')
                .join('&') ??
            "";
      } else {
        // Default: application/json
        requestBody = json.encode(credentials ?? {});
      }

      http.Response response = await http
          .post(uri, headers: requestHeaders, body: requestBody)
          .timeout(defaultTimeout);

      return _handleResponse(response, successFromJson, errorFromJson);
    } on TimeoutException {
      print("performAuthenticationPostRequest: API Timed Out");
      appCommonDialogWidget(
          context: Get.context!, content: "Please try again later.");

      return errorFromJson != null
          ? errorFromJson({"success": false, "message": "Request timed out."})
          : throw Exception("Request timed out.");
    } catch (error) {
      return errorFromJson != null
          ? errorFromJson(
              {"success": false, "message": "An error occurred: $error"})
          : throw Exception("An error occurred: $error");
    }
  }

  // Helper function to handle response
/*  T _handleResponse<T>(
      http.Response response,
      T Function(Map<String, dynamic>) successFromJson,
      T Function(Map<String, dynamic>)? errorFromJson,
      ) {
    try {
      final contentType = response.headers['content-type'] ?? '';
      if (response.statusCode >= 200 && response.statusCode < 300) {
        if (contentType.contains("application/json")) {
          final decoded = json.decode(response.body) as Map<String, dynamic>;
          return successFromJson(decoded);
        } else {
          throw Exception("Unexpected response format (not JSON)");
        }
      } else {
        if (contentType.contains("application/json")) {
          final decoded = json.decode(response.body) as Map<String, dynamic>;
          return errorFromJson != null
              ? errorFromJson(decoded)
              : throw Exception("Request failed: ${response.statusCode}");
        } else {
          final errorMsg = "Server returned non-JSON error: ${response.body}";
          return errorFromJson != null
              ? errorFromJson({"success": false, "message": errorMsg})
              : throw Exception(errorMsg);
        }
      }
    } catch (e) {
      throw Exception("Failed to parse response: $e");
    }
  }*/

  T _handleResponse<T>(
      http.Response response,
      T Function(Map<String, dynamic>) successFromJson,
      T Function(Map<String, dynamic>)? errorFromJson) {
    Map<String, dynamic> serverResponse = json.decode(response.body);
    if (response.statusCode == 200 || response.statusCode == 201) {
      return successFromJson(serverResponse);
    } else {
      return errorFromJson != null
          ? errorFromJson(serverResponse)
          : throw Exception(serverResponse["message"] ?? "An error occurred");
    }
  }
}




// GUEST LOGIN METHOD TO REFRESH THE ACCESS TOKEN EVERY 30 MINUTES
// class AuthTokenRefreshService {
//   Timer? _refreshTimer;
//
//   void startTokenRefreshTimer(BuildContext context) {
//     // Call once immediately on start
//     loginGuestUser(context: context);
//     debugPrint("Token Triggered when splash screen appears");
//
//
//     // Refresh every 29 minutes
//     // _refreshTimer = Timer.periodic(const Duration(minutes: 1), (_) {
//     //   loginGuestUser(context: context);
//     //   debugPrint("Refreshing the token...");
//     // });
//   }
//
//   void loginGuestUser({required BuildContext context}) async {
//     try {
//       var clientId = BookerApiConfig.clientID.trim();
//       var clientSecret = BookerApiConfig.clientSecret.trim();
//       var subscriptionKey = BookerApiConfig.subscriptionKey.trim();
//       var scope = BookerApiConfig.scope.trim();
//       var grantType = BookerApiConfig.grantType.trim();
//
//       var response = await apiService.performAuthenticationPostRequest(
//         endpoint: ApiConstants.customerGenerateAuthTokenForUnSignedUserEndpoint,
//         headers: {
//           "Ocp-Apim-Subscription-Key": subscriptionKey,
//         },
//         contentType: "application/x-www-form-urlencoded",
//         credentials: {
//           "client_id": clientId,
//           "client_secret": clientSecret,
//           "scope": scope,
//           "grant_type": grantType,
//         },
//         successFromJson: (json) => CustomerGuestUserLoginModel.fromJson(json),
//       );
//
//       if (context.mounted) {
//         if (response.accessToken == null) {
//           debugPrint("Login Failed Access Token: ${response.accessToken}");
//           appToastMessageWidget(
//             context: context,
//             message: AppStrings.onboardingScreenGuestLoginAPIFailureResponseText,
//             messageSize: 14,
//
//           );
//         } else {
//           debugPrint("Guest User Login Access Token: ${response.accessToken}");
//           await appPreferences.setAccessToken(accessToken: response.accessToken ?? "No Access Token");
//           await appPreferences.setGuestLoginAccessToken(guestLoginAccessToken: response.accessToken ?? "No Guest Login Access Token");
//         }
//       }
//     } catch (error) {
//       debugPrint("Guest Login Exception: $error");
//     }
//   }
//
// }