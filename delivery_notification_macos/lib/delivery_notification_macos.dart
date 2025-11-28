import 'package:delivery_notification_platform_interface/delivery_notification_platform_interface.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// The MacOS implementation of [DeliveryNotificationPlatform].
class DeliveryNotificationMacOS extends DeliveryNotificationPlatform {
  /// The method channel used to interact with the native platform.
  @visibleForTesting
  final methodChannel = const MethodChannel('delivery_notification_macos');

  /// Registers this class as the default instance of [DeliveryNotificationPlatform]
  static void registerWith() {
    DeliveryNotificationPlatform.instance = DeliveryNotificationMacOS();
  }

  @override
  Future<String?> getPlatformName() {
    return methodChannel.invokeMethod<String>('getPlatformName');
  }
}
