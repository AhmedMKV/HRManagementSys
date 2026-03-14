import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/hr_provider.dart';
import '../../providers/auth_provider.dart';
import '../../../domain/entities/hr_employee.dart';
import 'create_employee_screen.dart';
import 'edit_employee_screen.dart';

class EmployeesScreen extends StatefulWidget {
  const EmployeesScreen({super.key});

  @override
  State<EmployeesScreen> createState() => _EmployeesScreenState();
}

class _EmployeesScreenState extends State<EmployeesScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<HRProvider>().getEmployees();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Employee Management'),
        backgroundColor: Colors.blue.shade700,
        foregroundColor: Colors.white,
        actions: [
          Consumer<AuthProvider>(
            builder: (context, authProvider, child) {
              if (authProvider.user?.hasPermission('create_employee') == true) {
                return IconButton(
                  icon: const Icon(Icons.add),
                  onPressed: _navigateToCreateEmployee,
                  tooltip: 'Create Employee',
                );
              }
              return const SizedBox.shrink();
            },
          ),
        ],
      ),
      body: Consumer<HRProvider>(
        builder: (context, hrProvider, child) {
          if (hrProvider.isLoadingEmployees) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (hrProvider.employeesError != null) {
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
                    'Error loading employees',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    hrProvider.employeesError!,
                    style: Theme.of(context).textTheme.bodyMedium,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: () {
                      hrProvider.getEmployees();
                    },
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          if (hrProvider.employees.isEmpty) {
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
                    'No employees found',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'No employee records are available at the moment.',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  if (context.read<AuthProvider>().user?.hasPermission('create_employee') == true)
                    Padding(
                      padding: const EdgeInsets.only(top: 24),
                      child: ElevatedButton.icon(
                        onPressed: _navigateToCreateEmployee,
                        icon: const Icon(Icons.add),
                        label: const Text('Create First Employee'),
                      ),
                    ),
                ],
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: () => hrProvider.getEmployees(),
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: hrProvider.employees.length,
              itemBuilder: (context, index) {
                final employee = hrProvider.employees[index];
                return EmployeeCard(
                  employee: employee,
                  onEdit: _navigateToEditEmployee,
                );
              },
            ),
          );
        },
      ),
    );
  }

  void _navigateToCreateEmployee() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => const CreateEmployeeScreen(),
      ),
    );
  }

  void _navigateToEditEmployee(employee) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => EditEmployeeScreen(employee: employee),
      ),
    );
  }
}

class EmployeeCard extends StatelessWidget {
  final HREmployeeEntity employee;
  final Function(HREmployeeEntity) onEdit;

  const EmployeeCard({
    super.key,
    required this.employee,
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
                  backgroundColor: Colors.blue.shade100,
                  child: Text(
                    (employee.firstName.isNotEmpty ? employee.firstName[0] : '?').toUpperCase(),
                    style: TextStyle(
                      color: Colors.blue.shade700,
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
                        employee.fullName,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      if (employee.username != null)
                        Text(
                          '@${employee.username}',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey.shade600,
                          ),
                        ),
                      Text(
                        employee.email,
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
                    if (authProvider.user?.hasPermission('edit_employee') == true) {
                      return IconButton(
                        icon: const Icon(Icons.edit),
                        onPressed: () => onEdit(employee),
                        tooltip: 'Edit Employee',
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
                color: employee.isActive ? Colors.green.shade50 : Colors.red.shade50,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: employee.isActive ? Colors.green.shade200 : Colors.red.shade200,
                ),
              ),
              child: Column(
                children: [
                  if (employee.department != null)
                    _buildInfoRow('Department', employee.department!),
                  if (employee.jobTitle != null)
                    _buildInfoRow('Job Title', employee.jobTitle!),
                  if (employee.phoneNumber != null)
                    _buildInfoRow('Phone', employee.phoneNumber!),
                  _buildInfoRow('Hire Date', _formatDate(employee.hireDate)),
                  _buildInfoRow(
                    'Status',
                    employee.isActive ? 'Active' : 'Inactive',
                    color: employee.isActive ? Colors.green.shade700 : Colors.red.shade700,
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

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
}
