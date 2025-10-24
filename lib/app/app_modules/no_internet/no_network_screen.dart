import 'package:cgt_aesthetics/app/app_modules/no_internet/connectivity_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NoNetworkScreen extends GetView<ConnectivityController> {
  const NoNetworkScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.wifi_off,
              size: 100,
              color: Colors.grey[400],
            ),
            const SizedBox(height: 20),
            Text(
              'No Internet Connection',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 10),
            Text(
              'Please check your internet connection and try again',
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),
            Obx(() => controller.isConnected.value
                ? const CircularProgressIndicator()
                : ElevatedButton(
                    onPressed: () => controller.checkConnectivity(),
                    child: const Text('Retry'),
                  )),
          ],
        ),
      ),
    );
  }
}