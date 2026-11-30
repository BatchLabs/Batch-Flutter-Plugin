import 'package:batch_flutter/batch_profile.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const MethodChannel profileChannel = MethodChannel('batch_flutter.profile');

  TestWidgetsFlutterBinding.ensureInitialized();

  final List<MethodCall> calls = [];

  setUp(() {
    calls.clear();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(profileChannel, (MethodCall methodCall) async {
      calls.add(methodCall);
      return null;
    });
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(profileChannel, null);
  });

  test('setEmailMarketingSubscription', () async {
    BatchProfile.instance
        .newEditor()
        .setEmailMarketingSubscription(BatchEmailSubscriptionState.subscribed)
        .setEmailMarketingSubscription(BatchEmailSubscriptionState.unsubscribed)
        .save();
    await Future<void>.delayed(Duration.zero);

    expect(calls, hasLength(1));
    expect(calls.single.method, 'profile.edit');
    expect(calls.single.arguments, {
      'operations': [
        {'operation': 'SET_EMAIL_MARKETING_SUBSCRIPTION', 'value': 'subscribed'},
        {'operation': 'SET_EMAIL_MARKETING_SUBSCRIPTION', 'value': 'unsubscribed'},
      ],
    });
  });

  test('setEmailOpenTrackingConsent', () async {
    BatchProfile.instance
        .newEditor()
        .setEmailOpenTrackingConsent(BatchEmailOpenTrackingConsent.granted)
        .setEmailOpenTrackingConsent(BatchEmailOpenTrackingConsent.denied)
        .save();
    await Future<void>.delayed(Duration.zero);

    expect(calls, hasLength(1));
    expect(calls.single.method, 'profile.edit');
    expect(calls.single.arguments, {
      'operations': [
        {'operation': 'SET_EMAIL_OPEN_TRACKING_CONSENT', 'value': 'granted'},
        {'operation': 'SET_EMAIL_OPEN_TRACKING_CONSENT', 'value': 'denied'},
      ],
    });
  });
}
