import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/utils/avatar_utils.dart';
import '../../../providers/dao_providers.dart';
import '../../../providers/members_providers.dart';
import 'member_form_dialog.dart';
import 'reset_pin_dialog.dart';

class MemberManagementScreen extends ConsumerWidget {
  const MemberManagementScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final membersAsync = ref.watch(activeMembersProvider);

    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () => showDialog(
          context: context,
          builder: (_) => const MemberFormDialog(),
        ),
        child: const Icon(Icons.person_add),
      ),
      body: membersAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, st) => Center(child: Text('Error: $e')),
        data: (members) {
          if (members.isEmpty) {
            return const Center(
              child: Text('No members yet. Tap + to add one.'),
            );
          }
          return ListView(
            padding: const EdgeInsets.all(16),
            children: members.map((member) {
              return Card(
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: Color(member.avatarColor),
                    child: Icon(
                      AvatarPalette.iconFor(member.avatarIcon),
                      color: Colors.white,
                    ),
                  ),
                  title: Text(member.name),
                  subtitle: Text(member.role.name),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.lock_reset),
                        tooltip: 'Reset PIN',
                        onPressed: () => showDialog(
                          context: context,
                          builder: (_) => ResetPinDialog(memberId: member.id),
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.edit),
                        tooltip: 'Edit',
                        onPressed: () => showDialog(
                          context: context,
                          builder: (_) => MemberFormDialog(existing: member),
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.archive_outlined),
                        tooltip: 'Archive',
                        onPressed: () =>
                            ref.read(membersDaoProvider).archiveMember(member.id),
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          );
        },
      ),
    );
  }
}
