import 'package:candidate_management_frontend/src/core/widgets/page_empty_data_widget.dart';
import 'package:flutter/material.dart';

class CompaniesPage extends StatelessWidget {
  const CompaniesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return PageEmptyDataWidget(
      title: 'No Companies Yet',
      message: 'There are currently no companies to display.',
      icon: Icons.business,
    );
  }
}
