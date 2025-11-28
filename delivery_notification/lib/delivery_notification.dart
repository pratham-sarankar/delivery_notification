import 'package:delivery_notification_platform_interface/delivery_notification_platform_interface.dart';

DeliveryNotificationPlatform get _platform => DeliveryNotificationPlatform.instance;

/// Returns the name of the current platform.
Future<String> getPlatformName() async {
  final platformName = await _platform.getPlatformName();
  if (platformName == null) throw Exception('Unable to get platform name.');
  return platformName;
}
