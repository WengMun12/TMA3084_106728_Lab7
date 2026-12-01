import 'dart:async';

import 'package:flutter/material.dart';

import '../models/service_item.dart';
import '../models/service_icons.dart';
import '../routes.dart';
import '../services/auth_service.dart';
import '../services/service_repository.dart';
import '../app_theme.dart';
import '../utils/messages.dart';
import '../widgets/service_form_sheet.dart';

class ServicePage extends StatefulWidget {
  const ServicePage({super.key});

  @override
  State<ServicePage> createState() => _ServicePageState();
}

class _ServicePageState extends State<ServicePage> {
  final _auth = AuthService();
  final _repository = ServiceRepository();

  Stream<List<ServiceItem>>? _stream;

  @override
  void initState() {
    super.initState();
    final user = _auth.currentUser;
    if (user != null) _stream = _repository.watchServices(user.uid);
  }

  Future<void> _logout() async {
    await _auth.logout();
    if (!mounted) return;
    Navigator.pushNamedAndRemoveUntil(
      context,
      AppRoutes.home,
        (route) => false,
    );
  }

  Future<void> _openForm({ServiceItem? existing}) async {
    final user = _auth.currentUser;
    if (user == null) return;

    final draft = await showModalBottomSheet<ServiceDraft>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (context) => ServiceFormSheet(existing: existing),
    );
    if (draft == null || !mounted) return;

    try {
      if (existing == null) {
        await _repository.addService(
          uid: user.uid,
          title: draft.title,
          description: draft.description,
          iconKey: draft.iconKey,
        );
        if (mounted) showMessage(context, 'Service added');
      } else {
        await _repository.updateService(
          existing.id,
          title: draft.title,
          description: draft.description,
          iconKey: draft.iconKey,
        );
        if (mounted) showMessage(context, 'Service updated');
      }
    } catch (e) {
      if (mounted) showMessage(context, 'Could not save: $e', isError: true);
    }
  }

  Future<void> _confirmDelete(ServiceItem item) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete service?'),
        content: Text('"${item.title}" will be permanently removed.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Colors.red.shade700,
              minimumSize: const Size(100, 44),
            ),
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (confirmed != true || mounted) return;

    try {
      await _repository.deleteService(item.id);
      if (mounted) showMessage(context, 'Service deleted');
    } catch (e) {
      if (mounted) showMessage(context, 'Could not delete: $e', isError: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = _auth.currentUser;
    final stream = _stream;

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Services'),
        actions: [
          IconButton(
            tooltip: 'Logout',
            icon: const Icon(Icons.logout),
            onPressed: _logout,
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: AppColors.accent,
        foregroundColor: Colors.white,
        onPressed: () => _openForm(),
        icon: const Icon(Icons.add),
        label: const Text('Add service'),
      ),
      body: (user == null || stream == null) ? Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Your session has expired'),
            TextButton(
              onPressed: _logout,
              child: const Text('Back to home'),
            ),
          ],
        ),
      ) : StreamBuilder<List<ServiceItem>>(
        stream: stream,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text(
                  'Could not load services. \n${snapshot.error}',
                  textAlign: TextAlign.center,
                ),
              ),
            );
          }
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final items = snapshot.data!;
          return Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 700),
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
                children: [
                  _Greeting(email: user.email ?? 'there', count: items.length),
                  if (items.isEmpty) const _EmptyState(),
                  for (final item in items)
                    _ServiceCard(
                      item: item,
                      onEdit: () => _openForm(existing: item),
                      onDelete: () => _confirmDelete(item),
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _Greeting extends StatelessWidget {
  const _Greeting({required this.email, required this.count});

  final String email;
  final int count;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(
          colors: [AppColors.primaryDark, AppColors.primary],
        ),
      ),
      child: Row(
        children: [
          const CircleAvatar(
            backgroundColor: AppColors.accent,
            child: Icon(Icons.person, color: Colors.white),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  email,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  '$count service${count == 1 ? '' : 's'} saved',
                  style: const TextStyle(color: Colors.white70),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(vertical: 48),
      child: Column(
        children: [
          Icon(Icons.inbox_outlined, size: 64, color: AppColors.muted),
          SizedBox(height: 12),
          Text(
            'No services yet',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
          ),
          SizedBox(height: 4),
          Text(
            'Tap "Add service" to create your first one.',
            style: TextStyle(color: AppColors.muted),
          ),
        ],
      ),
    );
  }
}

class _ServiceCard extends StatelessWidget {
  const _ServiceCard({
    required this.item,
    required this.onEdit,
    required this.onDelete,
  });

  final ServiceItem item;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: const BorderSide(color: Color(0xFFE6E2F5)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              radius: 26,
              backgroundColor: AppColors.primary.withAlpha(25),
              child: Icon(iconForKey(item.iconKey), color: AppColors.primary),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    item.description,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(color: AppColors.muted),
                  ),
                ],
              ),
            ),
            IconButton(
              tooltip: 'Edit',
              icon: const Icon(Icons.edit_outlined, color: AppColors.primary),
              onPressed: onEdit,
            ),
            IconButton(
              tooltip: 'Delete',
              icon: Icon(Icons.delete_outline, color: Colors.red.shade700),
              onPressed: onDelete,
            ),
          ],
        ),
      ),
    );
  }
}
