import 'package:assignment_4/models/employee_model.dart';
import 'package:assignment_4/views/list_view.dart';
import 'package:flutter/material.dart';

class EmployeeScreen extends StatefulWidget {
  const EmployeeScreen({super.key});

  @override
  State<EmployeeScreen> createState() => _EmployeeScreenState();
}

class _EmployeeScreenState extends State<EmployeeScreen> {
  final TextEditingController empIdController = TextEditingController();
  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  String gender = "Male";
  String department = "IT";

  final List<EmployeeModel> employees = [];

  void addEmployee() {
    setState(() {
      employees.add(
        EmployeeModel(
          employeeId: empIdController.text,
          fullName: fullNameController.text,
          gender: gender,
          department: department,
          username: usernameController.text,
          password: passwordController.text,
        ),
      );

      empIdController.clear();
      fullNameController.clear();
      usernameController.clear();
      passwordController.clear();

      gender = "Male";
      department = "IT";
    });
  }

  void goToOutputScreen() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => EmployeeOutputScreen(employees: employees),
      ),
    );
  }

  Widget buildTextField(
      String label,
      IconData icon,
      TextEditingController controller, {
        bool obscureText = false,
      }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextField(
        controller: controller,
        obscureText: obscureText,
        cursorColor: Colors.red,
        decoration: InputDecoration(
          prefixIcon: Icon(icon),
          labelText: label,

          // Default border (black)
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: Colors.black, width: 1.5),
          ),

          // Border when field is focused (red)
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: Colors.red, width: 2),
          ),

          // Optional error border
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: Colors.red, width: 2),
          ),

          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: Colors.red, width: 2),
          ),
        ),
      ),
    );
  }

  Widget buildRadioSection({
    required String title,
    required IconData icon,
    required List<String> options,
    required String groupValue,
    required Function(String?) onChanged,
  }) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.grey.shade400),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 22),
              const SizedBox(width: 8),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          Wrap(
            spacing: 8,
            children: options.map((option) {
              return Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Radio<String>(
                    value: option,
                    groupValue: groupValue,
                    onChanged: onChanged,
                  ),
                  Text(option),
                ],
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    empIdController.dispose();
    fullNameController.dispose();
    usernameController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(title: const Text("Employee Screen"), centerTitle: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.15),
                blurRadius: 12,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Column(
            children: [
              buildTextField("Employee ID", Icons.badge, empIdController),
              buildTextField("Full Name", Icons.person, fullNameController),

              buildRadioSection(
                title: "Gender",
                icon: Icons.wc,
                options: ["Male", "Female", "Other"],
                groupValue: gender,
                onChanged: (value) {
                  setState(() {
                    gender = value!;
                  });
                },
              ),

              buildRadioSection(
                title: "Department",
                icon: Icons.apartment,
                options: ["IT", "HR", "Finance", "Marketing"],
                groupValue: department,
                onChanged: (value) {
                  setState(() {
                    department = value!;
                  });
                },
              ),

              buildTextField(
                "Username",
                Icons.account_circle,
                usernameController,
              ),

              buildTextField(
                "Password",
                Icons.lock,
                passwordController,
                obscureText: true,
              ),

              const SizedBox(height: 10),

              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton.icon(
                  onPressed: addEmployee,
                  icon: const Icon(Icons.add),
                  label: const Text("Add Employee"),
                ),
              ),

              const SizedBox(height: 12),

              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton.icon(
                  onPressed: goToOutputScreen,
                  icon: const Icon(Icons.visibility),
                  label: const Text("View Details"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
