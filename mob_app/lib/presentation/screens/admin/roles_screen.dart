import 'package:flutter/material.dart';
import 'package:mob_app/data/models/user_models.dart';
import 'package:provider/provider.dart';
import '../../providers/role_provider.dart';
import 'edit_role_screen.dart';

class RolesScreen extends StatefulWidget {
  const RolesScreen({super.key});

  @override
  State<RolesScreen> createState() => _RolesScreenState();
}

class _RolesScreenState extends State<RolesScreen> {
  @override
  void initState() {
    super.initState();
    // Defer data loading until after the first build to avoid setState during build
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadData();
    });
  }

  Future<void> _loadData() async {
    final roleProvider = Provider.of<RoleProvider>(context, listen: false);
    await Future.wait([
      roleProvider.getRoles(),
      roleProvider.getPermissions(),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Role Management'),
        backgroundColor: Colors.indigo.shade700,
        foregroundColor: Colors.white,
      ),
      body: Consumer<RoleProvider>(
        builder: (context, roleProvider, child) {
          if (roleProvider.rolesLoading || roleProvider.permissionsLoading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (roleProvider.rolesError != null || roleProvider.permissionsError != null) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.error_outline,
                    size: 64,
                    color: Colors.red,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    roleProvider.rolesError ?? roleProvider.permissionsError ?? 'An error occurred',
                    style: const TextStyle(fontSize: 16),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: _loadData,
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: _loadData,
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: roleProvider.roles.length,
              itemBuilder: (context, index) {
                final role = roleProvider.roles[index];
                return RoleCard(role: role);
              },
            ),
          );
        },
      ),
    );
  }
}

class RoleCard extends StatelessWidget {
  final HRRole role;

  const RoleCard({
    super.key,
    required this.role,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: Colors.indigo.shade100,
                  child: Text(
                    role.name.isNotEmpty ? role.name[0].toUpperCase() : '?',
                    style: TextStyle(
                      color: Colors.indigo.shade700,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        role.name,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        role.description,
                        style: TextStyle(
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.edit),
                  onPressed: () => _navigateToEditRole(context, role),
                  tooltip: 'Edit Role Permissions',
                ),
              ],
            ),
            const SizedBox(height: 16),
            const Text(
              'Permissions:',
              style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 8),
            if (role.permissions != null && role.permissions!.isNotEmpty)
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: role.permissions!.map((permission) {
                  return Chip(
                    label: Text(
                      permission.name.replaceAll('_', ' ').toUpperCase(),
                      style: const TextStyle(fontSize: 12),
                    ),
                    backgroundColor: Colors.indigo.shade50,
                    side: BorderSide(color: Colors.indigo.shade200),
                  );
                }).toList(),
              )
            else
              Text(
                'No permissions assigned',
                style: TextStyle(
                  color: Colors.grey.shade600,
                  fontStyle: FontStyle.italic,
                ),
              ),
          ],
        ),
      ),
    );
  }

  void _navigateToEditRole(BuildContext context, HRRole role) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => EditRoleScreen(role: role),
      ),
    );
  }
}
