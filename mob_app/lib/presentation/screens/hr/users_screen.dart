import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/hr_provider.dart';
import '../../providers/auth_provider.dart';
import '../../../domain/entities/hr_user.dart';
import 'create_user_screen.dart';
import 'edit_user_screen.dart';

class UsersScreen extends StatefulWidget {
  const UsersScreen({super.key});

  @override
  State<UsersScreen> createState() => _UsersScreenState();
}

class _UsersScreenState extends State<UsersScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<HRProvider>().getUsers();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('User Management'),
        backgroundColor: Colors.purple.shade700,
        foregroundColor: Colors.white,
        actions: [
          Consumer<AuthProvider>(
            builder: (context, authProvider, child) {
              if (authProvider.user?.hasPermission('manage_users') == true) {
                return IconButton(
                  icon: const Icon(Icons.add),
                  onPressed: _navigateToCreateUser,
                  tooltip: 'Create User',
                );
              }
              return const SizedBox.shrink();
            },
          ),
        ],
      ),
      body: Consumer<HRProvider>(
        builder: (context, hrProvider, child) {
          if (hrProvider.isLoadingUsers) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (hrProvider.usersError != null) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.error_outline,
                    size: 64,
                    color: Colors.red.shade400,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Error loading users',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    hrProvider.usersError!,
                    style: Theme.of(context).textTheme.bodyMedium,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: () {
                      hrProvider.getUsers();
                    },
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          if (hrProvider.users.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.people_outline,
                    size: 64,
                    color: Colors.grey.shade400,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'No users found',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'No user records are available at the moment.',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  if (context.read<AuthProvider>().user?.hasPermission('manage_users') == true)
                    Padding(
                      padding: const EdgeInsets.only(top: 24),
                      child: ElevatedButton.icon(
                        onPressed: _navigateToCreateUser,
                        icon: const Icon(Icons.add),
                        label: const Text('Create First User'),
                      ),
                    ),
                ],
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: () => hrProvider.getUsers(),
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: hrProvider.users.length,
              itemBuilder: (context, index) {
                final user = hrProvider.users[index];
                return UserCard(
                  user: user,
                  onEdit: _navigateToEditUser,
                );
              },
            ),
          );
        },
      ),
    );
  }

  void _navigateToCreateUser() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => const CreateUserScreen(),
      ),
    );
  }

  void _navigateToEditUser(HRUserEntity user) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => EditUserScreen(user: user),
      ),
    );
  }
}

class UserCard extends StatelessWidget {
  final HRUserEntity user;
  final Function(HRUserEntity) onEdit;

  const UserCard({
    super.key,
    required this.user,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 4,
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
                  backgroundColor: Colors.purple.shade100,
                  child: Text(
                    (user.firstName.isNotEmpty ? user.firstName[0] : '?').toUpperCase(),
                    style: TextStyle(
                      color: Colors.purple.shade700,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        user.fullName,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        '@${user.username}',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey.shade600,
                        ),
                      ),
                      Text(
                        user.email,
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey.shade500,
                        ),
                      ),
                    ],
                  ),
                ),
                Consumer<AuthProvider>(
                  builder: (context, authProvider, child) {
                    if (authProvider.user?.hasPermission('manage_users') == true) {
                      return IconButton(
                        icon: const Icon(Icons.edit),
                        onPressed: () => onEdit(user),
                        tooltip: 'Edit User',
                      );
                    }
                    return const SizedBox.shrink();
                  },
                ),
              ],
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: user.isActive ? Colors.green.shade50 : Colors.red.shade50,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: user.isActive ? Colors.green.shade200 : Colors.red.shade200,
                ),
              ),
              child: Column(
                children: [
                  _buildInfoRow(
                    'Roles',
                    user.roleNames,
                    color: Colors.purple.shade700,
                  ),
                  _buildInfoRow(
                    'Status',
                    user.isActive ? 'Active' : 'Inactive',
                    color: user.isActive ? Colors.green.shade700 : Colors.red.shade700,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value, {Color? color}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey.shade600,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
