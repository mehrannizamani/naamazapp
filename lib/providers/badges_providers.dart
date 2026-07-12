import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/db/app_database.dart';
import 'dao_providers.dart';

final memberBadgesProvider =
    StreamProvider.family<List<MemberBadge>, String>((ref, memberId) {
  return ref.watch(memberBadgesDaoProvider).watchBadges(memberId);
});
