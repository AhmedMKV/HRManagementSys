import 'package:flutter/material.dart';
import 'package:mob_app/presentation/screens/hr/create_employee_screen.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import 'payroll/salaries_screen.dart';
import 'hr/employees_screen.dart';
import 'hr/users_screen.dart';
import 'admin/roles_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        backgroundColor: Colors.blue.shade700,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => _handleLogout(context),
            tooltip: 'Logout',
          ),
        ],
      ),
      body: Consumer<AuthProvider>(
        builder: (context, authProvider, child) {
          final user = authProvider.user;
          
          if (user == null) {
            return const Center(
              child: Text('No user data available'),
            );
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Welcome Card
                Card(
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            CircleAvatar(
                              radius: 30,
                              backgroundColor: Colors.blue.shade700,
                              child: Text(
                                user.firstName?.isNotEmpty == true 
                                    ? user.firstName![0].toUpperCase()
                                    : user.username[0].toUpperCase(),
                                style: const TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Welcome, ${user.fullName}!',
                                    style: const TextStyle(
                                      fontSize: 24,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    user.jobTitle ?? 'Employee',
                                    style: TextStyle(
                                      fontSize: 16,
                                      color: Colors.grey.shade600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                // User Information Card
                Card(
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'User Information',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.blue.shade700,
                          ),
                        ),
                        const SizedBox(height: 16),
                        _buildInfoRow('Username', user.username),
                        _buildInfoRow('Email', user.email),
                        if (user.firstName != null) 
                          _buildInfoRow('First Name', user.firstName!),
                        if (user.lastName != null) 
                          _buildInfoRow('Last Name', user.lastName!),
                        if (user.phoneNumber != null) 
                          _buildInfoRow('Phone', user.phoneNumber!),
                        if (user.department != null) 
                          _buildInfoRow('Department', user.department!),
                        if (user.jobTitle != null) 
                          _buildInfoRow('Job Title', user.jobTitle!),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                // Permissions Card
                Card(
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Your Permissions',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.blue.shade700,
                          ),
                        ),
                        const SizedBox(height: 16),
                        if (user.permissions.isEmpty)
                          Text(
                            'No permissions assigned',
                            style: TextStyle(
                              color: Colors.grey.shade600,
                              fontStyle: FontStyle.italic,
                            ),
                          )
                        else
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: user.permissions.map((permission) {
                              return Chip(
                                label: Text(
                                  permission.replaceAll('_', ' ').toUpperCase(),
                                  style: const TextStyle(fontSize: 12),
                                ),
                                backgroundColor: Colors.blue.shade100,
                                side: BorderSide(color: Colors.blue.shade300),
                              );
                            }).toList(),
                          ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                // Quick Actions
                Card(
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Quick Actions',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.blue.shade700,
                          ),
                        ),
                        const SizedBox(height: 16),
                        if (user.hasPermission('view_employees'))
                          _buildActionButton(
                            context,
                            'View Employees',
                            Icons.people,
                            Colors.green,
                          ),
                        if (user.hasPermission('create_employee'))
                          _buildActionButton(
                            context,
                            'Create Employee',
                            Icons.person_add,
                            Colors.orange,
                          ),
                        if (user.hasPermission('view_payroll'))
                          _buildActionButton(
                            context,
                            'View Payroll',
                            Icons.attach_money,
                            Colors.purple,
                          ),
                        if (user.hasPermission('manage_users'))
                          _buildActionButton(
                            context,
                            'Manage Users',
                            Icons.admin_panel_settings,
                            Colors.red,
                          ),
                        if (user.hasPermission('manage_roles'))
                          _buildActionButton(
                            context,
                            'Manage Roles',
                            Icons.security,
                            Colors.indigo,
                          ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              '$label:',
              style: const TextStyle(
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: TextStyle(
                color: Colors.grey.shade700,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton(
    BuildContext context,
    String title,
    IconData icon,
    Color color,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: ElevatedButton.icon(
        onPressed: () {
          switch (title) {
            case 'View Employees':
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => const EmployeesScreen(),
                ),
              );
              break;
            case 'Create Employee':
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => const CreateEmployeeScreen(),
                ),
              );
              break;
            case 'View Payroll':
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => const SalariesScreen(),
                ),
              );
              break;
            case 'Manage Users':
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => const UsersScreen(),
                ),
              );
              break;
            case 'Manage Roles':
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => const RolesScreen(),
                ),
              );
              break;
            default:
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('$title feature coming soon!'),
                  backgroundColor: color,
                ),
              );
          }
        },
        icon: Icon(icon),
        label: Text(title),
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.white,
          minimumSize: const Size(double.infinity, 48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      ),
    );
  }

  void _handleLogout(BuildContext context) async {
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    await authProvider.logout();
    // Navigation will be handled by the router based on auth state
  }
}
