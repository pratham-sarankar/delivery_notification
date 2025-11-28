import 'package:delivery_notification/delivery_notification.dart';
import 'package:delivery_notification_platform_interface/delivery_notification_platform_interface.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockDeliveryNotificationPlatform extends Mock
    with MockPlatformInterfaceMixin
    implements DeliveryNotificationPlatform {}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group(DeliveryNotificationPlatform, () {
    late DeliveryNotificationPlatform deliveryNotificationPlatform;

    setUp(() {
      deliveryNotificationPlatform = MockDeliveryNotificationPlatform();
      DeliveryNotificationPlatform.instance = deliveryNotificationPlatform;
    });

    group('getPlatformName', () {
      test('returns correct name when platform implementation exists',
          () async {
        const platformName = '__test_platform__';
        when(
          () => deliveryNotificationPlatform.getPlatformName(),
        ).thenAnswer((_) async => platformName);

        final actualPlatformName = await getPlatformName();
        expect(actualPlatformName, equals(platformName));
      });

      test('throws exception when platform implementation is missing',
          () async {
        when(
          () => deliveryNotificationPlatform.getPlatformName(),
        ).thenAnswer((_) async => null);

        expect(getPlatformName, throwsException);
      });
    });
  });
}
