import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import '../../utils/constants.dart';
import '../../widgets/event_card.dart';
import '../../widgets/sidebar.dart';
import '../../app/routes.dart';
import '../../services/auth_service.dart';
import '../../services/event_service.dart';
import '../../models/event_model.dart';
import '../../models/user_model.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  final AuthService _authService = AuthService();
  final EventService _eventService = EventService();
  User? _currentUser;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    try {
      final user = _authService.currentUser;
      setState(() {
        _currentUser = user;
      });
    } catch (e) {
      if (kDebugMode) debugPrint('Error loading user data: $e');
    }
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
      drawer: Sidebar(currentUser: _currentUser),

      body: StreamBuilder<List<Event>>(
        stream: _eventService.streamPublicEvents(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final events = snapshot.data ?? const <Event>[];

          return CustomScrollView(
            slivers: [
              _buildAppBar(),
              _buildGreeting(),
              _buildStats(),
              _buildTabs(),
              _buildSectionHeader(),
              _buildEventList(events),
              const SliverToBoxAdapter(child: SizedBox(height: 100)),
            ],
          );
        },
      ),

      floatingActionButton: _buildFAB(context),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }

  // ───────────────────────────── APP BAR ─────────────────────────────

  SliverAppBar _buildAppBar() {
    return SliverAppBar(
      expandedHeight: 200,
      pinned: true,
      backgroundColor: AppColors.primary,
      actions: [
        IconButton(
          icon: const Icon(Icons.notifications_outlined, color: Colors.black),
          onPressed: () {
            Navigator.pushNamed(context, AppRoutes.notification);
          },
        ),
        IconButton(
          icon: const Icon(Icons.search, color: Colors.black),
          onPressed: () {
            Navigator.pushNamed(context, AppRoutes.search);
          },
        ),
      ],
      flexibleSpace: FlexibleSpaceBar(
        title: const Text(
          'Weekend Plans',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
        ),
        background: Container(
          color: AppColors.primary,
          alignment: Alignment.bottomRight,
          padding: const EdgeInsets.all(16),
          child: const Icon(Icons.terrain, size: 120, color: Colors.black12),
        ),
      ),
    );
  }

  // ───────────────────────────── GREETING ─────────────────────────────

  SliverToBoxAdapter _buildGreeting() {
    String userName = 'Adventurer';
    
    if (_currentUser != null) {
      // Use displayName if available, otherwise use first part of email
      if (_currentUser!.displayName != null && _currentUser!.displayName!.isNotEmpty) {
        userName = _currentUser!.displayName!;
      } else if (_currentUser!.email != null) {
        userName = _currentUser!.email!.split('@')[0];
      }
    }

    return SliverToBoxAdapter(
      child: Container(
        margin: const EdgeInsets.all(16),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppColors.primary.withValues(alpha: 153)),
        ),
        child: Row(
          children: [
            const Icon(Icons.waving_hand, size: 28, color: Colors.black54),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Hey $userName!',
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Ready for your next meetup?',
                    style: TextStyle(fontSize: 14, color: Colors.black54),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ───────────────────────────── STATS ─────────────────────────────

  SliverToBoxAdapter _buildStats() {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          children: [
            Expanded(
              child: _statCard(
                icon: Icons.event,
                label: 'Upcoming',
                value: '3',
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _statCard(
                icon: Icons.people,
                label: 'Friends',
                value: '12',
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _statCard(
                icon: Icons.check_circle,
                label: 'Completed',
                value: '8',
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _statCard({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.primary.withValues(alpha: 153)),
      ),
      child: Column(
        children: [
          Icon(icon, color: Colors.black54, size: 26),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(fontSize: 12, color: Colors.black54),
          ),
        ],
      ),
    );
  }

  // ───────────────────────────── TABS ─────────────────────────────

  SliverToBoxAdapter _buildTabs() {
    return SliverToBoxAdapter(
      child: Container(
        margin: const EdgeInsets.all(16),
        padding: const EdgeInsets.all(6),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
        ),
        child: TabBar(
          controller: _tabController,
          isScrollable: false,
          indicatorSize: TabBarIndicatorSize.tab,
          labelColor: Colors.black,
          unselectedLabelColor: Colors.black45,
          indicator: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(12),
          ),
          tabs: const [
            Tab(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 12),
                child: Text('All Events'),
              ),
            ),
            Tab(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 12),
                child: Text('This Week'),
              ),
            ),
            Tab(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 12),
                child: Text('Upcoming'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ───────────────────────────── HEADER ─────────────────────────────

  SliverToBoxAdapter _buildSectionHeader() {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Your Events',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            TextButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.filter_list, size: 18),
              label: const Text('Filter'),
            ),
          ],
        ),
      ),
    );
  }

  // ───────────────────────────── EVENT LIST ─────────────────────────────

  Widget _buildEventList(List<Event> events) {
    if (events.isEmpty) {
      return const SliverToBoxAdapter(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Center(child: Text('No events yet. Create one!')),
        ),
      );
    }

    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      sliver: SliverList(
        delegate: SliverChildBuilderDelegate(
          (context, index) {
            final event = events[index];
            final currentUid = _currentUser?.uid;
            return Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: EventCard(
                event: event,
                onJoinPressed: currentUid == null
                    ? null
                    : () => _eventService.joinEvent(eventId: event.id, uid: currentUid),
                onDetailsPressed: () {
                  Navigator.pushNamed(
                    context,
                    AppRoutes.event,
                    arguments: event.id,
                  );
                },
              ),
            );
          },
          childCount: events.length,
        ),
      ),
    );
  }

  // ───────────────────────────── FAB ─────────────────────────────

  FloatingActionButton _buildFAB(BuildContext context) {
    return FloatingActionButton.extended(
      backgroundColor: AppColors.primary,
      foregroundColor: Colors.black,
      onPressed: () {
        Navigator.pushNamed(context, '/create-event');
      },
      icon: const Icon(Icons.add),
      label: const Text(
        'Create Event',
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
    );
  }
}
