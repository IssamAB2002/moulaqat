import 'package:flutter/material.dart';
import '../../utils/constants.dart';

class NotificationsPage extends StatefulWidget {
  const NotificationsPage({super.key});

  @override
  State<NotificationsPage> createState() => _NotificationsPageState();
}

class _NotificationsPageState extends State<NotificationsPage> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          // App Bar
          SliverAppBar(
            expandedHeight: 140,
            pinned: true,
            backgroundColor: AppColors.primary,
            flexibleSpace: FlexibleSpaceBar(
              title: const Text(
                'Notifications',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  shadows: [
                    Shadow(
                      offset: Offset(0, 1),
                      blurRadius: 3.0,
                      color: Color.fromARGB(150, 0, 0, 0),
                    ),
                  ],
                ),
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
                          AppColors.primary.withValues(alpha: 204),
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    right: -50,
                    top: -50,
                    child: Icon(
                      Icons.notifications,
                      size: 180,
                      color: Colors.white.withValues(alpha: 26),
                    ),
                  ),
                ],
              ),
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.done_all),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('All notifications marked as read'),
                      backgroundColor: Colors.green,
                    ),
                  );
                },
                tooltip: 'Mark all as read',
              ),
              IconButton(
                icon: const Icon(Icons.settings),
                onPressed: () {
                  Navigator.pushNamed(context, '/settings');
                },
              ),
            ],
          ),

          // Tab Bar
          SliverToBoxAdapter(
            child: Container(
              margin: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 13),
                    blurRadius: 10,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: TabBar(
                controller: _tabController,
                isScrollable: false,
                labelColor: AppColors.primary,
                unselectedLabelColor: AppColors.textSecondary,
                indicator: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 26),
                  borderRadius: BorderRadius.circular(10),
                ),
                tabs: const [
                  Tab(child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Text('All '),
              ),),
                  Tab(child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Text('Events'),
              ),),
                  Tab(child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Text('Social'),
              ),),
                ],
              ),
            ),
          ),

          // Tab Content
          SliverFillRemaining(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildAllNotifications(),
                _buildEventNotifications(),
                _buildSocialNotifications(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAllNotifications() {
    final notifications = [
      {
        'type': 'event',
        'icon': Icons.event,
        'color': Colors.blue,
        'title': 'Event Reminder',
        'message': 'Camping Weekend starts tomorrow at 9:00 AM',
        'time': '2 hours ago',
        'isRead': false,
      },
      {
        'type': 'social',
        'icon': Icons.person_add,
        'color': Colors.green,
        'title': 'New Friend Request',
        'message': 'Alex Turner sent you a friend request',
        'time': '5 hours ago',
        'isRead': false,
      },
      {
        'type': 'event',
        'icon': Icons.group,
        'color': Colors.orange,
        'title': 'New Participant',
        'message': 'Sarah joined your Beach Party event',
        'time': '1 day ago',
        'isRead': true,
      },
      {
        'type': 'social',
        'icon': Icons.comment,
        'color': Colors.purple,
        'title': 'Event Comment',
        'message': 'Mike commented on Mountain Hiking event',
        'time': '1 day ago',
        'isRead': true,
      },
      {
        'type': 'event',
        'icon': Icons.check_circle,
        'color': Colors.green,
        'title': 'Supply Claimed',
        'message': 'John claimed "Tent" for Camping Weekend',
        'time': '2 days ago',
        'isRead': true,
      },
      {
        'type': 'social',
        'icon': Icons.favorite,
        'color': Colors.red,
        'title': 'Event Liked',
        'message': 'Emma liked your Picnic Day event',
        'time': '3 days ago',
        'isRead': true,
      },
    ];

    return _buildNotificationList(notifications);
  }

  Widget _buildEventNotifications() {
    final notifications = [
      {
        'type': 'event',
        'icon': Icons.event,
        'color': Colors.blue,
        'title': 'Event Reminder',
        'message': 'Camping Weekend starts tomorrow at 9:00 AM',
        'time': '2 hours ago',
        'isRead': false,
      },
      {
        'type': 'event',
        'icon': Icons.group,
        'color': Colors.orange,
        'title': 'New Participant',
        'message': 'Sarah joined your Beach Party event',
        'time': '1 day ago',
        'isRead': true,
      },
      {
        'type': 'event',
        'icon': Icons.check_circle,
        'color': Colors.green,
        'title': 'Supply Claimed',
        'message': 'John claimed "Tent" for Camping Weekend',
        'time': '2 days ago',
        'isRead': true,
      },
      {
        'type': 'event',
        'icon': Icons.cancel,
        'color': Colors.red,
        'title': 'Event Cancelled',
        'message': 'Weekend Picnic has been cancelled',
        'time': '4 days ago',
        'isRead': true,
      },
    ];

    return _buildNotificationList(notifications);
  }

  Widget _buildSocialNotifications() {
    final notifications = [
      {
        'type': 'social',
        'icon': Icons.person_add,
        'color': Colors.green,
        'title': 'New Friend Request',
        'message': 'Alex Turner sent you a friend request',
        'time': '5 hours ago',
        'isRead': false,
      },
      {
        'type': 'social',
        'icon': Icons.comment,
        'color': Colors.purple,
        'title': 'Event Comment',
        'message': 'Mike commented on Mountain Hiking event',
        'time': '1 day ago',
        'isRead': true,
      },
      {
        'type': 'social',
        'icon': Icons.favorite,
        'color': Colors.red,
        'title': 'Event Liked',
        'message': 'Emma liked your Picnic Day event',
        'time': '3 days ago',
        'isRead': true,
      },
      {
        'type': 'social',
        'icon': Icons.chat,
        'color': Colors.blue,
        'title': 'New Message',
        'message': 'You have a new message from Jane',
        'time': '5 days ago',
        'isRead': true,
      },
    ];

    return _buildNotificationList(notifications);
  }

  Widget _buildNotificationList(List<Map<String, dynamic>> notifications) {
    if (notifications.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.notifications_off,
              size: 80,
              color: AppColors.textSecondary.withValues(alpha: 77),
            ),
            const SizedBox(height: 16),
            Text(
              'No Notifications',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'You\'re all caught up!',
              style: TextStyle(
                color: AppColors.textSecondary.withValues(alpha: 179),
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      itemCount: notifications.length,
      itemBuilder: (context, index) {
        final notification = notifications[index];
        return _buildNotificationCard(
          icon: notification['icon'] as IconData,
          iconColor: notification['color'] as Color,
          title: notification['title'] as String,
          message: notification['message'] as String,
          time: notification['time'] as String,
          isRead: notification['isRead'] as bool,
          onTap: () {
            // Navigate to related content
          },
          onDismiss: () {
            setState(() {
              notifications.removeAt(index);
            });
          },
        );
      },
    );
  }

  Widget _buildNotificationCard({
    required IconData icon,
    required Color iconColor,
    required String title,
    required String message,
    required String time,
    required bool isRead,
    required VoidCallback onTap,
    required VoidCallback onDismiss,
  }) {
    return Dismissible(
      key: UniqueKey(),
      direction: DismissDirection.endToStart,
      onDismissed: (direction) {
        onDismiss();
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Notification dismissed'),
            duration: Duration(seconds: 2),
          ),
        );
      },
      background: Container(
        margin: const EdgeInsets.only(bottom: 12),
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        decoration: BoxDecoration(
          color: Colors.red,
          borderRadius: BorderRadius.circular(16),
        ),
        child: const Icon(Icons.delete, color: Colors.white),
      ),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: isRead ? Colors.white : AppColors.accent.withValues(alpha: 13),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isRead ? Colors.transparent : AppColors.accent.withValues(alpha: 51),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 13),
              blurRadius: 10,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: iconColor.withValues(alpha: 26),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(icon, color: iconColor, size: 24),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              title,
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                                color: AppColors.textPrimary,
                              ),
                            ),
                          ),
                          if (!isRead)
                            Container(
                              width: 8,
                              height: 8,
                              decoration: BoxDecoration(
                                color: AppColors.accent,
                                shape: BoxShape.circle,
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        message,
                        style: TextStyle(
                          fontSize: 14,
                          color: AppColors.textSecondary,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        time,
                        style: TextStyle(
                          fontSize: 12,
                          color: AppColors.textSecondary.withValues(alpha: 179),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
