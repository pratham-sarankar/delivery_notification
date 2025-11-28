import 'package:delivery_notification_platform_interface/delivery_notification_platform_interface.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// The iOS implementation of [DeliveryNotificationPlatform].
class DeliveryNotificationIOS extends DeliveryNotificationPlatform {
  /// The method channel used to interact with the native platform.
  @visibleForTesting
  final methodChannel = const MethodChannel('delivery_notification_ios');

  /// Registers this class as the default instance of [DeliveryNotificationPlatform]
  static void registerWith() {
    DeliveryNotificationPlatform.instance = DeliveryNotificationIOS();
  }

  @override
  Future<String?> getPlatformName() {
    return methodChannel.invokeMethod<String>('getPlatformName');
  }
}
