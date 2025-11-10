import 'dart:async';

import 'package:candidate_management_frontend/src/core/api/api_client.dart';
import 'package:candidate_management_frontend/src/core/widgets/page_empty_data_widget.dart';
import 'package:flutter/material.dart';
import 'package:forui/forui.dart';
import 'package:provider/provider.dart';

import 'models.dart';
import 'sub_admins_service.dart';

class SubAdminsPage extends StatefulWidget {
  const SubAdminsPage({super.key});

  @override
  State<SubAdminsPage> createState() => _SubAdminsPageState();
}

class _SubAdminsPageState extends State<SubAdminsPage> {
  late final SubAdminsService _service;
  final TextEditingController _searchController = TextEditingController();
  Timer? _debounce;
  String _query = '';

  bool _isLoading = false;
  String? _error;
  List<UserResponse> _results = [];
  int _currentPage = 1;
  int _totalPages = 1;

  @override
  void initState() {
    super.initState();
    _service = SubAdminsService(context.read<ApiClient>());
    _searchController.addListener(_onSearchChanged);
    // Trigger an initial search so the page loads results on first open.
    // Backend requires q (min_length=1), so we use a default lightweight query.
    const initialQuery = 'a';
    _query = initialQuery;
    // call search immediately (don’t wait for debounce)
    // Use microtask to avoid setState during build warnings.
    Future.microtask(_search);
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged() {
    final next = _searchController.text.trim();
    if (next == _query) return;
    _query = next;
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 350), () {
      _currentPage = 1;
      _search();
    });
  }

  Future<void> _search() async {
    if (_query.isEmpty) {
      setState(() {
        _results = [];
        _totalPages = 1;
        _error = null;
      });
      return;
    }

    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      final resp = await _service.searchSubAdmins(
        query: _query,
        page: _currentPage,
        pageSize: 20,
      );
      setState(() {
        _results = resp.results;
        _totalPages = (resp.total / resp.pageSize).ceil();
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _error = e.toString();
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
          child: FTextField(
            controller: _searchController,
            label: const Text('Search Sub Admins'),
            hint: 'Type name, email, or phone...',
            description: const Text(
              'Admins only — fuzzy search by name, email, or phone',
            ),
            maxLines: 1,
            clearable: (value) => value.text.isNotEmpty,
          ),
        ),
        const SizedBox(height: 8),
        if (_error != null)
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text('Error: $_error'),
          ),
        if (_query.isEmpty && !_isLoading)
          Expanded(
            child: Center(
              child: Text(
                'Start typing to search sub-admins',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),
          )
        else if (_isLoading && _results.isEmpty)
          const Expanded(child: Center(child: CircularProgressIndicator()))
        else if (_results.isEmpty)
          // Expanded(
          //   child: Center(
          //     child: Text(
          //       'No results',
          //       style: Theme.of(context).textTheme.bodyMedium,
          //     ),
          //   ),
          // )
          PageEmptyDataWidget(
            title: 'No Sub-Admins Found',
            message: 'Try adjusting your search criteria.',
            icon: Icons.search_off,
          )
        else
          Expanded(
            child: RefreshIndicator(
              onRefresh: _search,
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: _results.length,
                itemBuilder: (context, index) {
                  final user = _results[index];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: _UserCard(user: user),
                  );
                },
              ),
            ),
          ),
        if (_totalPages > 1) _buildPagination(),
      ],
    );
  }

  Widget _buildPagination() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: FCard(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              FButton(
                onPress: _currentPage > 1
                    ? () {
                        setState(() => _currentPage--);
                        _search();
                      }
                    : null,
                child: const Text('Previous'),
              ),
              Text('Page $_currentPage of $_totalPages'),
              FButton(
                onPress: _currentPage < _totalPages
                    ? () {
                        setState(() => _currentPage++);
                        _search();
                      }
                    : null,
                child: const Text('Next'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _UserCard extends StatelessWidget {
  final UserResponse user;

  const _UserCard({required this.user});

  @override
  Widget build(BuildContext context) {
    return Material(
      type: MaterialType.transparency,
      child: FCard(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              CircleAvatar(
                child: Text(user.name.isNotEmpty ? user.name[0] : '?'),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      user.name,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      user.email,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    if (user.phoneNumber != null)
                      Text(
                        user.phoneNumber!,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
