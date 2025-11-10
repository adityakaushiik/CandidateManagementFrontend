import 'package:candidate_management_frontend/src/core/widgets/user_name_email_card_widget.dart';
import 'package:flutter/material.dart';
import 'package:forui/forui.dart';
import 'package:provider/provider.dart';

import '../api/api_client.dart';
import '../constants/common_constants.dart';
import '../navigation/nav_config.dart';
import '../styles/app_styles.dart';

class AppSidebar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onNavigate;
  final VoidCallback onAddCandidate;
  final VoidCallback onRefresh;

  const AppSidebar({
    super.key,
    required this.currentIndex,
    required this.onNavigate,
    required this.onAddCandidate,
    required this.onRefresh,
  });

  @override
  Widget build(BuildContext context) {
    final apiClient = context.watch<ApiClient>();
    final user = apiClient.currentUser;
    String? first = user != null
        ? (user['first_name'] as String? ?? user['firstName'] as String?)
        : null;
    String? last = user != null
        ? (user['last_name'] as String? ?? user['lastName'] as String?)
        : null;
    String? singleName = user != null ? user['name'] as String? : null;
    first = first?.trim();
    last = last?.trim();
    singleName = singleName?.trim();
    final displayName =
        ((first != null && first.isNotEmpty) ||
            (last != null && last.isNotEmpty))
        ? [
            if (first != null && first.isNotEmpty) first,
            if (last != null && last.isNotEmpty) last,
          ].join(' ')
        : (singleName ?? '').trim();
    final displayEmail = (user != null ? (user['email'] as String?) : null)
        ?.trim();
    final roleId = user != null ? (user['role_id'] as num?)?.toInt() : null;

    return DecoratedBox(
      decoration: BoxDecoration(color: AppColors.surface),
      child: FSidebar(
        width: 300,
        header: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                child: Row(
                  children: [
                    const Icon(Icons.business_center),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'CDMS',
                        style: AppTextStyles.titleLarge.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const FDivider(),
            ],
          ),
        ),
        footer: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: UserNameEmailCardWidget(
            userName: displayName,
            email: displayEmail ?? '',
          ),
        ),
        children: [
          FSidebarGroup(
            label: const Text('Navigation'),
            children: [
              ...() {
                final role = UserRoles.fromId(
                  (user?['role_id'] as num?)?.toInt(),
                );
                final navItems = visibleNavItemsForRole(role);
                return [
                  for (int i = 0; i < navItems.length; i++)
                    FSidebarItem(
                      icon: Icon(navItems[i].icon),
                      label: Text(navItems[i].label),
                      selected: currentIndex == i,
                      onPress: () {
                        onNavigate(i);
                        Navigator.pop(context);
                      },
                    ),
                ];
              }(),
            ],
          ),
          FSidebarGroup(
            label: const Text('Actions'),
            children: [
              FSidebarItem(
                icon: const Icon(Icons.person_add),
                label: const Text('Add Candidate'),
                onPress: () {
                  Navigator.pop(context);
                  onAddCandidate();
                },
              ),
              FSidebarItem(
                icon: const Icon(Icons.refresh),
                label: const Text('Refresh'),
                onPress: () {
                  Navigator.pop(context);
                  onRefresh();
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}
