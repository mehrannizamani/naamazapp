import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/utils/pin_hasher.dart';
import '../../../providers/dao_providers.dart';

class ResetPinDialog extends ConsumerStatefulWidget {
  final String memberId;

  const ResetPinDialog({super.key, required this.memberId});

  @override
  ConsumerState<ResetPinDialog> createState() => _ResetPinDialogState();
}

class _ResetPinDialogState extends ConsumerState<ResetPinDialog> {
  final _pinController = TextEditingController();

  @override
  void dispose() {
    _pinController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final pin = _pinController.text.trim();
    if (pin.length != 4 || int.tryParse(pin) == null) return;

    final salt = PinHasher.generateSalt();
    final hash = PinHasher.hash(pin, salt);

    final dao = ref.read(membersDaoProvider);
    final member = await dao.getById(widget.memberId);
    if (member == null) return;

    await dao.updateMember(
      member.copyWith(pinHash: hash, pinSalt: salt).toCompanion(false),
    );

    if (mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Reset PIN'),
      content: TextField(
        controller: _pinController,
        decoration: const InputDecoration(labelText: 'New 4-digit PIN'),
        keyboardType: TextInputType.number,
        obscureText: true,
        maxLength: 4,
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
