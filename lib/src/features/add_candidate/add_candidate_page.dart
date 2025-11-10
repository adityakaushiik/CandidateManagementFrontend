import 'package:candidate_management_frontend/src/core/api/api_client.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:forui/forui.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import 'add_candidate_service.dart';

class AddCandidatePage extends StatefulWidget {
  const AddCandidatePage({super.key, this.publicMode = false});

  /// When true, adjusts behavior for unauthenticated public submissions:
  /// - Button text becomes 'Submit'
  /// - After success, navigates to a success page instead of popping
  final bool publicMode;

  @override
  State<AddCandidatePage> createState() => _AddCandidatePageState();
}

class _AddCandidatePageState extends State<AddCandidatePage> {
  late final AddCandidateService _service;
  final _formKey = GlobalKey<FormState>();

  // Controllers for required fields
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _phoneNumberController = TextEditingController();
  final _totalExperienceController = TextEditingController();
  DateTime? _dateOfBirth;

  // Controllers for optional fields
  final _emailController = TextEditingController();
  final _locationController = TextEditingController();
  final _degreeController = TextEditingController();
  final _skillsController = TextEditingController();

  // Links controllers
  final _linkedinController = TextEditingController();
  final _githubController = TextEditingController();
  final _portfolioController = TextEditingController();
  final _otherLinksController = TextEditingController();

  // Optional field chips (for removable fields)
  final Set<String> _removedFields = <String>{};

  bool _isProcessing = false;
  bool _isSubmitting = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _service = AddCandidateService(context.read<ApiClient>());
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _phoneNumberController.dispose();
    _totalExperienceController.dispose();
    _emailController.dispose();
    _locationController.dispose();
    _degreeController.dispose();
    _skillsController.dispose();
    _linkedinController.dispose();
    _githubController.dispose();
    _portfolioController.dispose();
    _otherLinksController.dispose();
    super.dispose();
  }

  Future<void> _pickAndParseResume() async {
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf', 'doc', 'docx'],
        withData: true, // This ensures bytes are available on web
      );

      if (result != null) {
        setState(() {
          _isProcessing = true;
          _error = null;
        });

        final file = result.files.single;

        // On web, bytes will be available and path will be null
        // On other platforms, path will be available
        final parsedData = await _service.parseResume(
          filePath: file.bytes == null ? file.path : null,
          bytes: file.bytes,
          fileName: file.name,
        );

        // Extract the actual data from the nested response
        final data = parsedData['data'] ?? parsedData;

        // Populate form fields with parsed data
        setState(() {
          // Parse full name into first and last name
          if (data['name'] != null) {
            final nameParts = (data['name'] as String).split(' ');
            if (nameParts.isNotEmpty) {
              _firstNameController.text = nameParts.first;
              if (nameParts.length > 1) {
                _lastNameController.text = nameParts.sublist(1).join(' ');
              }
            }
          }

          // Handle phone number (mobile_number in API)
          if (data['mobile_number'] != null) {
            _phoneNumberController.text = data['mobile_number'].toString();
          }

          // Parse total_experience string (e.g., "1.9 years" -> 1)
          if (data['total_experience'] != null) {
            final expString = data['total_experience'].toString();
            // Extract number from string like "1.9 years"
            final expMatch = RegExp(r'(\d+\.?\d*)').firstMatch(expString);
            if (expMatch != null) {
              final expValue = double.tryParse(expMatch.group(1)!);
              if (expValue != null) {
                _totalExperienceController.text = expValue.round().toString();
              }
            }
          }

          if (data['date_of_birth'] != null) {
            try {
              _dateOfBirth = DateTime.parse(data['date_of_birth']);
            } catch (e) {
              // Ignore parse errors
            }
          }

          // Optional fields
          if (data['email'] != null) {
            _emailController.text = data['email'];
          }
          if (data['location'] != null) {
            _locationController.text = data['location'];
          }
          if (data['degree'] != null) {
            _degreeController.text = data['degree'];
          }
          if (data['skills'] != null && data['skills'] is List) {
            _skillsController.text = (data['skills'] as List).join(', ');
          }

          // Links
          if (data['links'] != null) {
            final links = data['links'] as Map<String, dynamic>;
            if (links['linkedin'] != null &&
                links['linkedin'].toString().isNotEmpty) {
              _linkedinController.text = links['linkedin'];
            }
            if (links['github'] != null &&
                links['github'].toString().isNotEmpty) {
              _githubController.text = links['github'];
            }
            if (links['portfolio'] != null &&
                links['portfolio'].toString().isNotEmpty) {
              _portfolioController.text = links['portfolio'];
            }
            if (links['other'] != null && links['other'] is List) {
              _otherLinksController.text = (links['other'] as List).join(', ');
            }
          }

          _isProcessing = false;
        });

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Resume parsed successfully!'),
              backgroundColor: Colors.green,
            ),
          );
        }
      }
    } catch (e) {
      setState(() {
        _error = 'Error parsing resume: $e';
        _isProcessing = false;
      });
    }
  }

  Future<void> _selectDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _dateOfBirth ?? DateTime(2000),
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
    );

    if (picked != null) {
      setState(() {
        _dateOfBirth = picked;
      });
    }
  }

  Future<void> _submitForm() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (_dateOfBirth == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select date of birth'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    setState(() {
      _isSubmitting = true;
      _error = null;
    });

    try {
      // Parse skills
      List<String>? skills;
      if (!_removedFields.contains('skills') &&
          _skillsController.text.isNotEmpty) {
        skills = _skillsController.text
            .split(',')
            .map((s) => s.trim())
            .where((s) => s.isNotEmpty)
            .toList();
      }

      // Parse links
      Map<String, dynamic>? links;
      if (!_removedFields.contains('links')) {
        if (_linkedinController.text.isNotEmpty ||
            _githubController.text.isNotEmpty ||
            _portfolioController.text.isNotEmpty ||
            _otherLinksController.text.isNotEmpty) {
          links = {};
          if (_linkedinController.text.isNotEmpty) {
            links['linkedin'] = _linkedinController.text;
          }
          if (_githubController.text.isNotEmpty) {
            links['github'] = _githubController.text;
          }
          if (_portfolioController.text.isNotEmpty) {
            links['portfolio'] = _portfolioController.text;
          }
          if (_otherLinksController.text.isNotEmpty) {
            links['other'] = _otherLinksController.text
                .split(',')
                .map((s) => s.trim())
                .where((s) => s.isNotEmpty)
                .toList();
          }
        }
      }

      await _service.createCandidate(
        firstName: _firstNameController.text,
        lastName: _lastNameController.text,
        dateOfBirth: _dateOfBirth!,
        phoneNumber: _phoneNumberController.text,
        totalExperience: int.parse(_totalExperienceController.text),
        email:
            !_removedFields.contains('email') &&
                _emailController.text.isNotEmpty
            ? _emailController.text
            : null,
        location:
            !_removedFields.contains('location') &&
                _locationController.text.isNotEmpty
            ? _locationController.text
            : null,
        degree:
            !_removedFields.contains('degree') &&
                _degreeController.text.isNotEmpty
            ? _degreeController.text
            : null,
        skills: skills,
        links: links,
      );

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              widget.publicMode
                  ? 'Submitted successfully!'
                  : 'Candidate added successfully!',
            ),
            backgroundColor: Colors.green,
          ),
        );

        // Adjust navigation based on mode
        if (widget.publicMode) {
          Navigator.pushReplacementNamed(context, '/candidate-submitted');
        } else {
          // Navigate back for admin flow
          Navigator.pop(context);
        }
      }
    } catch (e) {
      setState(() {
        _error = 'Error creating candidate: $e';
        _isSubmitting = false;
      });
    }
  }

  void _removeField(String fieldName) {
    setState(() {
      _removedFields.add(fieldName);
    });
  }

  void _restoreField(String fieldName) {
    setState(() {
      _removedFields.remove(fieldName);
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Resume Upload Section
            FCard(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Icon(
                      Icons.cloud_upload,
                      size: 48,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Parse Resume (Optional)',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Upload a resume to auto-fill the form',
                      style: Theme.of(context).textTheme.bodyMedium,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    FButton(
                      onPress: _isProcessing || _isSubmitting
                          ? null
                          : _pickAndParseResume,
                      child: _isProcessing
                          ? const Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                SizedBox(
                                  width: 16,
                                  height: 16,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                ),
                                SizedBox(width: 8),
                                Text('Parsing...'),
                              ],
                            )
                          : const Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(Icons.upload_file),
                                SizedBox(width: 8),
                                Text('Upload Resume'),
                              ],
                            ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            // Required Fields Section
            Text(
              'Required Information',
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            FCard(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    TextFormField(
                      controller: _firstNameController,
                      decoration: const InputDecoration(
                        labelText: 'First Name *',
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'First name is required';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _lastNameController,
                      decoration: const InputDecoration(
                        labelText: 'Last Name *',
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Last name is required';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
                    InkWell(
                      onTap: _selectDate,
                      child: InputDecorator(
                        decoration: const InputDecoration(
                          labelText: 'Date of Birth *',
                          border: OutlineInputBorder(),
                          suffixIcon: Icon(Icons.calendar_today),
                        ),
                        child: Text(
                          _dateOfBirth != null
                              ? DateFormat('yyyy-MM-dd').format(_dateOfBirth!)
                              : 'Select date',
                          style: TextStyle(
                            color: _dateOfBirth != null
                                ? Colors.black87
                                : Colors.grey,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _phoneNumberController,
                      decoration: const InputDecoration(
                        labelText: 'Phone Number *',
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Phone number is required';
                        }
                        return null;
                      },
                    ),

                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _totalExperienceController,
                      decoration: const InputDecoration(
                        labelText: 'Total Experience (years) *',
                        border: OutlineInputBorder(),
                      ),
                      keyboardType: TextInputType.number,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Total experience is required';
                        }
                        if (int.tryParse(value) == null) {
                          return 'Please enter a valid number';
                        }
                        return null;
                      },
                    ),

                    const SizedBox(height: 16),
                    FDateField(label: Text('Date of Birth')),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            // Optional Fields Section
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Optional Information',
                  style: Theme.of(
                    context,
                  ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                ),
                if (_removedFields.isNotEmpty)
                  TextButton.icon(
                    onPressed: () {
                      setState(() {
                        _removedFields.clear();
                      });
                    },
                    icon: const Icon(Icons.restore),
                    label: const Text('Restore All'),
                  ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              'Click the X icon to remove optional fields',
              style: Theme.of(
                context,
              ).textTheme.bodySmall?.copyWith(color: Colors.grey),
            ),
            const SizedBox(height: 16),

            // Email Field
            if (!_removedFields.contains('email'))
              Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: FCard(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Email',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            IconButton(
                              icon: const Icon(Icons.close, size: 20),
                              onPressed: () => _removeField('email'),
                              tooltip: 'Remove this field',
                            ),
                          ],
                        ),

                        TextFormField(
                          controller: _emailController,
                          decoration: const InputDecoration(
                            labelText: 'Email',
                            border: OutlineInputBorder(),
                          ),
                          keyboardType: TextInputType.emailAddress,
                        ),
                      ],
                    ),
                  ),
                ),
              ),

            // Location Field
            if (!_removedFields.contains('location'))
              Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: FCard(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Location',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            IconButton(
                              icon: const Icon(Icons.close, size: 20),
                              onPressed: () => _removeField('location'),
                              tooltip: 'Remove this field',
                            ),
                          ],
                        ),
                        TextFormField(
                          controller: _locationController,
                          decoration: const InputDecoration(
                            labelText: 'Location',
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

            // Degree Field
            if (!_removedFields.contains('degree'))
              Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: FCard(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Degree',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            IconButton(
                              icon: const Icon(Icons.close, size: 20),
                              onPressed: () => _removeField('degree'),
                              tooltip: 'Remove this field',
                            ),
                          ],
                        ),
                        TextFormField(
                          controller: _degreeController,
                          decoration: const InputDecoration(
                            labelText: 'Degree',
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

            // Skills Field
            if (!_removedFields.contains('skills'))
              Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: FCard(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Skills',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            IconButton(
                              icon: const Icon(Icons.close, size: 20),
                              onPressed: () => _removeField('skills'),
                              tooltip: 'Remove this field',
                            ),
                          ],
                        ),
                        TextFormField(
                          controller: _skillsController,
                          decoration: const InputDecoration(
                            labelText: 'Skills (comma-separated)',
                            border: OutlineInputBorder(),
                            hintText: 'e.g., Python, JavaScript, AWS',
                          ),
                          maxLines: 2,
                        ),
                      ],
                    ),
                  ),
                ),
              ),

            // Links Field
            if (!_removedFields.contains('links'))
              Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: FCard(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Links',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            IconButton(
                              icon: const Icon(Icons.close, size: 20),
                              onPressed: () => _removeField('links'),
                              tooltip: 'Remove this section',
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        TextFormField(
                          controller: _linkedinController,
                          decoration: const InputDecoration(
                            labelText: 'LinkedIn',
                            border: OutlineInputBorder(),
                            prefixIcon: Icon(Icons.link),
                          ),
                        ),
                        const SizedBox(height: 12),
                        TextFormField(
                          controller: _githubController,
                          decoration: const InputDecoration(
                            labelText: 'GitHub',
                            border: OutlineInputBorder(),
                            prefixIcon: Icon(Icons.code),
                          ),
                        ),
                        const SizedBox(height: 12),
                        TextFormField(
                          controller: _portfolioController,
                          decoration: const InputDecoration(
                            labelText: 'Portfolio',
                            border: OutlineInputBorder(),
                            prefixIcon: Icon(Icons.web),
                          ),
                        ),
                        const SizedBox(height: 12),
                        TextFormField(
                          controller: _otherLinksController,
                          decoration: const InputDecoration(
                            labelText: 'Other Links (comma-separated)',
                            border: OutlineInputBorder(),
                            prefixIcon: Icon(Icons.link),
                          ),
                          maxLines: 2,
                        ),
                      ],
                    ),
                  ),
                ),
              ),

            // Removed fields chips
            if (_removedFields.isNotEmpty) ...[
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: _removedFields.map((field) {
                  return Material(
                    color: Colors.transparent,
                    child: Chip(
                      label: Text('$field (removed)'),
                      deleteIcon: const Icon(Icons.restore, size: 18),
                      onDeleted: () => _restoreField(field),
                    ),
                  );
                }).toList(),
              ),
            ],

            const SizedBox(height: 24),

            // Error Message
            if (_error != null) ...[
              FCard(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(Icons.error, color: Colors.red),
                      const SizedBox(width: 12),
                      Expanded(
                        child: SelectableText(
                          _error!,
                          style: const TextStyle(color: Colors.red),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
            ],

            // Submit Button
            FButton(
              onPress: _isSubmitting || _isProcessing ? null : _submitForm,
              child: _isSubmitting
                  ? const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(width: 8),
                        Text('Submitting...'),
                      ],
                    )
                  : Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.check),
                        const SizedBox(width: 8),
                        Text(widget.publicMode ? 'Submit' : 'Add Candidate'),
                      ],
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

// A standalone Forui-only demo widget named `Build` showcasing various Forui components.
// class Build extends StatefulWidget {
//   const Build({super.key});
//
//   @override
//   State<Build> createState() => _BuildState();
// }
//
// class _BuildState extends State<Build> {
//   // Controllers for text fields
//   final TextEditingController _textController = TextEditingController();
//   final TextEditingController _textFormController = TextEditingController();
//
//   @override
//   void dispose() {
//     _textController.dispose();
//     _textFormController.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return SingleChildScrollView(
//       padding: const EdgeInsets.all(16),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.stretch,
//         children: [
//           // Button
//           FButton(onPress: () {}, child: const Text('Button')),
//           const SizedBox(height: 16),
//
//           // Text Field
//           FLabel(axis: Axis.horizontal, child: const Text('Text Field')),
//           const SizedBox(height: 8),
//           FTextField(
//             controller: _textController,
//             label: const Text('Your name'),
//             hint: 'John Doe',
//             clearable: (c) => c.text.isNotEmpty,
//           ),
//           const SizedBox(height: 16),
//
//           // Text Form Field
//           FLabel(axis: Axis.horizontal, child: const Text('Text Form Field')),
//           const SizedBox(height: 8),
//           FTextFormField(
//             controller: _textFormController,
//             label: const Text('Email'),
//             hint: 'john@doe.com',
//             description: const Text('We will never share your email.'),
//             validator: (v) => (v == null || v.isEmpty) ? 'Required' : null,
//             clearable: (c) => c.text.isNotEmpty,
//           ),
//           const SizedBox(height: 16),
//
//           // Autocomplete placeholder
//           FCard(
//             child: Padding(
//               padding: const EdgeInsets.all(12),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: const [
//                   FLabel(axis: Axis.horizontal, child: Text('Autocomplete')),
//                   SizedBox(height: 8),
//                   Text('TODO: Add FAutocomplete here'),
//                 ],
//               ),
//             ),
//           ),
//           const SizedBox(height: 16),
//
//           // Checkbox placeholder
//           FCard(
//             child: Padding(
//               padding: const EdgeInsets.all(12),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: const [
//                   FLabel(axis: Axis.horizontal, child: Text('Checkbox')),
//                   SizedBox(height: 8),
//                   Text('TODO: Add FCheckbox here'),
//                 ],
//               ),
//             ),
//           ),
//           const SizedBox(height: 16),
//
//           // Date Field placeholder
//           FCard(
//             child: Padding(
//               padding: const EdgeInsets.all(12),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: const [
//                   FLabel(axis: Axis.horizontal, child: Text('Date Field')),
//                   SizedBox(height: 8),
//                   Text('TODO: Add FDateField here'),
//                 ],
//               ),
//             ),
//           ),
//           const SizedBox(height: 16),
//
//           // Multi Select placeholder
//           FCard(
//             child: Padding(
//               padding: const EdgeInsets.all(12),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: const [
//                   FLabel(axis: Axis.horizontal, child: Text('Multi Select')),
//                   SizedBox(height: 8),
//                   Text('TODO: Add FMultiSelect here'),
//                 ],
//               ),
//             ),
//           ),
//           const SizedBox(height: 16),
//
//           // Picker placeholder
//           FCard(
//             child: Padding(
//               padding: const EdgeInsets.all(12),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: const [
//                   FLabel(axis: Axis.horizontal, child: Text('Picker')),
//                   SizedBox(height: 8),
//                   Text('TODO: Add FPicker here'),
//                 ],
//               ),
//             ),
//           ),
//           const SizedBox(height: 16),
//
//           // Radio placeholder
//           FCard(
//             child: Padding(
//               padding: const EdgeInsets.all(12),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: const [
//                   FLabel(axis: Axis.horizontal, child: Text('Radio')),
//                   SizedBox(height: 8),
//                   Text('TODO: Add FRadio group here'),
//                 ],
//               ),
//             ),
//           ),
//           const SizedBox(height: 16),
//
//           // Select placeholder
//           FCard(
//             child: Padding(
//               padding: const EdgeInsets.all(12),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: const [
//                   FLabel(axis: Axis.horizontal, child: Text('Select')),
//                   SizedBox(height: 8),
//                   Text('TODO: Add FSelect here'),
//                 ],
//               ),
//             ),
//           ),
//           const SizedBox(height: 16),
//
//           // Select Group placeholder
//           FCard(
//             child: Padding(
//               padding: const EdgeInsets.all(12),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: const [
//                   FLabel(axis: Axis.horizontal, child: Text('Select Group')),
//                   SizedBox(height: 8),
//                   Text('TODO: Add FSelectGroup here'),
//                 ],
//               ),
//             ),
//           ),
//           const SizedBox(height: 16),
//
//           // Slider placeholder
//           FCard(
//             child: Padding(
//               padding: const EdgeInsets.all(12),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: const [
//                   FLabel(axis: Axis.horizontal, child: Text('Slider')),
//                   SizedBox(height: 8),
//                   Text('TODO: Add FSlider here'),
//                 ],
//               ),
//             ),
//           ),
//           const SizedBox(height: 16),
//
//           // Switch placeholder
//           FCard(
//             child: Padding(
//               padding: const EdgeInsets.all(12),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: const [
//                   FLabel(axis: Axis.horizontal, child: Text('Switch')),
//                   SizedBox(height: 8),
//                   Text('TODO: Add FSwitch here'),
//                 ],
//               ),
//             ),
//           ),
//           const SizedBox(height: 16),
//
//           // Time Field placeholder
//           FCard(
//             child: Padding(
//               padding: const EdgeInsets.all(12),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: const [
//                   FLabel(axis: Axis.horizontal, child: Text('Time Field')),
//                   SizedBox(height: 8),
//                   Text('TODO: Add FTimeField here'),
//                 ],
//               ),
//             ),
//           ),
//           const SizedBox(height: 16),
//
//           // Time Picker placeholder
//           FCard(
//             child: Padding(
//               padding: const EdgeInsets.all(12),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: const [
//                   FLabel(axis: Axis.horizontal, child: Text('Time Picker')),
//                   SizedBox(height: 8),
//                   Text('TODO: Add FTimePicker here'),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
