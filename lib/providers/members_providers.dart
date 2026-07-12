import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/db/app_database.dart';
import 'dao_providers.dart';

final activeMembersProvider = StreamProvider<List<Member>>((ref) {
  return ref.watch(membersDaoProvider).watchActiveMembers();
});

final memberByIdProvider = FutureProvider.family<Member?, String>((ref, id) {
  return ref.watch(membersDaoProvider).getById(id);
});
