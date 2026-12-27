import 'package:posthog_flutter/posthog_flutter.dart';

class AnalyticsService {
  AnalyticsService._();

  static final Posthog _posthog = Posthog();

  static Future<void> identifyUser(String userId) async {
    await _posthog.identify(userId: userId);
  }

  static Future<void> resetUser() async => await _posthog.reset();

  static Future<void> trackEvent(
    String name, {
    Map<String, Object>? properties,
  }) async {
    await _posthog.capture(
      eventName: name,
      properties: properties,
    );
  }
}
