import 'dart:developer';
import 'package:ezzalarab/main.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:ezzalarab/constants/app_pages_names.dart';

class DeepLinkService {
  static const MethodChannel _channel = MethodChannel("app.links/channel");

  static bool _initialized = false;

  static void init() {
    log("🔥 DeepLinkService.init() CALLED");

    if (_initialized) {
      log("⚠️ DeepLinkService already initialized");
      return;
    }
    _initialized = true;

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      log("🔥 WidgetsBinding post frame: checking initial link...");

      try {
        final String? initialLink = await _safeInvoke('getInitialLink');
        log("🔥 initial link from NATIVE = $initialLink");

        if (initialLink != null) _handleLink(initialLink);
      } catch (e) {
        log("❌ Error getting initial link: $e");
      }

      log("🔥 Setting link listener...");
      _channel.setMethodCallHandler((call) async {
        log("🔥 METHOD CALL RECEIVED from native: ${call.method}");
        log("🔥 Arguments: ${call.arguments}");

        if (call.method == 'onLinkReceived') {
          final link = call.arguments as String?;
          if (link != null) _handleLink(link);
        }
      });
    });
  }

  static Future<String?> _safeInvoke(String method) async {
    try {
      log("================111111111=========================");
      return await _channel.invokeMethod(method);
    } on MissingPluginException {
      // Native side not ready yet
      return null;
    }
  }

  static void _handleLink(String url) {
    log("🚀 HANDLE LINK: $url");

    final uri = Uri.parse(url);
    log("🔍 Parsed URI segments: ${uri.pathSegments}");

    final segments = uri.pathSegments;
    if (segments.isEmpty) {
      log("⚠️ No segments found in URL");
      return;
    }

    if (segments.contains("service")) {
      final serviceIndex = segments.indexOf("service");
      final serviceId = segments[serviceIndex + 1];
      log("🎯 Extracted service ID: $serviceId");

      Future.delayed(const Duration(milliseconds: 400), () {
        if (navigatorKey.currentState != null) {
          log("🚀 Navigating to SERVICES_DETAILS with ID: $serviceId");
          navigatorKey.currentState!.pushNamed(
            AppPagesNames.SERVICES_DETAILS,
            arguments: [int.tryParse(serviceId) ?? 0],
          );
        } else {
          log("❌ navigatorKey is NULL — retrying...");
        }
      });
    } else if (segments.contains("job")) {
      final jobIndex = segments.indexOf("job");
      final jobId = segments[jobIndex + 1];
      log("🎯 Extracted job ID: $jobId");

      Future.delayed(const Duration(milliseconds: 400), () {
        if (navigatorKey.currentState != null) {
          log("🚀 Navigating to JOB_DETAILS with ID: $jobId");
          navigatorKey.currentState!.pushNamed(
            AppPagesNames.job_details,
            arguments: int.tryParse(jobId) ?? 0,
          );
        } else {
          log("❌ navigatorKey is NULL — retrying...");
        }
      });
    } else {
      log("❌ URL does not contain /service/<id> or /job/<id>");
    }
  }
}
