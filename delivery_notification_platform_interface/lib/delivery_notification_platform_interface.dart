import 'package:delivery_notification_platform_interface/src/method_channel_delivery_notification.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

/// {@template delivery_notification_platform}
/// The interface that implementations of delivery_notification must implement.
///
/// Platform implementations should extend this class
/// rather than implement it as `DeliveryNotification`.
///
/// Extending this class (using `extends`) ensures that the subclass will get
/// the default implementation, while platform implementations that `implements`
/// this interface will be broken by newly added [DeliveryNotificationPlatform] methods.
/// {@endtemplate}
abstract class DeliveryNotificationPlatform extends PlatformInterface {
  /// {@macro delivery_notification_platform}
  DeliveryNotificationPlatform() : super(token: _token);

  static final Object _token = Object();

  static DeliveryNotificationPlatform _instance = MethodChannelDeliveryNotification();

  /// The default instance of [DeliveryNotificationPlatform] to use.
  ///
  /// Defaults to [MethodChannelDeliveryNotification].
  static DeliveryNotificationPlatform get instance => _instance;

  /// Platform-specific plugins should set this with their own platform-specific
  /// class that extends [DeliveryNotificationPlatform] when they register themselves.
  static set instance(DeliveryNotificationPlatform instance) {
    PlatformInterface.verify(instance, _token);
    _instance = instance;
  }

  /// Return the current platform name.
  Future<String?> getPlatformName();
}
