import '../models/profile.dart';

bool canSee(Profile viewer, Profile target) {
  if (viewer.id == target.id) return false;

  if (target.visibleTo == ProfileVisibility.women && viewer.gender != Gender.woman) {
    return false;
  }

  if (viewer.visibleTo == ProfileVisibility.women && target.gender != Gender.woman) {
    return false;
  }

  return true;
}

List<Profile> getFeed(Profile viewer, List<Profile> all, {List<String> blockedIds = const []}) {
  return all
      .where((p) => canSee(viewer, p) && !blockedIds.contains(p.id))
      .toList();
}