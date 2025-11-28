import 'package:delivery_notification_platform_interface/delivery_notification_platform_interface.dart';
import 'package:delivery_notification_web/delivery_notification_web.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('DeliveryNotificationWeb', () {
    const kPlatformName = 'Web';
    late DeliveryNotificationWeb deliveryNotification;

    setUp(() async {
      deliveryNotification = DeliveryNotificationWeb();
    });

    test('can be registered', () {
      DeliveryNotificationWeb.registerWith();
      expect(DeliveryNotificationPlatform.instance, isA<DeliveryNotificationWeb>());
    });

    test('getPlatformName returns correct name', () async {
      final name = await deliveryNotification.getPlatformName();
      expect(name, equals(kPlatformName));
    });
  });
}
