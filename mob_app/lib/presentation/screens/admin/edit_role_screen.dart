import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../data/models/user_models.dart';
import '../../providers/role_provider.dart';

class EditRoleScreen extends StatefulWidget {
  final HRRole role;

  const EditRoleScreen({
    super.key,
    required this.role,
  });

  @override
  State<EditRoleScreen> createState() => _EditRoleScreenState();
}

class _EditRoleScreenState extends State<EditRoleScreen> {
  late Set<int> _selectedPermissionIds;

  @override
  void initState() {
    super.initState();
    _selectedPermissionIds = widget.role.permissions
            ?.map((permission) => permission.id)
            .toSet() ??
        {};
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Edit ${widget.role.name}'),
        backgroundColor: Colors.indigo.shade700,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.save),
            onPressed: _saveChanges,
            tooltip: 'Save Changes',
          ),
        ],
      ),
      body: Consumer<RoleProvider>(
        builder: (context, roleProvider, child) {
          if (roleProvider.permissionsLoading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (roleProvider.permissionsError != null) {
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
                    roleProvider.permissionsError!,
                    style: const TextStyle(fontSize: 16),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () => roleProvider.getPermissions(),
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          return Column(
            children: [
              // Role Info Card
              Card(
                elevation: 4,
                margin: const EdgeInsets.all(16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Role Information',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.indigo.shade700,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Name: ${widget.role.name}',
                        style: const TextStyle(fontSize: 16),
                      ),
                      Text(
                        'Description: ${widget.role.description}',
                        style: const TextStyle(fontSize: 16),
                      ),
                    ],
                  ),
                ),
              ),

              // Permissions List
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: roleProvider.permissions.length,
                  itemBuilder: (context, index) {
                    final permission = roleProvider.permissions[index];
                    final isSelected = _selectedPermissionIds.contains(permission.id);

                    return Card(
                      elevation: 2,
                      margin: const EdgeInsets.only(bottom: 8),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: CheckboxListTile(
                        title: Text(
                          permission.name.replaceAll('_', ' ').toUpperCase(),
                          style: const TextStyle(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        subtitle: Text(permission.description),
                        value: isSelected,
                        onChanged: (bool? value) {
                          setState(() {
                            if (value == true) {
                              _selectedPermissionIds.add(permission.id);
                            } else {
                              _selectedPermissionIds.remove(permission.id);
                            }
                          });
                        },
                        activeColor: Colors.indigo,
                        checkColor: Colors.white,
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Future<void> _saveChanges() async {
    final roleProvider = Provider.of<RoleProvider>(context, listen: false);
    final currentPermissionIds = widget.role.permissions
            ?.map((permission) => permission.id)
            .toSet() ??
        {};

    // Permissions to add
    final permissionsToAdd = _selectedPermissionIds.difference(currentPermissionIds);

    // Permissions to remove
    final permissionsToRemove = currentPermissionIds.difference(_selectedPermissionIds);

    bool success = true;
    String errorMessage = '';

    // Add new permissions
    for (final permissionId in permissionsToAdd) {
      final result = await roleProvider.addPermissionToRole(widget.role.id, permissionId);
      if (!result) {
        success = false;
        errorMessage = 'Failed to add some permissions';
        break;
      }
    }

    // Remove old permissions
    if (success) {
      for (final permissionId in permissionsToRemove) {
        final result = await roleProvider.removePermissionFromRole(widget.role.id, permissionId);
        if (!result) {
          success = false;
          errorMessage = 'Failed to remove some permissions';
          break;
        }
      }
    }

    if (mounted) {
      if (success) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Role permissions updated successfully!'),
            backgroundColor: Colors.green,
            behavior: SnackBarBehavior.floating,
          ),
        );
        Navigator.of(context).pop();
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(errorMessage),
            backgroundColor: Colors.red,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    }
  }
}
