import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/db/app_database.dart';
import '../../../providers/dao_providers.dart';

class RewardFormDialog extends ConsumerStatefulWidget {
  const RewardFormDialog({super.key});

  @override
  ConsumerState<RewardFormDialog> createState() => _RewardFormDialogState();
}

class _RewardFormDialogState extends ConsumerState<RewardFormDialog> {
  final _nameController = TextEditingController();
  final _pointsController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _pointsController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final name = _nameController.text.trim();
    final points = int.tryParse(_pointsController.text.trim());
    if (name.isEmpty || points == null) return;

    await ref.read(rewardsDaoProvider).addReward(
          RewardsCompanion.insert(name: name, pointsThreshold: points),
        );
    if (mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('New Reward'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _nameController,
            decoration: const InputDecoration(labelText: 'Reward name'),
          ),
          TextField(
            controller: _pointsController,
            decoration: const InputDecoration(labelText: 'Points threshold'),
            keyboardType: TextInputType.number,
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(onPressed: _submit, child: const Text('Save')),
      ],
    );
  }
}
