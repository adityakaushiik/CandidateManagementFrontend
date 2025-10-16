import 'package:flutter/material.dart';
import 'package:forui/forui.dart';
import 'package:provider/provider.dart';

import '../api/api_client.dart';
import '../constants/common_constants.dart';
import '../navigation/nav_config.dart';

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
    final theme = Theme.of(context);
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
    final isAdmin = roleId == UserRoles.admin.id;

    return DecoratedBox(
      decoration: BoxDecoration(color: theme.colorScheme.surface),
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
                        style: theme.textTheme.titleLarge?.copyWith(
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
          child: FCard.raw(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
              child: Row(
                children: [
                  FAvatar.raw(
                    child: Icon(
                      Icons.person,
                      size: 18,
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          displayName.isNotEmpty == true ? displayName : 'User',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          displayEmail?.isNotEmpty == true ? displayEmail! : '',
                          style: theme.textTheme.bodySmall,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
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
