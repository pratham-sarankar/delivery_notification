import 'package:delivery_notification_platform_interface/delivery_notification_platform_interface.dart';

/// The Web implementation of [DeliveryNotificationPlatform].
class DeliveryNotificationWeb extends DeliveryNotificationPlatform {
  /// Registers this class as the default instance of [DeliveryNotificationPlatform]
  static void registerWith([Object? registrar]) {
    DeliveryNotificationPlatform.instance = DeliveryNotificationWeb();
  }

  @override
  Future<String?> getPlatformName() async => 'Web';
}
