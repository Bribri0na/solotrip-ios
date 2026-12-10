import 'package:flutter_test/flutter_test.dart';
import 'package:solomate_app/data/fake_profiles.dart';
import 'package:solomate_app/logic/visibility.dart';
import 'package:solomate_app/models/profile.dart';


Profile byId(String id) => fakeProfiles.firstWhere((p) => p.id == id);

void main() {
  final lena  = byId('lena');  
  final aiko  = byId('aiko');  
  final priya = byId('priya');  
  final mateo = byId('mateo'); 
  final sam   = byId('sam');    

  group('canSee', () {
    test('nobody sees themselves', () {
      expect(canSee(lena, lena), isFalse);
    });

    test('a woman can see a women-only profile', () {
      expect(canSee(lena, aiko), isTrue);
    });

    test('a man cannot see a women-only profile', () {
      expect(canSee(mateo, aiko), isFalse);
    });

    test('a non-binary user cannot see a women-only profile', () {
      expect(canSee(sam, aiko), isFalse);
    });

    test('a women-only user only sees women', () {
      expect(canSee(aiko, mateo), isFalse);
      expect(canSee(aiko, sam), isFalse);
      expect(canSee(aiko, priya), isTrue);
    });

    test('a man can see an everyone profile', () {
      expect(canSee(mateo, lena), isTrue);
    });
  });

  group('getFeed', () {
    test('a man never gets women-only profiles in his feed', () {
      final feed = getFeed(mateo, fakeProfiles);
      expect(feed.any((p) => p.visibleTo == ProfileVisibility.women), isFalse);
    });

    test('blocked users are removed', () {
      final feed = getFeed(lena, fakeProfiles, blockedIds: ['jonas']);
      expect(feed.any((p) => p.id == 'jonas'), isFalse);
    });

    test('the viewer is never in their own feed', () {
      final feed = getFeed(lena, fakeProfiles);
      expect(feed.contains(lena), isFalse);
    });
  });
}