import 'dart:async';

import 'package:candidate_management_frontend/src/core/api/api_client.dart';
import 'package:flutter/material.dart';
import 'package:forui/forui.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import 'candidates_service.dart';
import 'models.dart';

class CandidatesPage extends StatefulWidget {
  const CandidatesPage({super.key});

  @override
  State<CandidatesPage> createState() => _CandidatesPageState();
}

class _CandidatesPageState extends State<CandidatesPage> {
  late final CandidatesService _service;
  List<CandidateResponse> _candidates = [];
  bool _isLoading = false;
  String? _error;
  int _currentPage = 1;
  int _totalPages = 1;
  final TextEditingController _searchController = TextEditingController();
  String _query = '';
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    _service = CandidatesService(context.read<ApiClient>());
    _searchController.addListener(_onSearchChanged);
    _loadCandidates();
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
      _loadCandidates();
    });
  }

  Future<void> _loadCandidates() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      final response = _query.isNotEmpty
          ? await _service.searchCandidates(
              query: _query,
              page: _currentPage,
              pageSize: 20,
            )
          : await _service.getAllCandidates(page: _currentPage, pageSize: 20);
      setState(() {
        _candidates = response.candidates;
        _totalPages = (response.total / response.pageSize).ceil();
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
        // Search field
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
          child: FTextField(
            controller: _searchController,
            label: const Text('Search candidates'),
            hint: 'Type name, email, or phone...',
            description: const Text(
              'Search across name, email, and phone number',
            ),
            maxLines: 1,
            clearable: (value) => value.text.isNotEmpty,
          ),
        ),
        const SizedBox(height: 8),
        Expanded(
          child: Builder(
            builder: (context) {
              if (_isLoading && _candidates.isEmpty) {
                return const Center(child: CircularProgressIndicator());
              }
              if (_error != null && _candidates.isEmpty) {
                return SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.error_outline,
                          size: 48,
                          color: Colors.red,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Error: $_error',
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        const SizedBox(height: 16),
                        FButton(
                          onPress: _loadCandidates,
                          child: const Text('Retry'),
                        ),
                      ],
                    ),
                  ),
                );
              }
              if (_candidates.isEmpty) {
                return SingleChildScrollView(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.people_outline, size: 48),
                      const SizedBox(height: 16),
                      Text(
                        'No candidates found',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      const SizedBox(height: 16),
                      FButton(
                        onPress: _loadCandidates,
                        child: const Text('Refresh'),
                      ),
                    ],
                  ),
                );
              }
              return RefreshIndicator(
                onRefresh: _loadCandidates,
                child: ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: _candidates.length,
                  itemBuilder: (context, index) {
                    final candidate = _candidates[index];
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: _CandidateCard(candidate: candidate),
                    );
                  },
                ),
              );
            },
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
                        _loadCandidates();
                      }
                    : null,
                child: const Text('Previous'),
              ),
              Text('Page $_currentPage of $_totalPages'),
              FButton(
                onPress: _currentPage < _totalPages
                    ? () {
                        setState(() => _currentPage++);
                        _loadCandidates();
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

class _CandidateCard extends StatelessWidget {
  final CandidateResponse candidate;

  const _CandidateCard({required this.candidate});

  @override
  Widget build(BuildContext context) {
    return Material(
      type: MaterialType.transparency,
      child: FCard(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    backgroundColor: Theme.of(context).colorScheme.primary,
                    child: Text(
                      '${candidate.firstName[0]}${candidate.lastName[0]}',
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${candidate.firstName} ${candidate.lastName}',
                          style: Theme.of(context).textTheme.titleMedium
                              ?.copyWith(fontWeight: FontWeight.bold),
                        ),
                        if (candidate.degree != null)
                          Text(
                            candidate.degree!,
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              _InfoRow(icon: Icons.email, label: candidate.email),
              _InfoRow(icon: Icons.phone, label: candidate.phoneNumber),
              if (candidate.location != null)
                _InfoRow(icon: Icons.location_on, label: candidate.location!),
              if (candidate.totalExperience != null)
                _InfoRow(
                  icon: Icons.work,
                  label: '${candidate.totalExperience} years experience',
                ),
              if (candidate.skills != null && candidate.skills!.isNotEmpty) ...[
                const SizedBox(height: 8),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: candidate.skills!
                      .map(
                        (skill) => Material(
                          color: Colors.transparent,
                          child: Chip(
                            label: Text(
                              skill,
                              style: const TextStyle(fontSize: 12),
                            ),
                            materialTapTargetSize:
                                MaterialTapTargetSize.shrinkWrap,
                            visualDensity: VisualDensity.compact,
                          ),
                        ),
                      )
                      .toList(),
                ),
              ],
              const SizedBox(height: 8),
              Text(
                'Added: ${DateFormat.yMMMd().format(candidate.createdAt)}',
                style: Theme.of(
                  context,
                ).textTheme.bodySmall?.copyWith(color: Colors.grey),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;

  const _InfoRow({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 4),
      child: Row(
        children: [
          Icon(icon, size: 16, color: Colors.grey),
          const SizedBox(width: 8),
          Expanded(
            child: Text(label, style: Theme.of(context).textTheme.bodyMedium),
          ),
        ],
      ),
    );
  }
}
