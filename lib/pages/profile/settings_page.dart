import 'package:flutter/material.dart';
import '../../utils/constants.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool notificationsEnabled = true;
  bool emailNotifications = true;
  bool pushNotifications = true;
  bool eventReminders = true;
  bool darkMode = false;
  bool locationServices = true;

  String language = 'English';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      body: NestedScrollView(
        headerSliverBuilder: (context, _) => [
          SliverAppBar(
            expandedHeight: 140,
            pinned: true,
            backgroundColor: AppColors.primary,
            flexibleSpace: FlexibleSpaceBar(
              title: const Text(
                'Settings',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          AppColors.primary,
                          AppColors.primary.withValues(alpha: 217),
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    right: -40,
                    top: -40,
                    child: Icon(
                      Icons.settings,
                      size: 160,
                      color: Colors.white.withValues(alpha: 26),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],

        body: SafeArea(
          top: false,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _sectionHeader('Profile', Icons.person),
                _card([
                  _tile(
                    icon: Icons.edit,
                    title: 'Edit Profile',
                    subtitle: 'Update personal info',
                    onTap: () {},
                  ),
                  _divider(),
                  _tile(
                    icon: Icons.lock,
                    title: 'Change Password',
                    subtitle: 'Update your password',
                    onTap: _showChangePasswordDialog,
                  ),
                ]),

                _space(),

                _sectionHeader('Notifications', Icons.notifications),
                _card([
                  _switchTile(
                    icon: Icons.notifications_active,
                    title: 'Enable Notifications',
                    value: notificationsEnabled,
                    onChanged: (v) => setState(() => notificationsEnabled = v),
                  ),
                  _divider(),
                  _switchTile(
                    icon: Icons.email,
                    title: 'Email Notifications',
                    value: emailNotifications,
                    onChanged: (v) => setState(() => emailNotifications = v),
                  ),
                  _divider(),
                  _switchTile(
                    icon: Icons.phone_android,
                    title: 'Push Notifications',
                    value: pushNotifications,
                    onChanged: (v) => setState(() => pushNotifications = v),
                  ),
                  _divider(),
                  _switchTile(
                    icon: Icons.alarm,
                    title: 'Event Reminders',
                    value: eventReminders,
                    onChanged: (v) => setState(() => eventReminders = v),
                  ),
                ]),

                _space(),

                _sectionHeader('Privacy', Icons.security),
                _card([
                  _switchTile(
                    icon: Icons.location_on,
                    title: 'Location Services',
                    value: locationServices,
                    onChanged: (v) => setState(() => locationServices = v),
                  ),
                ]),

                _space(),

                _sectionHeader('Appearance', Icons.palette),
                _card([
                  _switchTile(
                    icon: Icons.dark_mode,
                    title: 'Dark Mode',
                    value: darkMode,
                    onChanged: (v) => setState(() => darkMode = v),
                  ),
                  _divider(),
                  _tile(
                    icon: Icons.language,
                    title: 'Language',
                    subtitle: language,
                    onTap: _showLanguageDialog,
                  ),
                ]),

                _space(),

                _sectionHeader('Account', Icons.admin_panel_settings),
                _card([
                  _tile(
                    icon: Icons.logout,
                    title: 'Logout',
                    subtitle: 'Sign out',
                    onTap: _showLogoutDialog,
                  ),
                  _divider(),
                  _tile(
                    icon: Icons.delete_forever,
                    title: 'Delete Account',
                    subtitle: 'Permanent action',
                    onTap: _showDeleteAccountDialog,
                  ),
                ]),

                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ================= UI HELPERS =================

  Widget _sectionHeader(String title, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Icon(icon, color: AppColors.accent),
          const SizedBox(width: 8),
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _card(List<Widget> children) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            blurRadius: 10,
            color: Colors.black.withValues(alpha: 13),
          ),
        ],
      ),
      child: Column(children: children),
    );
  }

  Widget _tile({
    required IconData icon,
    required String title,
    String? subtitle,
    VoidCallback? onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: AppColors.accent),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
      subtitle: subtitle != null ? Text(subtitle) : null,
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: onTap,
    );
  }

  Widget _switchTile({
    required IconData icon,
    required String title,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return SwitchListTile(
      secondary: Icon(icon, color: AppColors.accent),
      title: Text(title),
      value: value,
      onChanged: onChanged,
      activeColor: AppColors.accent,
    );
  }

  Widget _divider() {
    return const Divider(height: 1);
  }

  Widget _space() => const SizedBox(height: 24);

  // ================= DIALOGS =================

  void _showChangePasswordDialog() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Change Password'),
        content: const Text('Password change logic here'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void _showLanguageDialog() {
    final langs = ['English', 'French', 'Arabic'];

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Select Language'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: langs.map((l) {
            return RadioListTile<String>(
              title: Text(l),
              value: l,
              groupValue: language,
              onChanged: (v) {
                if (v == null) return;
                setState(() => language = v);
                Navigator.pop(context);
              },
            );
          }).toList(),
        ),
      ),
    );
  }

  void _showLogoutDialog() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pushReplacementNamed(context, '/login');
            },
            child: const Text('Logout'),
          ),
        ],
      ),
    );
  }

  void _showDeleteAccountDialog() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Delete Account'),
        content: const Text('This action is permanent.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () {
              Navigator.pop(context);
              Navigator.pushReplacementNamed(context, '/login');
            },
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }
}
