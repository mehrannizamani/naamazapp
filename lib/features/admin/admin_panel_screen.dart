import 'package:flutter/material.dart';

import 'family_report/family_report_screen.dart';
import 'member_management/member_management_screen.dart';
import 'reward_store/reward_store_screen.dart';

class AdminPanelScreen extends StatelessWidget {
  const AdminPanelScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Admin Control Panel'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Family Report'),
              Tab(text: 'Reward Store'),
              Tab(text: 'Members'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            FamilyReportScreen(),
            RewardStoreScreen(),
            MemberManagementScreen(),
          ],
        ),
      ),
    );
  }
}
