import 'package:delivery_notification_linux/delivery_notification_linux.dart';
import 'package:delivery_notification_platform_interface/delivery_notification_platform_interface.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('DeliveryNotificationLinux', () {
    const kPlatformName = 'Linux';
    late DeliveryNotificationLinux deliveryNotification;
    late List<MethodCall> log;

    setUp(() async {
      deliveryNotification = DeliveryNotificationLinux();

      log = <MethodCall>[];
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(deliveryNotification.methodChannel, (methodCall) async {
        log.add(methodCall);
        switch (methodCall.method) {
          case 'getPlatformName':
            return kPlatformName;
          default:
            return null;
        }
      });
    });

    test('can be registered', () {
      DeliveryNotificationLinux.registerWith();
      expect(DeliveryNotificationPlatform.instance, isA<DeliveryNotificationLinux>());
    });

    test('getPlatformName returns correct name', () async {
      final name = await deliveryNotification.getPlatformName();
      expect(
        log,
        <Matcher>[isMethodCall('getPlatformName', arguments: null)],
      );
      expect(name, equals(kPlatformName));
    });
  });
}
