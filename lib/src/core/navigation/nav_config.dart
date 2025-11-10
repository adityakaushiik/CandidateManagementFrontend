import 'package:flutter/material.dart';

import '../../features/candidates/candidates_page.dart';
import '../../features/companies/companies_page.dart';
import '../../features/jobs/jobs_page.dart';
import '../../features/schedule/schedule_page.dart';
import '../../features/settings/settings_page.dart';
import '../../features/skills/skills_page.dart';
import '../../features/sub_admins/sub_admins_page.dart';
import '../constants/common_constants.dart';

enum NavKey {
  candidates,
  skills,
  subAdmins,
  schedule,
  companies,
  jobs,
  settings,
}

class NavItemConfig {
  final NavKey key;
  final String label;
  final IconData icon;
  final Widget Function(BuildContext) builder;
  final Set<UserRoles>? allowedRoles; // null => everyone

  const NavItemConfig({
    required this.key,
    required this.label,
    required this.icon,
    required this.builder,
    this.allowedRoles,
  });
}

final List<NavItemConfig> kAllNavItems = [
  NavItemConfig(
    key: NavKey.candidates,
    label: 'Candidates',
    icon: Icons.people,
    builder: (_) => const CandidatesPage(),
    allowedRoles: {UserRoles.admin, UserRoles.subAdmin},
  ),
  NavItemConfig(
    key: NavKey.skills,
    label: 'Skills',
    icon: Icons.extension,
    builder: (_) => SkillsPage(),
    allowedRoles: null, // everyone
  ),
  NavItemConfig(
    key: NavKey.subAdmins,
    label: 'Sub Admins',
    icon: Icons.admin_panel_settings,
    builder: (_) => const SubAdminsPage(),
    allowedRoles: {UserRoles.admin},
  ),
  NavItemConfig(
    key: NavKey.schedule,
    label: 'Schedule',
    icon: Icons.schedule,
    builder: (_) => const SchedulePage(),
    allowedRoles: null,
  ),
  NavItemConfig(
    key: NavKey.companies,
    label: 'Companies',
    icon: Icons.house_outlined,
    builder: (_) => const CompaniesPage(),
    allowedRoles: null,
  ),
  NavItemConfig(
    key: NavKey.jobs,
    label: 'Jobs',
    icon: Icons.shopping_bag,
    builder: (_) => const JobsPage(),
    allowedRoles: null,
  ),
  NavItemConfig(
    key: NavKey.settings,
    label: 'Settings',
    icon: Icons.settings,
    builder: (_) => const SettingsPage(),
    allowedRoles: null,
  ),
];

List<NavItemConfig> visibleNavItemsForRole(UserRoles? role) {
  return kAllNavItems
      .where((item) {
        if (item.allowedRoles == null) return true;
        if (role == null) return false;
        return item.allowedRoles!.contains(role);
      })
      .toList(growable: false);
}
