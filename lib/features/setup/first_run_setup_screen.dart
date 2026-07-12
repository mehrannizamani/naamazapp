import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/utils/pin_hasher.dart';
import '../../data/db/app_database.dart';
import '../../domain/models/city.dart';
import '../../providers/dao_providers.dart';
import '../../providers/settings_providers.dart';

/// Shown once, before household setup exists (HouseholdSettings has no row
/// yet). Picks a bundled city, calculation method, madhab, and creates the
/// household's master admin PIN.
class FirstRunSetupScreen extends ConsumerStatefulWidget {
  const FirstRunSetupScreen({super.key});

  @override
  ConsumerState<FirstRunSetupScreen> createState() =>
      _FirstRunSetupScreenState();
}

class _FirstRunSetupScreenState extends ConsumerState<FirstRunSetupScreen> {
  City? _selectedCity;
  String _calculationMethod = 'karachi';
  String _madhab = 'hanafi';
  final _pinController = TextEditingController();
  final _pinConfirmController = TextEditingController();
  String? _error;
  bool _submitting = false;

  @override
  void dispose() {
    _pinController.dispose();
    _pinConfirmController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final city = _selectedCity;
    if (city == null) {
      setState(() => _error = 'Please select a city.');
      return;
    }
    final pin = _pinController.text.trim();
    if (pin.length != 4 || int.tryParse(pin) == null) {
      setState(() => _error = 'Master PIN must be exactly 4 digits.');
      return;
    }
    if (pin != _pinConfirmController.text.trim()) {
      setState(() => _error = 'PINs do not match.');
      return;
    }

    setState(() {
      _submitting = true;
      _error = null;
    });

    try {
      final salt = PinHasher.generateSalt();
      final hash = PinHasher.hash(pin, salt);

      await ref.read(settingsDaoProvider).upsertSettings(
            HouseholdSettingsCompanion.insert(
              cityId: city.id,
              calculationMethod: _calculationMethod,
              madhab: Value(_madhab),
              masterPinHash: hash,
              masterPinSalt: salt,
            ),
          );
      // On success, main.dart's root widget reactively watches
      // householdSettingsProvider and swaps to the Family Portal once this
      // write lands — no explicit navigation needed here. _submitting is
      // intentionally left true so the button stays disabled during that
      // transition instead of becoming re-tappable for an instant.
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _submitting = false;
        _error = 'Setup failed: $e';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final cities = ref.watch(citiesProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Welcome — Household Setup')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            const Text(
              'Set up your household once. This device works fully offline '
              'after that.',
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<City>(
              initialValue: _selectedCity,
              decoration: const InputDecoration(labelText: 'City'),
              items: cities
                  .map((c) => DropdownMenuItem(value: c, child: Text(c.city)))
                  .toList(),
              onChanged: (c) => setState(() => _selectedCity = c),
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              initialValue: _calculationMethod,
              decoration: const InputDecoration(labelText: 'Calculation Method'),
              items: const [
                DropdownMenuItem(
                  value: 'karachi',
                  child: Text('Karachi (University of Islamic Sciences)'),
                ),
                DropdownMenuItem(
                  value: 'muslimWorldLeague',
                  child: Text('Muslim World League'),
                ),
                DropdownMenuItem(
                  value: 'ummAlQura',
                  child: Text('Umm al-Qura'),
                ),
              ],
              onChanged: (v) =>
                  setState(() => _calculationMethod = v ?? 'karachi'),
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              initialValue: _madhab,
              decoration: const InputDecoration(labelText: 'Madhab (Asr timing)'),
              items: const [
                DropdownMenuItem(value: 'hanafi', child: Text('Hanafi')),
                DropdownMenuItem(value: 'shafi', child: Text('Shafi')),
              ],
              onChanged: (v) => setState(() => _madhab = v ?? 'hanafi'),
            ),
            const SizedBox(height: 24),
            TextField(
              controller: _pinController,
              decoration:
                  const InputDecoration(labelText: 'Master PIN (4 digits)'),
              keyboardType: TextInputType.number,
              obscureText: true,
              maxLength: 4,
            ),
            TextField(
              controller: _pinConfirmController,
              decoration: const InputDecoration(labelText: 'Confirm Master PIN'),
              keyboardType: TextInputType.number,
              obscureText: true,
              maxLength: 4,
            ),
            if (_error != null) ...[
              const SizedBox(height: 8),
              Text(_error!, style: const TextStyle(color: Colors.red)),
            ],
            const SizedBox(height: 24),
            FilledButton(
              onPressed: _submitting ? null : _submit,
              child: const Text('Finish Setup'),
            ),
          ],
        ),
      ),
    );
  }
}
