import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../core/utils/avatar_utils.dart';
import '../../providers/members_providers.dart';
import '../../providers/prayer_time_providers.dart';
import '../admin/admin_pin_gate.dart';
import '../pin_auth/pin_entry_screen.dart';
import 'widgets/member_profile_card.dart';
import 'widgets/next_prayer_banner.dart';

class FamilyPortalScreen extends ConsumerWidget {
  const FamilyPortalScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final membersAsync = ref.watch(activeMembersProvider);
    final prayerTimes = ref.watch(todayPrayerTimesProvider);
    final today = DateFormat.yMMMMd().format(DateTime.now());

    return Scaffold(
      appBar: AppBar(
        title: const Text('Family Prayer Tracker'),
        actions: [
          IconButton(
            icon: const Icon(Icons.admin_panel_settings),
            tooltip: 'Admin',
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const AdminPinGate()),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(today, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            if (prayerTimes != null) NextPrayerBanner(prayerTimes: prayerTimes),
            const SizedBox(height: 24),
            Expanded(
              child: membersAsync.when(
                loading: () =>
                    const Center(child: CircularProgressIndicator()),
                error: (e, st) => Center(child: Text('Error: $e')),
                data: (members) {
                  if (members.isEmpty) {
                    return const Center(
                      child: Text(
                        'No family members yet.\nOpen Admin to add your first member.',
                        textAlign: TextAlign.center,
                      ),
                    );
                  }
                  return GridView.builder(
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      mainAxisSpacing: 16,
                      crossAxisSpacing: 16,
                      childAspectRatio: 0.85,
                    ),
                    itemCount: members.length,
                    itemBuilder: (context, index) {
                      final member = members[index];
                      return MemberProfileCard(
                        name: member.name,
                        avatarColor: Color(member.avatarColor),
                        avatarIcon: AvatarPalette.iconFor(member.avatarIcon),
                        onTap: () => Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) =>
                                PinEntryScreen(memberId: member.id),
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
