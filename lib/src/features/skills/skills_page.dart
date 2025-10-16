import 'package:candidate_management_frontend/src/core/api/api_client.dart';
import 'package:flutter/material.dart';
import 'package:forui/forui.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import 'models.dart';
import 'skills_service.dart';

class SkillsPage extends StatefulWidget {
  const SkillsPage({super.key});

  @override
  State<SkillsPage> createState() => _SkillsPageState();
}

class _SkillsPageState extends State<SkillsPage> {
  late final SkillsService _service;
  List<SkillResponse> _skills = [];
  bool _isLoading = false;
  String? _error;
  int _currentPage = 1;
  int _totalPages = 1;

  @override
  void initState() {
    super.initState();
    _service = SkillsService(context.read<ApiClient>());
    _loadSkills();
  }

  Future<void> _loadSkills() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      final response = await _service.getAllSkills(
        page: _currentPage,
        pageSize: 20,
      );
      setState(() {
        _skills = response.skills;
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
    if (_isLoading && _skills.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_error != null && _skills.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, size: 48, color: Colors.red),
              const SizedBox(height: 16),
              Text('Error: $_error'),
              const SizedBox(height: 16),
              FButton(onPress: _loadSkills, child: const Text('Retry')),
            ],
          ),
        ),
      );
    }

    if (_skills.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.extension_outlined, size: 48),
            const SizedBox(height: 16),
            const Text('No skills found'),
            const SizedBox(height: 16),
            FButton(onPress: _loadSkills, child: const Text('Refresh')),
          ],
        ),
      );
    }

    return Column(
      children: [
        Expanded(
          child: RefreshIndicator(
            onRefresh: _loadSkills,
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _skills.length,
              itemBuilder: (context, index) {
                final skill = _skills[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: _SkillCard(skill: skill),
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
                        _loadSkills();
                      }
                    : null,
                child: const Text('Previous'),
              ),
              Text('Page $_currentPage of $_totalPages'),
              FButton(
                onPress: _currentPage < _totalPages
                    ? () {
                        setState(() => _currentPage++);
                        _loadSkills();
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

class _SkillCard extends StatelessWidget {
  final SkillResponse skill;

  const _SkillCard({required this.skill});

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
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.primaryContainer,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(
                      Icons.extension,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          skill.name,
                          style: Theme.of(context).textTheme.titleMedium
                              ?.copyWith(fontWeight: FontWeight.bold),
                        ),
                        if (skill.category != null)
                          Material(
                            color: Colors.transparent,
                            child: Chip(
                              label: Text(
                                skill.category!,
                                style: const TextStyle(fontSize: 11),
                              ),
                              materialTapTargetSize:
                                  MaterialTapTargetSize.shrinkWrap,
                              visualDensity: VisualDensity.compact,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
              if (skill.description != null) ...[
                const SizedBox(height: 12),
                Text(
                  skill.description!,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
              const SizedBox(height: 8),
              Text(
                'Added: ${DateFormat.yMMMd().format(skill.createdAt)}',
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
