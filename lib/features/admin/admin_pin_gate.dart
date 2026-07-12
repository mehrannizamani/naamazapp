import 'package:flutter/widgets.dart';

import '../pin_auth/pin_entry_screen.dart';
import 'admin_panel_screen.dart';

class AdminPinGate extends StatelessWidget {
  const AdminPinGate({super.key});

  @override
  Widget build(BuildContext context) {
    return PinEntryScreen(
      mode: PinAuthMode.masterAdmin,
      onSuccess: (context) => const AdminPanelScreen(),
    );
  }
}
