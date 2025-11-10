import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:forui/forui.dart';
import 'package:provider/provider.dart';

import 'src/core/api/api_client.dart';
import 'src/core/constants/common_constants.dart';
import 'src/core/navigation/nav_config.dart';
import 'src/core/services/toaster_service.dart';
import 'src/core/styles/app_styles.dart'; // Importing app_styles.dart
import 'src/core/widgets/app_sidebar.dart';
import 'src/core/widgets/clean_page.dart';
import 'src/features/add_candidate/add_candidate_page.dart';
import 'src/features/add_candidate/candidate_submitted_page.dart';
import 'src/features/auth/login_page.dart';

// Page widgets are referenced via nav_config builders; no direct imports needed here.

void main() {
  // Disable debug paint indicators (removes yellow underlines)
  debugPaintSizeEnabled = false;
  debugPaintBaselinesEnabled = false;
  debugPaintPointersEnabled = false;

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ApiClient(),
      child: FTheme(
        data: FThemes.zinc.light,
        child: FToaster(
          child: MaterialApp(
            title: 'Candidate Management',
            debugShowCheckedModeBanner: false,
            theme: ThemeData(
              colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
              useMaterial3: true,
            ),
            navigatorKey: ToasterService.navigatorKey,
            // home: const AuthGate(), // remove home to allow deep linking
            routes: {
              '/': (context) => const AuthGate(),
              '/add-candidate': (context) => Scaffold(
                appBar: AppBar(title: const Text('Add Candidate')),
                body: const AddCandidatePage(),
              ),
              '/login': (context) => const LoginPage(),
              // Public, unauthenticated routes
              '/apply': (context) => const CleanPage(
                // Headerless clean page
                child: AddCandidatePage(publicMode: true),
              ),
              '/candidate-submitted': (context) =>
                  const CleanPage(child: CandidateSubmittedPage()),
              // Existing experimental clean route (optional)
              // '/wa': (context) => const CleanPage(variant: 'wa'),
            },
          ),
        ),
      ),
    );
  }
}

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    final apiClient = context.watch<ApiClient>();

    if (!apiClient.authInitialized) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final token = apiClient.accessToken;
    if (token == null || token.isEmpty) {
      return const LoginPage();
    }

    return const HomeShell();
  }
}

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _currentIndex = 0;

  void _navigateToPage(int index) {
    setState(() => _currentIndex = index);
  }

  void _openSidebar() {
    showFSheet(
      context: context,
      side: FLayout.ltr,
      builder: (context) => AppSidebar(
        currentIndex: _currentIndex,
        onNavigate: _navigateToPage,
        onAddCandidate: () => Navigator.pushNamed(context, '/add-candidate'),
        onRefresh: () => setState(() {}),
      ),
    );
  }

  FHeader _buildHeader(String title) {
    return FHeader(
      title: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.menu),
            tooltip: 'Open Menu',
            onPressed: _openSidebar,
          ),
          const SizedBox(width: 5),
          Text(title, style: AppTextStyles.header),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final apiClient = context.watch<ApiClient>();
    final role = UserRoles.fromId(
      (apiClient.currentUser?['role_id'] as num?)?.toInt(),
    );
    final navItems = visibleNavItemsForRole(role);
    if (_currentIndex >= navItems.length) {
      _currentIndex = 0;
    }
    final currentItem = navItems[_currentIndex];
    final content = Stack(
      children: [
        currentItem.builder(context),
        if (apiClient.isLoading)
          const Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: SizedBox(height: 3, child: LinearProgressIndicator()),
          ),
      ],
    );

    return FScaffold(
      header: _buildHeader(currentItem.label),
      footer: FBottomNavigationBar(
        index: _currentIndex,
        onChange: (index) => setState(() => _currentIndex = index),
        children: [
          for (final item in navItems)
            FBottomNavigationBarItem(
              icon: Icon(item.icon),
              label: Text(item.label),
            ),
        ],
      ),
      child: content,
    );
  }
}
