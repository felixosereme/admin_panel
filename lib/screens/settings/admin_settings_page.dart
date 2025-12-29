import 'package:flutter/material.dart';

class AdminSettingsPage extends StatefulWidget {
  const AdminSettingsPage({Key? key}) : super(key: key);

  @override
  State<AdminSettingsPage> createState() => _AdminSettingsPageState();
}

class _AdminSettingsPageState extends State<AdminSettingsPage> {
  // General settings
  String siteName = 'HelpDesk Pro';
  String supportEmail = 'support@helpdesk.com';
  bool maintenanceMode = false;
  
  // User management settings
  bool allowRegistration = true;
  bool emailVerification = true;
  int maxLoginAttempts = 5;
  
  // Notification settings
  bool emailNotifications = true;
  bool slackIntegration = false;
  bool webhookAlerts = true;
  
  // Security settings
  bool twoFactorRequired = false;
  int sessionTimeout = 30;
  bool ipWhitelist = false;
  
  // Ticket settings
  String autoAssignment = 'Round Robin';
  int autoCloseAfterDays = 7;
  bool allowGuestTickets = true;

  @override
  Widget build(BuildContext context) {
    return Column(
        children: [
          _buildTopBar(),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildGeneralSettings(),
                  const SizedBox(height: 24),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: _buildUserManagement()),
                      const SizedBox(width: 24),
                      Expanded(child: _buildSecuritySettings()),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: _buildNotificationSettings()),
                      const SizedBox(width: 24),
                      Expanded(child: _buildTicketSettings()),
                    ],
                  ),
                  const SizedBox(height: 24),
                  _buildEmailConfiguration(),
                  const SizedBox(height: 24),
                  _buildIntegrations(),
                  const SizedBox(height: 24),
                  _buildSystemInfo(),
                ],
              ),
            ),
          ),
        ],
    );
  }

  Widget _buildTopBar() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
          ),
        ],
      ),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Admin Settings',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey[800],
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Configure system settings and preferences',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[600],
                ),
              ),
            ],
          ),
          const Spacer(),
          OutlinedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.restore),
            label: const Text('Reset to Defaults'),
          ),
          const SizedBox(width: 12),
          ElevatedButton.icon(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            ),
            icon: const Icon(Icons.save),
            label: const Text('Save All Changes'),
          ),
        ],
      ),
    );
  }

  Widget _buildGeneralSettings() {
    return _buildSettingsCard(
      title: 'General Settings',
      icon: Icons.settings_outlined,
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: _buildTextField(
                  'Site Name',
                  siteName,
                  (value) => setState(() => siteName = value),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildTextField(
                  'Support Email',
                  supportEmail,
                  (value) => setState(() => supportEmail = value),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          _buildSwitchTile(
            'Maintenance Mode',
            'Put the system in maintenance mode to prevent user access',
            maintenanceMode,
            (value) => setState(() => maintenanceMode = value),
            maintenanceMode ? Colors.orange : null,
          ),
        ],
      ),
    );
  }

  Widget _buildUserManagement() {
    return _buildSettingsCard(
      title: 'User Management',
      icon: Icons.people_outline,
      child: Column(
        children: [
          _buildSwitchTile(
            'Allow Registration',
            'Allow new users to register',
            allowRegistration,
            (value) => setState(() => allowRegistration = value),
          ),
          const Divider(height: 24),
          _buildSwitchTile(
            'Email Verification',
            'Require email verification for new accounts',
            emailVerification,
            (value) => setState(() => emailVerification = value),
          ),
          const Divider(height: 24),
          _buildNumberField(
            'Max Login Attempts',
            maxLoginAttempts,
            (value) => setState(() => maxLoginAttempts = value),
          ),
        ],
      ),
    );
  }

  Widget _buildSecuritySettings() {
    return _buildSettingsCard(
      title: 'Security',
      icon: Icons.security_outlined,
      child: Column(
        children: [
          _buildSwitchTile(
            '2FA Required',
            'Force all users to enable two-factor authentication',
            twoFactorRequired,
            (value) => setState(() => twoFactorRequired = value),
          ),
          const Divider(height: 24),
          _buildNumberField(
            'Session Timeout (minutes)',
            sessionTimeout,
            (value) => setState(() => sessionTimeout = value),
          ),
          const Divider(height: 24),
          _buildSwitchTile(
            'IP Whitelist',
            'Only allow access from whitelisted IPs',
            ipWhitelist,
            (value) => setState(() => ipWhitelist = value),
          ),
        ],
      ),
    );
  }

  Widget _buildNotificationSettings() {
    return _buildSettingsCard(
      title: 'Notifications',
      icon: Icons.notifications_outlined,
      child: Column(
        children: [
          _buildSwitchTile(
            'Email Notifications',
            'Send notifications via email',
            emailNotifications,
            (value) => setState(() => emailNotifications = value),
          ),
          const Divider(height: 24),
          _buildSwitchTile(
            'Slack Integration',
            'Send alerts to Slack channels',
            slackIntegration,
            (value) => setState(() => slackIntegration = value),
          ),
          const Divider(height: 24),
          _buildSwitchTile(
            'Webhook Alerts',
            'Trigger webhooks on important events',
            webhookAlerts,
            (value) => setState(() => webhookAlerts = value),
          ),
        ],
      ),
    );
  }

  Widget _buildTicketSettings() {
    return _buildSettingsCard(
      title: 'Ticket Settings',
      icon: Icons.confirmation_number_outlined,
      child: Column(
        children: [
          _buildDropdown(
            'Auto Assignment',
            autoAssignment,
            ['Round Robin', 'Load Balanced', 'Manual', 'Skills Based'],
            (value) => setState(() => autoAssignment = value!),
          ),
          const Divider(height: 24),
          _buildNumberField(
            'Auto Close After (days)',
            autoCloseAfterDays,
            (value) => setState(() => autoCloseAfterDays = value),
          ),
          const Divider(height: 24),
          _buildSwitchTile(
            'Allow Guest Tickets',
            'Allow guests to submit tickets without login',
            allowGuestTickets,
            (value) => setState(() => allowGuestTickets = value),
          ),
        ],
      ),
    );
  }

  Widget _buildEmailConfiguration() {
    return _buildSettingsCard(
      title: 'Email Configuration',
      icon: Icons.email_outlined,
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: _buildTextField(
                  'SMTP Host',
                  'smtp.gmail.com',
                  (value) {},
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildTextField(
                  'SMTP Port',
                  '587',
                  (value) {},
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _buildTextField(
                  'SMTP Username',
                  'admin@helpdesk.com',
                  (value) {},
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildTextField(
                  'SMTP Password',
                  '••••••••',
                  (value) {},
                  obscureText: true,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Align(
            alignment: Alignment.centerLeft,
            child: OutlinedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.send),
              label: const Text('Send Test Email'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIntegrations() {
    return _buildSettingsCard(
      title: 'Integrations',
      icon: Icons.extension_outlined,
      child: Column(
        children: [
          _buildIntegrationItem(
            'Slack',
            'Connect your Slack workspace',
            Icons.chat_bubble_outline,
            true,
            Colors.purple,
          ),
          const Divider(height: 24),
          _buildIntegrationItem(
            'Google Drive',
            'Sync files with Google Drive',
            Icons.cloud_outlined,
            false,
            Colors.blue,
          ),
          const Divider(height: 24),
          _buildIntegrationItem(
            'Zapier',
            'Automate workflows with Zapier',
            Icons.bolt_outlined,
            false,
            Colors.orange,
          ),
          const Divider(height: 24),
          _buildIntegrationItem(
            'Stripe',
            'Accept payments with Stripe',
            Icons.payment_outlined,
            true,
            Colors.indigo,
          ),
        ],
      ),
    );
  }

  Widget _buildSystemInfo() {
    return _buildSettingsCard(
      title: 'System Information',
      icon: Icons.info_outline,
      child: Column(
        children: [
          _buildInfoRow('Version', '2.5.1'),
          const Divider(height: 24),
          _buildInfoRow('Database', 'PostgreSQL 14.2'),
          const Divider(height: 24),
          _buildInfoRow('Storage Used', '45.2 GB / 100 GB'),
          const Divider(height: 24),
          _buildInfoRow('Active Users', '1,247'),
          const Divider(height: 24),
          _buildInfoRow('Total Tickets', '8,439'),
          const Divider(height: 24),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.backup_outlined),
                  label: const Text('Backup Now'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.download_outlined),
                  label: const Text('Export Logs'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.red,
                    side: const BorderSide(color: Colors.red),
                  ),
                  icon: const Icon(Icons.refresh),
                  label: const Text('Clear Cache'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsCard({
    required String title,
    required IconData icon,
    required Widget child,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Icon(icon, color: Colors.blue),
                const SizedBox(width: 12),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey[800],
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          Padding(
            padding: const EdgeInsets.all(20),
            child: child,
          ),
        ],
      ),
    );
  }

  Widget _buildTextField(
    String label,
    String value,
    Function(String) onChanged, {
    bool obscureText = false,
  }) {
    return TextField(
      controller: TextEditingController(text: value),
      obscureText: obscureText,
      onChanged: onChanged,
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
        isDense: true,
      ),
    );
  }

  Widget _buildSwitchTile(
    String title,
    String subtitle,
    bool value,
    Function(bool) onChanged, [
    Color? activeColor,
  ]) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 15,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.grey[600],
                ),
              ),
            ],
          ),
        ),
        Switch(
          value: value,
          onChanged: onChanged,
          activeColor: activeColor,
        ),
      ],
    );
  }

  Widget _buildNumberField(
    String label,
    int value,
    Function(int) onChanged,
  ) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 15,
                ),
              ),
            ],
          ),
        ),
        Container(
          width: 120,
          child: TextField(
            controller: TextEditingController(text: value.toString()),
            keyboardType: TextInputType.number,
            textAlign: TextAlign.center,
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
              isDense: true,
            ),
            onChanged: (val) => onChanged(int.tryParse(val) ?? value),
          ),
        ),
      ],
    );
  }

  Widget _buildDropdown(
    String label,
    String value,
    List<String> items,
    Function(String?) onChanged,
  ) {
    return Row(
      children: [
        Expanded(
          child: Text(
            label,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 15,
            ),
          ),
        ),
        Container(
          width: 200,
          child: DropdownButtonFormField<String>(
            value: value,
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
              isDense: true,
              contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            ),
            items: items.map((item) {
              return DropdownMenuItem(value: item, child: Text(item));
            }).toList(),
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }

  Widget _buildIntegrationItem(
    String name,
    String description,
    IconData icon,
    bool isConnected,
    Color color,
  ) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: color),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 15,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                description,
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.grey[600],
                ),
              ),
            ],
          ),
        ),
        if (isConnected)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.green[50],
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.check_circle, size: 14, color: Colors.green[700]),
                const SizedBox(width: 4),
                Text(
                  'Connected',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.green[700],
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          )
        else
          OutlinedButton(
            onPressed: () {},
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            ),
            child: const Text('Connect'),
          ),
      ],
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 15,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 15,
            color: Colors.grey[700],
          ),
        ),
      ],
    );
  }
}