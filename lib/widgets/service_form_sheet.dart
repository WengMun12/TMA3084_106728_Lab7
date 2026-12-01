import 'package:flutter/material.dart';

import '../models/service_icons.dart';
import '../models/service_item.dart';
import '../app_theme.dart';
import '../utils/validators.dart';

class ServiceDraft {
  const ServiceDraft({
    required this.title,
    required this.description,
    required this.iconKey,
  });

  final String title;
  final String description;
  final String iconKey;
}

class ServiceFormSheet extends StatefulWidget {
  const ServiceFormSheet({super.key, this.existing});

  final ServiceItem? existing;

  @override
  State<ServiceFormSheet> createState() => _ServiceFormSheetState();
}

class _ServiceFormSheetState extends State<ServiceFormSheet> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleController;
  late final TextEditingController _descriptionController;
  late String _iconKey;

  bool get _isEditing => widget.existing != null;

  @override
  void initState() {
    super.initState();
    final item = widget.existing;
    _titleController = TextEditingController(text: item?.title ?? '');
    _descriptionController = TextEditingController(text: item?.description ?? '');
    _iconKey = item?.iconKey ?? kDefaultIconKey;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    Navigator.pop(
      context,
      ServiceDraft(
        title: _titleController.text.trim(),
        description: _descriptionController.text.trim(),
        iconKey: _iconKey,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 24,
        right: 24,
        bottom: MediaQuery.of(context).viewInsets.bottom + 24,
      ),
      child: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                _isEditing ? 'Edit service' : 'Add new service',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _titleController,
                textCapitalization: TextCapitalization.sentences,
                decoration: const InputDecoration(
                  labelText: 'Service title',
                  prefixIcon: Icon(Icons.title),
                ),
                validator: (v) => Validators.required(v, 'Title'),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _descriptionController,
                maxLines: 3,
                textCapitalization: TextCapitalization.sentences,
                decoration: const InputDecoration(
                  labelText: 'Description',
                  alignLabelWithHint: true,
                  prefixIcon: Padding(
                    padding: EdgeInsets.only(bottom: 44),
                    child: Icon(Icons.notes),
                  ),
                ),
                validator: (v) => Validators.required(v, 'Description'),
              ),
              const SizedBox(height: 16),
              const Text(
                'Choose an icon',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  for (final entry in kServiceIcons.entries)
                    InkWell(
                      customBorder: const CircleBorder(),
                      onTap: () => setState(() => _iconKey = entry.key),
                      child: CircleAvatar(
                        radius: 24,
                        backgroundColor: _iconKey == entry.key
                          ? AppColors.primary : AppColors.primary.withAlpha(25),
                        child: Icon(
                          entry.value,
                          color: _iconKey == entry.key ? Colors.white : AppColors.primary,
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 24),
              FilledButton.icon(
                onPressed: _save,
                icon: Icon(_isEditing ? Icons.save : Icons.add),
                label: Text(_isEditing ? 'Save changes' : 'Add services'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}