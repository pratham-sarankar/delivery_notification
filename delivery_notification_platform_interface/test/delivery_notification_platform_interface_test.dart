import 'package:delivery_notification_platform_interface/delivery_notification_platform_interface.dart';
import 'package:flutter_test/flutter_test.dart';

class DeliveryNotificationMock extends DeliveryNotificationPlatform {
  static const mockPlatformName = 'Mock';

  @override
  Future<String?> getPlatformName() async => mockPlatformName;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  group('DeliveryNotificationPlatformInterface', () {
    late DeliveryNotificationPlatform deliveryNotificationPlatform;

    setUp(() {
      deliveryNotificationPlatform = DeliveryNotificationMock();
      DeliveryNotificationPlatform.instance = deliveryNotificationPlatform;
    });

    group('getPlatformName', () {
      test('returns correct name', () async {
        expect(
          await DeliveryNotificationPlatform.instance.getPlatformName(),
          equals(DeliveryNotificationMock.mockPlatformName),
        );
      });
    });
  });
}
