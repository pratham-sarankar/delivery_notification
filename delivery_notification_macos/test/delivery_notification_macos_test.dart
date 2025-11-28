import 'package:delivery_notification_macos/delivery_notification_macos.dart';
import 'package:delivery_notification_platform_interface/delivery_notification_platform_interface.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('DeliveryNotificationMacOS', () {
    const kPlatformName = 'MacOS';
    late DeliveryNotificationMacOS deliveryNotification;
    late List<MethodCall> log;

    setUp(() async {
      deliveryNotification = DeliveryNotificationMacOS();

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
      DeliveryNotificationMacOS.registerWith();
      expect(DeliveryNotificationPlatform.instance, isA<DeliveryNotificationMacOS>());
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
