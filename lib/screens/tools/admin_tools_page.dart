import 'package:accuse_express_admin/core/constants/color_constants.dart';
import 'package:flutter/material.dart';

class AdminToolsPage extends StatefulWidget {
  const AdminToolsPage({Key? key}) : super(key: key);

  @override
  State<AdminToolsPage> createState() => _AdminToolsPageState();
}

class _AdminToolsPageState extends State<AdminToolsPage> {
  String selectedUserId = '';
  String bulkActionType = 'Send Email';
  bool isProcessing = false;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
          children: [
            _buildTopBar(),
           _buildQuickActions(),
           const SizedBox(height: 24),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            children: [
                              _buildDatabaseTools(),
                              const SizedBox(height: 12),
                              _buildSystemMaintenance(),
                              const SizedBox(height: 12),
                              _buildScheduledTasks()
                        ],)),
                        const SizedBox(width: 12),
                         Expanded(
                          child: Column(
                            children: [
                              _buildBulkOperations(),
                              const SizedBox(height: 12),
                              _buildLogViewer(),
                        ],)),
                      ],
                    ),
                      const SizedBox(height: 12),
                    _buildDataExportImport(),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
          ],
      ),
    );
  }

  Widget _buildTopBar() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: secondaryColor,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Admin Tools',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'System utilities and administrative tools',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.white,
                ),
              ),
            ],
          ),
          const Spacer(),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.green[50],
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                Icon(Icons.circle, size: 8, color: Colors.green[700]),
                const SizedBox(width: 8),
                Text(
                  'All Systems Operational',
                  style: TextStyle(
                    color: Colors.green[700],
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActions() {

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 12),
        Text(
          'Quick Actions',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: _buildQuickActionCard(
                'Generate report',
                'Create a system report',
                Icons.report,
                Colors.green,
                () {},
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: _buildQuickActionCard(
                'View Logs',
                'Check system logs',
                Icons.article,
                Colors.purple,
                () {},
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildQuickActionCard(
    String title,
    String subtitle,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: secondaryColor,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, color: color, size: 24),
            ),
            const SizedBox(height: 12),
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
                fontSize: 12,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDatabaseTools() {
    return _buildToolCard(
      title: 'Database Tools',
      icon: Icons.storage_outlined,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Provider: Supabase'),
          const SizedBox(height: 5),
          Text('Language: SQL'),
          const SizedBox(height: 20),
          Text('Version: 1.01.021'),
          const SizedBox(height: 20),
          Text('Number of Table: ***'),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              child: const Text('View Database'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBulkOperations() {
    return _buildToolCard(
      title: 'Bulk Operations',
      icon: Icons.layers_outlined,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DropdownButtonFormField<String>(
            value: bulkActionType,
            decoration: const InputDecoration(
              labelText: 'Select Action Type',
              border: OutlineInputBorder(),
              isDense: true,
            ),
            items: const [
              DropdownMenuItem(value: 'Send Email', child: Text('Send Email')),
              DropdownMenuItem(value: 'Assign Tags', child: Text('Assign Tags')),
              DropdownMenuItem(value: 'Export Data', child: Text('Export Data')),
              DropdownMenuItem(value: 'Delete Users', child: Text('Delete Users')),
            ],
            onChanged: (value) => setState(() => bulkActionType = value!),
          ),
          const SizedBox(height: 16),
          TextField(
            decoration: const InputDecoration(
              labelText: 'Upload CSV File',
              border: OutlineInputBorder(),
              isDense: true,
              suffixIcon: Icon(Icons.upload_file),
            ),
            readOnly: true,
            onTap: () {},
          ),
          const SizedBox(height: 16),
          const Text(
            'Or paste user IDs (one per line)',
            style: TextStyle(fontSize: 12),
          ),
          const SizedBox(height: 8),
          TextField(
            maxLines: 4,
            decoration: const InputDecoration(
              hintText: 'user_123\nuser_456\nuser_789',
              border: OutlineInputBorder(),
              isDense: true,
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              child: const Text('Execute Bulk Action'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSystemMaintenance() {
    return _buildToolCard(
      title: 'System Maintenance',
      icon: Icons.construction_outlined,
      child: Column(
        children: [
          _buildToolButton(
            'Clear Temp Files',
            'Remove temporary files and logs',
            Icons.folder_delete,
            Colors.blue,
            () {},
          ),
          const SizedBox(height: 12),
          _buildToolButton(
            'Rebuild Search Index',
            'Rebuild full-text search index',
            Icons.manage_search,
            Colors.green,
            () {},
          ),
          const SizedBox(height: 12),
          _buildToolButton(
            'Regenerate Thumbnails',
            'Regenerate image thumbnails',
            Icons.image,
            Colors.orange,
            () {},
          ),
          const SizedBox(height: 12),
          _buildToolButton(
            'Check Updates',
            'Check for system updates',
            Icons.system_update,
            Colors.purple,
            () {},
          ),
          const Divider(height: 32),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Last Maintenance',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[600],
                ),
              ),
              const Text(
                '2 days ago',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDataExportImport() {
    return _buildToolCard(
      title: 'Data Export & Import',
      icon: Icons.import_export,
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Export Data',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 16),
                _buildExportButton('Users', Icons.people, () {}),
                const SizedBox(height: 8),
                _buildExportButton('Tickets', Icons.confirmation_number, () {}),
                const SizedBox(height: 8),
                _buildExportButton('Analytics', Icons.analytics, () {}),
                const SizedBox(height: 8),
                _buildExportButton('Full Backup', Icons.backup, () {}),
              ],
            ),
          ),
          const SizedBox(width: 24),
          Container(
            width: 1,
            height: 200,
            color: Colors.grey[300],
          ),
          const SizedBox(width: 24),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Import Data',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(32),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey[300]!, width: 2),
                    borderRadius: BorderRadius.circular(8),
                    color: Colors.grey[50],
                  ),
                  child: Column(
                    children: [
                      Icon(Icons.cloud_upload, size: 48, color: Colors.grey[400]),
                      const SizedBox(height: 12),
                      Text(
                        'Drop files here or click to upload',
                        style: TextStyle(color: Colors.grey[600]),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Supported formats: CSV, JSON, XML',
                        style: TextStyle(fontSize: 11, color: Colors.grey[500]),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                    ),
                    icon: const Icon(Icons.upload),
                    label: const Text('Upload File'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLogViewer() {
    return _buildToolCard(
      title: 'System Logs',
      icon: Icons.description_outlined,
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: DropdownButtonFormField<String>(
                  value: 'All Logs',
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    isDense: true,
                  ),
                  items: const [
                    DropdownMenuItem(value: 'All Logs', child: Text('All Logs')),
                    DropdownMenuItem(value: 'Error Logs', child: Text('Error Logs')),
                    DropdownMenuItem(value: 'Access Logs', child: Text('Access Logs')),
                    DropdownMenuItem(value: 'Debug Logs', child: Text('Debug Logs')),
                  ],
                  onChanged: (value) {},
                ),
              ),
              const SizedBox(width: 12),
              OutlinedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.refresh, size: 18),
                label: const Text('Refresh'),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            height: 200,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.grey[900],
              borderRadius: BorderRadius.circular(8),
            ),
            child: ListView(
              children: [
                _buildLogEntry('INFO', '2024-01-15 10:23:45', 'User login successful', Colors.blue),
                _buildLogEntry('ERROR', '2024-01-15 10:22:30', 'Database connection timeout', Colors.red),
                _buildLogEntry('WARNING', '2024-01-15 10:20:15', 'High memory usage detected', Colors.orange),
                _buildLogEntry('INFO', '2024-01-15 10:18:00', 'Backup completed successfully', Colors.green),
              ],
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.download),
              label: const Text('Download Full Logs'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildScheduledTasks() {
    return _buildToolCard(
      title: 'Scheduled Tasks',
      icon: Icons.schedule,
      child: Column(
        children: [
          _buildScheduledTask(
            'Database Backup',
            'Daily at 2:00 AM',
            true,
            'Last run: 8 hours ago',
          ),
          const Divider(height: 24),
          _buildScheduledTask(
            'Email Digest',
            'Daily at 8:00 AM',
            true,
            'Last run: 2 hours ago',
          ),
          const Divider(height: 24),
          _buildScheduledTask(
            'Clear Temp Files',
            'Weekly on Sunday',
            false,
            'Last run: 5 days ago',
          ),
          const Divider(height: 24),
          _buildScheduledTask(
            'Generate Reports',
            'Monthly on 1st',
            true,
            'Last run: 15 days ago',
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.add),
              label: const Text('Add New Task'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildToolCard({
    required String title,
    required IconData icon,
    required Widget child,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: secondaryColor,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Icon(icon, color: Colors.blue, size: 22),
                const SizedBox(width: 12),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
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

  Widget _buildToolButton(
    String title,
    String subtitle,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey[300]!),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Icon(icon, color: color, size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 11,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ),
            Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey[400]),
          ],
        ),
      ),
    );
  }

  Widget _buildExportButton(String label, IconData icon, VoidCallback onTap) {
    return OutlinedButton.icon(
      onPressed: onTap,
      style: OutlinedButton.styleFrom(
        minimumSize: const Size(double.infinity, 44),
      ),
      icon: Icon(icon, size: 18),
      label: Text(label),
    );
  }

  Widget _buildLogEntry(String level, String time, String message, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            decoration: BoxDecoration(
              color: color.withOpacity(0.2),
              borderRadius: BorderRadius.circular(4),
            ),
            child: Text(
              level,
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Text(
            time,
            style: const TextStyle(
              fontSize: 11,
              color: Colors.grey,
              fontFamily: 'monospace',
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              message,
              style: const TextStyle(
                fontSize: 11,
                color: Colors.white,
                fontFamily: 'monospace',
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildScheduledTask(String name, String schedule, bool isActive, String lastRun) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                schedule,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[600],
                ),
              ),
              Text(
                lastRun,
                style: TextStyle(
                  fontSize: 11,
                  color: Colors.grey[500],
                ),
              ),
            ],
          ),
        ),
        Switch(
          value: isActive,
          onChanged: (value) {},
        ),
      ],
    );
  }
}