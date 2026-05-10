import 'package:assignment_4/models/employee_model.dart';
import 'package:flutter/material.dart';

class EmployeeOutputScreen extends StatelessWidget {
  const EmployeeOutputScreen({
    super.key,
    required this.employees,
  });

  final List<EmployeeModel> employees;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Employee Details"),
        centerTitle: true,
      ),
      body: employees.isEmpty
          ? const Center(
        child: Text(
          "No employees added yet.",
          style: TextStyle(fontSize: 18, color: Colors.grey),
        ),
      )
          : ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: employees.length,
        separatorBuilder: (context, index) =>
        const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final employee = employees[index];

          return Card(
            elevation: 5,
            shadowColor: Colors.black45,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
            ),
            child: ListTile(
              leading: CircleAvatar(
                child: Text(
                  employee.fullName.isNotEmpty
                      ? employee.fullName[0].toUpperCase()
                      : "?",
                ),
              ),
              title: Text(
                employee.fullName,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(
                "Employee ID: ${employee.employeeId}\n"
                    "Gender: ${employee.gender}\n"
                    "Department: ${employee.department}\n"
                    "Username: ${employee.username}\n"
                    "Password: ${employee.password}",
              ),
            ),
          );
        },
      ),
    );
  }
}