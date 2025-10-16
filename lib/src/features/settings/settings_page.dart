import 'package:flutter/material.dart';
import 'package:forui/forui.dart';
import 'package:provider/provider.dart';

import '../../core/api/api_client.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Text('Settings', style: Theme.of(context).textTheme.headlineMedium),
          // const SizedBox(height: 16),
          FTileGroup(
            children: [
              FTile(
                prefix: const Icon(Icons.person),
                title: const Text('Account Settings'),
                subtitle: const Text('Manage your account'),
                suffix: const Icon(Icons.chevron_right),
                onPress: () {
                  // TODO: Navigate to account settings
                },
              ),
              FTile(
                prefix: const Icon(Icons.notifications),
                title: const Text('Notifications'),
                subtitle: const Text('Configure notification preferences'),
                suffix: const Icon(Icons.chevron_right),
                onPress: () {
                  // TODO: Navigate to notifications settings
                },
              ),
              FTile(
                prefix: const Icon(Icons.lock),
                title: const Text('Privacy & Security'),
                subtitle: const Text('Manage privacy settings'),
                suffix: const Icon(Icons.chevron_right),
                onPress: () {
                  // TODO: Navigate to privacy settings
                },
              ),
              FTile(
                prefix: const Icon(Icons.info),
                title: const Text('About'),
                subtitle: const Text('App version and information'),
                suffix: const Icon(Icons.chevron_right),
                onPress: () {
                  // TODO: Show about dialog
                },
              ),
              FTile(
                prefix: const Icon(Icons.logout),
                title: const Text('Logout'),
                subtitle: const Text('Log out of your account'),
                // suffix: const Icon(Icons.chevron_right),
                onPress: () async {
                  final apiClient = context.read<ApiClient>();
                  await apiClient.logout();
                  if (!mounted) return;
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(const SnackBar(content: Text('Logged out')));
                  // Navigate to login and clear back stack
                  Navigator.of(
                    context,
                  ).pushNamedAndRemoveUntil('/login', (route) => false);
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}
