import 'package:flutter/material.dart';

class TaskProfilePage extends StatefulWidget {
  const TaskProfilePage({super.key});

  @override
  State<TaskProfilePage> createState() => _TaskProfilePageState();
}

class _TaskProfilePageState extends State<TaskProfilePage> {
  bool _darkMode = false;
  bool _notifications = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        title: const Text(
          "Profile",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // 👤 Profile Header
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 6,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Row(
                children: [
                  const CircleAvatar(
                    radius: 35,
                    backgroundImage: AssetImage('assets/images/avatar.png'),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          "Moses Omwa",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          "moses.omwa@email.com",
                          style: TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // ⚙️ Account Settings
            _buildSectionTitle("Account Settings"),
            _buildSettingsTile(
              icon: Icons.person_outline,
              title: "Edit Profile",
              subtitle: "Change name, email, and photo",
              onTap: () {},
            ),
            _buildSettingsTile(
              icon: Icons.lock_outline,
              title: "Change Password",
              subtitle: "Update your login credentials",
              onTap: () {},
            ),

            const SizedBox(height: 16),

            // 🌙 Preferences
            _buildSectionTitle("App Preferences"),
            SwitchListTile(
              value: _darkMode,
              onChanged: (value) => setState(() => _darkMode = value),
              secondary: const Icon(Icons.dark_mode_outlined, color: Colors.indigo),
              title: const Text("Dark Mode"),
              subtitle: const Text("Switch between light and dark theme"),
            ),
            SwitchListTile(
              value: _notifications,
              onChanged: (value) => setState(() => _notifications = value),
              secondary: const Icon(Icons.notifications_outlined, color: Colors.orange),
              title: const Text("Notifications"),
              subtitle: const Text("Enable or disable task reminders"),
            ),

            const SizedBox(height: 16),

            // 🚪 Logout
            _buildSectionTitle("Others"),
            ListTile(
              leading: const Icon(Icons.logout, color: Colors.red),
              title: const Text(
                "Logout",
                style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
              ),
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Logged out successfully")),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8, top: 4),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
      ),
    );
  }

  Widget _buildSettingsTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: Colors.blueAccent),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
      subtitle: Text(subtitle),
      trailing: const Icon(Icons.chevron_right, color: Colors.grey),
      onTap: onTap,
    );
  }
}
