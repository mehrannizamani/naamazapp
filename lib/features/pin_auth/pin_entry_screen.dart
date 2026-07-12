import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/utils/pin_hasher.dart';
import '../../providers/dao_providers.dart';
import '../../providers/session_provider.dart';
import '../prayer_zone/my_prayer_zone_screen.dart';
import 'widgets/pin_keypad.dart';

enum PinAuthMode { member, masterAdmin }

/// Reused for both a family member's personal PIN and the household's
/// separate master admin PIN, distinguished by [mode].
class PinEntryScreen extends ConsumerStatefulWidget {
  final String? memberId;
  final PinAuthMode mode;
  final WidgetBuilder? onSuccess;

  const PinEntryScreen({
    super.key,
    this.memberId,
    this.mode = PinAuthMode.member,
    this.onSuccess,
  });

  @override
  ConsumerState<PinEntryScreen> createState() => _PinEntryScreenState();
}

class _PinEntryScreenState extends ConsumerState<PinEntryScreen> {
  String _pin = '';
  String? _error;

  Future<void> _onDigit(String digit) async {
    if (_pin.length >= 4) return;
    setState(() {
      _pin += digit;
      _error = null;
    });
    if (_pin.length == 4) {
      await _verify();
    }
  }

  void _onBackspace() {
    if (_pin.isEmpty) return;
    setState(() => _pin = _pin.substring(0, _pin.length - 1));
  }

  Future<void> _verify() async {
    var success = false;

    if (widget.mode == PinAuthMode.member && widget.memberId != null) {
      final member =
          await ref.read(membersDaoProvider).getById(widget.memberId!);
      if (member != null) {
        success = PinHasher.verify(_pin, member.pinSalt, member.pinHash);
      }
      if (success) {
        ref.read(activeMemberIdProvider.notifier).state = widget.memberId;
      }
    } else if (widget.mode == PinAuthMode.masterAdmin) {
      final settings = await ref.read(settingsDaoProvider).getSettings();
      if (settings != null) {
        success = PinHasher.verify(
          _pin,
          settings.masterPinSalt,
          settings.masterPinHash,
        );
      }
    }

    if (!mounted) return;

    if (success) {
      if (widget.mode == PinAuthMode.member) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (_) => const MyPrayerZoneScreen()),
        );
      } else if (widget.onSuccess != null) {
        Navigator.of(context)
            .pushReplacement(MaterialPageRoute(builder: widget.onSuccess!));
      }
    } else {
      setState(() {
        _pin = '';
        _error = 'Incorrect PIN. Try again.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.mode == PinAuthMode.member ? 'Enter PIN' : 'Master PIN',
        ),
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(4, (i) {
                final filled = i < _pin.length;
                return Container(
                  margin: const EdgeInsets.all(8),
                  width: 16,
                  height: 16,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: filled
                        ? Theme.of(context).colorScheme.primary
                        : Colors.grey.shade300,
                  ),
                );
              }),
            ),
            if (_error != null) ...[
              const SizedBox(height: 12),
              Text(_error!, style: const TextStyle(color: Colors.red)),
            ],
            const SizedBox(height: 24),
            PinKeypad(onDigit: _onDigit, onBackspace: _onBackspace),
          ],
        ),
      ),
    );
  }
}
