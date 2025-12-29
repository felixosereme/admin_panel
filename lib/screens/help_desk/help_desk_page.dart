import 'package:accuse_express_admin/core/constants/color_constants.dart';
import 'package:flutter/material.dart';

class HelpDeskPage extends StatefulWidget {
  const HelpDeskPage({Key? key}) : super(key: key);

  @override
  State<HelpDeskPage> createState() => _HelpDeskPageState();
}

class _HelpDeskPageState extends State<HelpDeskPage> {
  String selectedFilter = 'All';
  String searchQuery = '';

  final List<Ticket> tickets = [
    Ticket(
      id: '#TKT-1234',
      subject: 'Unable to login to account',
      message:
          'I\'ve been trying to login for the past hour but keep getting an error message.',
      userName: 'John Doe',
      userEmail: 'john.doe@email.com',
      status: TicketStatus.open,
      priority: Priority.high,
      createdAt: DateTime.now().subtract(const Duration(hours: 2)),
      category: 'Account',
    ),
    Ticket(
      id: '#TKT-1233',
      subject: 'Payment not processed',
      message:
          'My payment was deducted but the order status shows pending. Please help urgently.',
      userName: 'Sarah Smith',
      userEmail: 'sarah.smith@email.com',
      status: TicketStatus.inProgress,
      priority: Priority.urgent,
      createdAt: DateTime.now().subtract(const Duration(hours: 5)),
      category: 'Billing',
    ),
    Ticket(
      id: '#TKT-1232',
      subject: 'Feature request: Dark mode',
      message: 'Would love to see a dark mode option in the settings.',
      userName: 'Mike Johnson',
      userEmail: 'mike.j@email.com',
      status: TicketStatus.open,
      priority: Priority.low,
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
      category: 'Feature Request',
    ),
    Ticket(
      id: '#TKT-1231',
      subject: 'Bug: App crashes on startup',
      message:
          'The mobile app crashes immediately after opening. I\'ve tried reinstalling but the issue persists.',
      userName: 'Emily Brown',
      userEmail: 'emily.brown@email.com',
      status: TicketStatus.resolved,
      priority: Priority.high,
      createdAt: DateTime.now().subtract(const Duration(days: 2)),
      category: 'Technical',
    ),
    Ticket(
      id: '#TKT-1230',
      subject: 'How to export data?',
      message:
          'I need to export my data but can\'t find the option. Can you guide me?',
      userName: 'David Wilson',
      userEmail: 'david.w@email.com',
      status: TicketStatus.open,
      priority: Priority.medium,
      createdAt: DateTime.now().subtract(const Duration(hours: 8)),
      category: 'Support',
    ),
  ];

  List<Ticket> get filteredTickets {
    var filtered = tickets;

    if (selectedFilter != 'All') {
      filtered = filtered
          .where(
            (t) =>
                t.status.name ==
                selectedFilter.toLowerCase().replaceAll(' ', ''),
          )
          .toList();
    }

    if (searchQuery.isNotEmpty) {
      filtered = filtered
          .where(
            (t) =>
                t.subject.toLowerCase().contains(searchQuery.toLowerCase()) ||
                t.userName.toLowerCase().contains(searchQuery.toLowerCase()) ||
                t.id.toLowerCase().contains(searchQuery.toLowerCase()),
          )
          .toList();
    }

    return filtered;
  }

  @override
  Widget build(BuildContext context) {
    final stats = _calculateStats();

    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Help Desk", style: Theme.of(context).textTheme.titleLarge),
          SizedBox(height: 30),
          _buildStatsCards(stats),
          const SizedBox(height: 30),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Recent Tickets',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                Row(
                  children: [
                    _buildFilterChip('All'),
                    _buildFilterChip('Open'),
                    _buildFilterChip('In Progress'),
                    _buildFilterChip('Resolved'),
                  ],
                ),
              ],
            ),
          ),
          Expanded(child: SingleChildScrollView(child: _buildTicketsList())),
        ],
      ),
    );
  }

  Widget _buildTopBar() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              onChanged: (value) => setState(() => searchQuery = value),
              decoration: InputDecoration(
                hintText: 'Search tickets, customers...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.grey[300]!),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.grey[300]!),
                ),
                filled: true,
                fillColor: Colors.grey[50],
              ),
            ),
          ),
          const SizedBox(width: 16),
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {},
          ),
          const SizedBox(width: 8),
          const CircleAvatar(
            backgroundColor: Colors.blue,
            child: Text('AD', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsCards(Map<String, int> stats) {
    return Row(
      children: [
        Expanded(
          child: _buildStatCard(
            'Total Tickets',
            stats['total'].toString(),
            Icons.inbox,
            Colors.blue,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildStatCard(
            'Open',
            stats['open'].toString(),
            Icons.circle_outlined,
            Colors.orange,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildStatCard(
            'In Progress',
            stats['inProgress'].toString(),
            Icons.refresh,
            Colors.purple,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildStatCard(
            'Resolved',
            stats['resolved'].toString(),
            Icons.check_circle,
            Colors.green,
          ),
        ),
      ],
    );
  }

  Widget _buildStatCard(
    String label,
    String value,
    IconData icon,
    Color color,
  ) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: secondaryColor,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(icon, color: color, size: 24),
              Text(
                value,
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(label, style: TextStyle(color: Colors.white, fontSize: 14)),
        ],
      ),
    );
  }

  Widget _buildTicketsList() {
    return Container(
      decoration: BoxDecoration(
        color: secondaryColor,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        children: [
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: filteredTickets.length,
            separatorBuilder: (context, index) => const Divider(height: 1),
            itemBuilder: (context, index) {
              return _buildTicketItem(filteredTickets[index]);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label) {
    final isSelected = selectedFilter == label;
    return Padding(
      padding: const EdgeInsets.only(left: 8),
      child: FilterChip(
        label: Text(label),
        selected: isSelected,
        onSelected: (selected) {
          setState(() => selectedFilter = label);
        },
        backgroundColor: Colors.grey[100],
        selectedColor: Colors.blue[100],
        labelStyle: TextStyle(
          color: isSelected ? Colors.blue[700] : Colors.grey[700],
        ),
      ),
    );
  }

  Widget _buildTicketItem(Ticket ticket) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      leading: CircleAvatar(
        backgroundColor: _getPriorityColor(ticket.priority).withOpacity(0.2),
        child: Icon(Icons.person, color: _getPriorityColor(ticket.priority)),
      ),
      title: Row(
        children: [
          Expanded(
            child: Text(
              ticket.subject,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
          _buildStatusBadge(ticket.status),
          const SizedBox(width: 8),
          _buildPriorityBadge(ticket.priority),
        ],
      ),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 4),
          Text(
            ticket.message,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(color: Colors.grey[600], fontSize: 13),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Text(
                ticket.id,
                style: TextStyle(
                  color: Colors.grey[500],
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(width: 16),
              Icon(Icons.person_outline, size: 14, color: Colors.grey[500]),
              const SizedBox(width: 4),
              Text(
                ticket.userName,
                style: TextStyle(color: Colors.grey[600], fontSize: 12),
              ),
              const SizedBox(width: 16),
              Icon(Icons.access_time, size: 14, color: Colors.grey[500]),
              const SizedBox(width: 4),
              Text(
                _formatTime(ticket.createdAt),
                style: TextStyle(color: Colors.grey[600], fontSize: 12),
              ),
            ],
          ),
        ],
      ),
      trailing: PopupMenuButton(
        icon: const Icon(Icons.more_vert),
        itemBuilder: (context) => [
          const PopupMenuItem(value: 'view', child: Text('View Details')),
          const PopupMenuItem(value: 'assign', child: Text('Assign')),
          const PopupMenuItem(
            value: 'resolve',
            child: Text('Mark as Resolved'),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusBadge(TicketStatus status) {
    Color color;
    String label;

    switch (status) {
      case TicketStatus.open:
        color = Colors.orange;
        label = 'Open';
        break;
      case TicketStatus.inProgress:
        color = Colors.purple;
        label = 'In Progress';
        break;
      case TicketStatus.resolved:
        color = Colors.green;
        label = 'Resolved';
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontSize: 11,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _buildPriorityBadge(Priority priority) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: _getPriorityColor(priority).withOpacity(0.1),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        priority.name.toUpperCase(),
        style: TextStyle(
          color: _getPriorityColor(priority),
          fontSize: 10,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Color _getPriorityColor(Priority priority) {
    switch (priority) {
      case Priority.urgent:
        return Colors.red;
      case Priority.high:
        return Colors.orange;
      case Priority.medium:
        return Colors.blue;
      case Priority.low:
        return Colors.grey;
    }
  }

  String _formatTime(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inHours < 1) {
      return '${difference.inMinutes}m ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours}h ago';
    } else {
      return '${difference.inDays}d ago';
    }
  }

  Map<String, int> _calculateStats() {
    return {
      'total': tickets.length,
      'open': tickets.where((t) => t.status == TicketStatus.open).length,
      'inProgress': tickets
          .where((t) => t.status == TicketStatus.inProgress)
          .length,
      'resolved': tickets
          .where((t) => t.status == TicketStatus.resolved)
          .length,
    };
  }
}

enum TicketStatus { open, inProgress, resolved }

enum Priority { urgent, high, medium, low }

class Ticket {
  final String id;
  final String subject;
  final String message;
  final String userName;
  final String userEmail;
  final TicketStatus status;
  final Priority priority;
  final DateTime createdAt;
  final String category;

  Ticket({
    required this.id,
    required this.subject,
    required this.message,
    required this.userName,
    required this.userEmail,
    required this.status,
    required this.priority,
    required this.createdAt,
    required this.category,
  });
}
