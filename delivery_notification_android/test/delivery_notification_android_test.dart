import 'package:delivery_notification_android/delivery_notification_android.dart';
import 'package:delivery_notification_platform_interface/delivery_notification_platform_interface.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('DeliveryNotificationAndroid', () {
    const kPlatformName = 'Android';
    late DeliveryNotificationAndroid deliveryNotification;
    late List<MethodCall> log;

    setUp(() async {
      deliveryNotification = DeliveryNotificationAndroid();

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
      DeliveryNotificationAndroid.registerWith();
      expect(DeliveryNotificationPlatform.instance, isA<DeliveryNotificationAndroid>());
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
