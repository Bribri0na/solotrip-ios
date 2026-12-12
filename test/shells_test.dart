import 'package:flutter_test/flutter_test.dart';
import 'package:solomate_app/logic/shells.dart';

void main() {
  const ctx = OpenerContext(name: 'Aiko', city: 'Seoul', itemLabel: 'Seoul trip', activity: 'City Walk');

  group('buildFirstMessage', () {
    test('trip opener mentions the city', () {
      expect(buildFirstMessage(OpenerId.trip, ctx),
          'Your Seoul trip looks great. Want to plan something together?');
    });

    test('activity opener mentions the chosen activity and city', () {
      expect(buildFirstMessage(OpenerId.activity, ctx), "I'd love to try City Walk with you in Seoul.");
    });

    test('item opener mentions what caught my eye', () {
      expect(buildFirstMessage(OpenerId.item, ctx), 'Your Seoul trip caught my eye. Tell me more?');
    });
  });

  group('isOpenerReady', () {
    test('trip and item openers are always ready', () {
      expect(isOpenerReady(OpenerId.trip, null), isTrue);
      expect(isOpenerReady(OpenerId.item, null), isTrue);
    });

    test('activity opener needs an activity', () {
      expect(isOpenerReady(OpenerId.activity, null), isFalse);
      expect(isOpenerReady(OpenerId.activity, 'Hiking'), isTrue);
    });
  });
}