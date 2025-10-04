import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool isParentLogin = true;

  final TextEditingController field1Controller = TextEditingController();
  final TextEditingController field2Controller = TextEditingController();

  @override
  void dispose() {
    field1Controller.dispose();
    field2Controller.dispose();
    super.dispose();
  }

  void showInfoDialog(String title, String content) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(title),
        content: Text(content),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("OK")),
        ],
      ),
    );
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final initial = DateTime(now.year - 8); // reasonable default for a child
    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(2000),
      lastDate: now,
    );
    if (picked != null) {
      field2Controller.text = '${picked.year}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}';
    }
  }

  Widget buildInputField({
    required IconData icon,
    required String hintText,
    required TextEditingController controller,
    bool readOnly = false,
    VoidCallback? onTap,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xFFF7F7F7),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.black54),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              controller: controller,
              readOnly: readOnly,
              onTap: onTap,
              decoration: InputDecoration(
                border: InputBorder.none,
                hintText: hintText,
                isDense: true,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _login() {
    // Basic validation (you can expand with real auth)
    if (field1Controller.text.trim().isEmpty || field2Controller.text.trim().isEmpty) {
      showInfoDialog('Missing fields', 'Please fill in both fields to continue.');
      return;
    }

    // Navigate to the correct dashboard based on role
    if (isParentLogin) {
      Navigator.pushReplacementNamed(context, '/parent-dashboard');
    } else {
      Navigator.pushReplacementNamed(context, '/driver-dashboard');
    }
  }

  @override
  Widget build(BuildContext context) {
    final field1 = isParentLogin ? 'Admission Number' : 'Driver ID';
    final field2 = isParentLogin ? 'Date of Birth' : 'Password';
    final field2Icon = isParentLogin ? Icons.calendar_today : Icons.lock;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(vertical: 18),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const SizedBox(height: 8),
                Container(
                  height: 110,
                  width: 110,
                  decoration: BoxDecoration(
                    color: Colors.blue.shade50,
                    borderRadius: BorderRadius.circular(22),
                  ),
                  child: const Center(
                    child: Icon(Icons.directions_bus, size: 56, color: Color(0xFF5F94F6)),
                  ),
                ),
                const SizedBox(height: 14),
                const Text("SafeRide", style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
                const SizedBox(height: 6),
                const Text("School Bus Tracking System", style: TextStyle(color: Colors.black54)),
                const SizedBox(height: 22),

                // Toggle Buttons
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: () => setState(() => isParentLogin = true),
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            decoration: BoxDecoration(
                              color: isParentLogin ? const Color(0xFF5F94F6) : const Color(0xFFF2F2F2),
                              borderRadius: const BorderRadius.only(
                                topLeft: Radius.circular(25),
                                bottomLeft: Radius.circular(25),
                              ),
                              border: Border.all(color: Colors.grey.shade300),
                            ),
                            child: Center(
                              child: Text(
                                "Login as Parent",
                                style: TextStyle(
                                  color: isParentLogin ? Colors.white : Colors.black87,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: GestureDetector(
                          onTap: () => setState(() => isParentLogin = false),
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            decoration: BoxDecoration(
                              color: !isParentLogin ? const Color(0xFF5F94F6) : const Color(0xFFF2F2F2),
                              borderRadius: const BorderRadius.only(
                                topRight: Radius.circular(25),
                                bottomRight: Radius.circular(25),
                              ),
                              border: Border.all(color: Colors.grey.shade300),
                            ),
                            child: Center(
                              child: Text(
                                "Login as Driver",
                                style: TextStyle(
                                  color: !isParentLogin ? Colors.white : Colors.black87,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 18),

                // Fields
                buildInputField(
                  icon: Icons.badge,
                  hintText: field1,
                  controller: field1Controller,
                ),
                buildInputField(
                  icon: field2Icon,
                  hintText: field2,
                  controller: field2Controller,
                  readOnly: isParentLogin, // readOnly when parent (date picker)
                  onTap: isParentLogin ? _pickDate : null,
                ),

                const SizedBox(height: 14),

                // Login button
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: _login,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF5F94F6),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                      ),
                      child: const Text("Login →", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                    ),
                  ),
                ),

                const SizedBox(height: 8),

                GestureDetector(
                  onTap: () => showInfoDialog("Forgot Login Details", "Please contact your school admin to recover your login credentials."),
                  child: const Padding(
                    padding: EdgeInsets.only(top: 10.0),
                    child: Text("Forgot your login details?", style: TextStyle(color: Colors.deepPurple)),
                  ),
                ),

                const SizedBox(height: 26),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 30),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GestureDetector(onTap: () => showInfoDialog("Help", "For help, contact your school administration."), child: const Text("Help", style: TextStyle(fontSize: 14))),
                      GestureDetector(onTap: () => showInfoDialog("Contact School", "Email: school@example.com\nPhone: +91-9876543210"), child: const Text("Contact School", style: TextStyle(fontSize: 14))),
                      GestureDetector(onTap: () => showInfoDialog("Privacy Policy", "Your data is protected and used only for school tracking purposes."), child: const Text("Privacy Policy", style: TextStyle(fontSize: 14))),
                    ],
                  ),
                ),

                const SizedBox(height: 18),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
