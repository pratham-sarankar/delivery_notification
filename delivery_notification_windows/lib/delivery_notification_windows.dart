import 'package:delivery_notification_platform_interface/delivery_notification_platform_interface.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// The Windows implementation of [DeliveryNotificationPlatform].
class DeliveryNotificationWindows extends DeliveryNotificationPlatform {
  /// The method channel used to interact with the native platform.
  @visibleForTesting
  final methodChannel = const MethodChannel('delivery_notification_windows');

  /// Registers this class as the default instance of [DeliveryNotificationPlatform]
  static void registerWith() {
    DeliveryNotificationPlatform.instance = DeliveryNotificationWindows();
  }

  @override
  Future<String?> getPlatformName() {
    return methodChannel.invokeMethod<String>('getPlatformName');
  }
}
