import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../../core/utils/avatar_utils.dart';
import '../../../core/utils/pin_hasher.dart';
import '../../../data/db/app_database.dart';
import '../../../domain/models/member_role.dart';
import '../../../providers/dao_providers.dart';

class MemberFormDialog extends ConsumerStatefulWidget {
  final Member? existing;

  const MemberFormDialog({super.key, this.existing});

  @override
  ConsumerState<MemberFormDialog> createState() => _MemberFormDialogState();
}

class _MemberFormDialogState extends ConsumerState<MemberFormDialog> {
  late final TextEditingController _nameController;
  late final TextEditingController _pinController;
  late Color _color;
  late String _iconKey;
  late MemberRole _role;

  @override
  void initState() {
    super.initState();
    final existing = widget.existing;
    _nameController = TextEditingController(text: existing?.name ?? '');
    _pinController = TextEditingController();
    _color =
        existing == null ? AvatarPalette.colors.first : Color(existing.avatarColor);
    _iconKey = existing?.avatarIcon ?? AvatarPalette.icons.keys.first;
    _role = existing?.role ?? MemberRole.child;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _pinController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final name = _nameController.text.trim();
    if (name.isEmpty) return;
    final dao = ref.read(membersDaoProvider);

    if (widget.existing == null) {
      final pin = _pinController.text.trim();
      if (pin.length != 4 || int.tryParse(pin) == null) return;
      final salt = PinHasher.generateSalt();
      final hash = PinHasher.hash(pin, salt);

      await dao.insertMember(
        MembersCompanion.insert(
          id: const Uuid().v4(),
          name: name,
          avatarColor: _color.toARGB32(),
          avatarIcon: _iconKey,
          pinHash: hash,
          pinSalt: salt,
          role: _role,
        ),
      );
    } else {
      await dao.updateMember(
        widget.existing!
            .copyWith(
              name: name,
              avatarColor: _color.toARGB32(),
              avatarIcon: _iconKey,
              role: _role,
            )
            .toCompanion(false),
      );
    }

    if (mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final isNew = widget.existing == null;
    return AlertDialog(
      title: Text(isNew ? 'Add Family Member' : 'Edit Member'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(labelText: 'Name'),
            ),
            if (isNew)
              TextField(
                controller: _pinController,
                decoration: const InputDecoration(labelText: '4-digit PIN'),
                keyboardType: TextInputType.number,
                obscureText: true,
                maxLength: 4,
              ),
            DropdownButtonFormField<MemberRole>(
              initialValue: _role,
              decoration: const InputDecoration(labelText: 'Role'),
              items: MemberRole.values
                  .map((r) => DropdownMenuItem(value: r, child: Text(r.name)))
                  .toList(),
              onChanged: (r) => setState(() => _role = r ?? MemberRole.child),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: AvatarPalette.colors.map((c) {
                return GestureDetector(
                  onTap: () => setState(() => _color = c),
                  child: CircleAvatar(
                    backgroundColor: c,
                    radius: _color == c ? 18 : 14,
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: AvatarPalette.icons.entries.map((e) {
                return GestureDetector(
                  onTap: () => setState(() => _iconKey = e.key),
                  child: CircleAvatar(
                    backgroundColor:
                        _iconKey == e.key ? _color : Colors.grey.shade300,
                    child: Icon(e.value, color: Colors.white),
                  ),
                );
              }).toList(),
            ),
          ],
        ),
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
