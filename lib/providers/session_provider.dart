import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Holds the currently logged-in member's id for My Prayer Zone / Qaza
/// Manager. Null means no one is logged in (Family Portal is shown).
final activeMemberIdProvider = StateProvider<String?>((ref) => null);
