import 'package:delivery_notification_platform_interface/delivery_notification_platform_interface.dart';
import 'package:flutter/foundation.dart' show visibleForTesting;
import 'package:flutter/services.dart';

/// An implementation of [DeliveryNotificationPlatform] that uses method channels.
class MethodChannelDeliveryNotification extends DeliveryNotificationPlatform {
  /// The method channel used to interact with the native platform.
  @visibleForTesting
  final methodChannel = const MethodChannel('delivery_notification');

  @override
  Future<String?> getPlatformName() {
    return methodChannel.invokeMethod<String>('getPlatformName');
  }
}
