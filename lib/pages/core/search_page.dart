import 'package:flutter/material.dart';
import '../../utils/constants.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> with SingleTickerProviderStateMixin {
  final _searchController = TextEditingController();
  late TabController _tabController;
  bool _isSearching = false;
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _searchController.addListener(() {
      setState(() {
        _searchQuery = _searchController.text;
        _isSearching = _searchQuery.isNotEmpty;
      });
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            // Search Header
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    AppColors.primary,
                    AppColors.accent,
                  ],
                ),
              ),
              child: Column(
                children: [
                  // Search Bar
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 26),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: TextField(
                      controller: _searchController,
                      autofocus: false,
                      decoration: InputDecoration(
                        hintText: 'Search events, friends, locations...',
                        hintStyle: TextStyle(color: AppColors.textSecondary),
                        prefixIcon: Icon(Icons.search, color: AppColors.accent, size: 28),
                        suffixIcon: _isSearching
                            ? IconButton(
                                icon: const Icon(Icons.clear),
                                onPressed: () {
                                  _searchController.clear();
                                  setState(() {
                                    _isSearching = false;
                                  });
                                },
                              )
                            : null,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide.none,
                        ),
                        filled: true,
                        fillColor: Colors.white,
                        contentPadding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Quick Filters
                  /* if (!_isSearching)
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          _buildFilterChip('🏕️ Camping', true),
                          const SizedBox(width: 8),
                          _buildFilterChip('🧺 Picnic', false),
                          const SizedBox(width: 8),
                          _buildFilterChip('🎉 Party', false),
                          const SizedBox(width: 8),
                          _buildFilterChip('🏖️ Beach', false),
                          const SizedBox(width: 8),
                          _buildFilterChip('This Week', false),
                        ],
                      ),
                    ), */
                ],
              ),
            ),

            // Tab Bar
            Container(
              margin: const EdgeInsets.fromLTRB(20, 16, 20, 0),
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
                labelColor: AppColors.primary,
                unselectedLabelColor: AppColors.textSecondary,
                indicator: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 26),
                  borderRadius: BorderRadius.circular(16),
                ),
                tabs: const [
                  Tab(child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Text('All'),
              ),),
                  Tab(child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Text('Events'),
              ),),
                  Tab(child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Text('People'),
              ),),
                ],
              ),
            ),

            // Search Results
            Expanded(
              child: _isSearching
                  ? TabBarView(
                      controller: _tabController,
                      children: [
                        _buildAllResults(),
                        _buildEventResults(),
                        _buildPeopleResults(),
                      ],
                    )
                  : _buildDiscoverSection(),
            ),
          ],
        ),
      ),
    );
  }

 /*  Widget _buildFilterChip(String label, bool isSelected) {
    return FilterChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (selected) {
        setState(() {
          
        });
      },
      backgroundColor: Colors.white.withValues(alpha: 51),
      selectedColor: Colors.white,
      checkmarkColor: AppColors.accent,
      labelStyle: TextStyle(
        color: isSelected ? AppColors.accent : Colors.white,
        fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: isSelected ? Colors.white : Colors.white.withValues(alpha: 77),
          width: 1.5,
        ),
      ),
    );
  } */

  Widget _buildDiscoverSection() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        // Trending Events
        _buildSectionHeader('Trending Events', Icons.trending_up),
        const SizedBox(height: 12),
        _buildEventCard(
          title: 'Summer Beach Party',
          location: 'Santa Monica Beach',
          date: 'Jul 15, 2024',
          participants: 24,
          image: '🏖️',
        ),
        const SizedBox(height: 12),
        _buildEventCard(
          title: 'Mountain Hiking Adventure',
          location: 'Rocky Mountains',
          date: 'Jul 20, 2024',
          participants: 15,
          image: '🏔️',
        ),

        const SizedBox(height: 24),

        // Suggested Friends
        _buildSectionHeader('Suggested Friends', Icons.people),
        const SizedBox(height: 12),
        _buildPersonCard(
          name: 'Alex Turner',
          username: '@alexturner',
          mutualFriends: 8,
        ),
        const SizedBox(height: 12),
        _buildPersonCard(
          name: 'Lisa Anderson',
          username: '@lisaa',
          mutualFriends: 12,
        ),

        const SizedBox(height: 24),

        // Popular Locations
        _buildSectionHeader('Popular Locations', Icons.location_on),
        const SizedBox(height: 12),
        _buildLocationCard('Mountain Forest', '24 events'),
        const SizedBox(height: 12),
        _buildLocationCard('City Park', '18 events'),
        const SizedBox(height: 12),
        _buildLocationCard('Beach Shore', '15 events'),
      ],
    );
  }

  Widget _buildAllResults() {
    // Mock search results combining events and people
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text(
          'Results for "$_searchQuery"',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 16),
        _buildEventCard(
          title: 'Camping Weekend',
          location: 'Mountain Forest',
          date: 'Tomorrow',
          participants: 8,
          image: '🏕️',
        ),
        const SizedBox(height: 12),
        _buildPersonCard(
          name: 'John Doe',
          username: '@johndoe',
          mutualFriends: 5,
        ),
        const SizedBox(height: 12),
        _buildEventCard(
          title: 'Picnic Day',
          location: 'Central Park',
          date: 'This Weekend',
          participants: 12,
          image: '🧺',
        ),
      ],
    );
  }

  Widget _buildEventResults() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text(
          'Events matching "$_searchQuery"',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 16),
        _buildEventCard(
          title: 'Camping Weekend',
          location: 'Mountain Forest',
          date: 'Tomorrow',
          participants: 8,
          image: '🏕️',
        ),
        const SizedBox(height: 12),
        _buildEventCard(
          title: 'Beach Camping',
          location: 'Ocean View',
          date: 'Next Week',
          participants: 15,
          image: '🏖️',
        ),
        const SizedBox(height: 12),
        _buildEventCard(
          title: 'Forest Camping Trip',
          location: 'Pine Valley',
          date: 'Jul 25',
          participants: 10,
          image: '🌲',
        ),
      ],
    );
  }

  Widget _buildPeopleResults() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text(
          'People matching "$_searchQuery"',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 16),
        _buildPersonCard(
          name: 'John Doe',
          username: '@johndoe',
          mutualFriends: 5,
        ),
        const SizedBox(height: 12),
        _buildPersonCard(
          name: 'Jane Smith',
          username: '@janesmith',
          mutualFriends: 8,
        ),
        const SizedBox(height: 12),
        _buildPersonCard(
          name: 'Mike Johnson',
          username: '@mikej',
          mutualFriends: 3,
        ),
      ],
    );
  }

  Widget _buildSectionHeader(String title, IconData icon) {
    return Row(
      children: [
        Icon(icon, color: AppColors.accent, size: 24),
        const SizedBox(width: 8),
        Text(
          title,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
        ),
      ],
    );
  }

  Widget _buildEventCard({
    required String title,
    required String location,
    required String date,
    required int participants,
    required String image,
  }) {
    return Container(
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
      child: InkWell(
        onTap: () {
          Navigator.pushNamed(context, '/event-detail');
        },
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: AppColors.accent.withValues(alpha: 26),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: Text(
                    image,
                    style: const TextStyle(fontSize: 32),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(Icons.location_on, size: 14, color: AppColors.textSecondary),
                        const SizedBox(width: 4),
                        Text(
                          location,
                          style: TextStyle(
                            fontSize: 13,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(Icons.calendar_today, size: 14, color: AppColors.textSecondary),
                        const SizedBox(width: 4),
                        Text(
                          date,
                          style: TextStyle(
                            fontSize: 13,
                            color: AppColors.textSecondary,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Icon(Icons.people, size: 14, color: AppColors.accent),
                        const SizedBox(width: 4),
                        Text(
                          '$participants',
                          style: TextStyle(
                            fontSize: 13,
                            color: AppColors.accent,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Icon(Icons.arrow_forward_ios, size: 16, color: AppColors.textSecondary),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPersonCard({
    required String name,
    required String username,
    required int mutualFriends,
  }) {
    return Container(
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
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            CircleAvatar(
              radius: 30,
              backgroundColor: AppColors.primary.withValues(alpha: 51),
              child: Text(
                name[0],
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                  color: AppColors.primary,
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    username,
                    style: TextStyle(
                      fontSize: 13,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '$mutualFriends mutual friends',
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.accent,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text('Add', style: TextStyle(fontSize: 13)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLocationCard(String location, String eventCount) {
    return Container(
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
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.green.withValues(alpha: 26),
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Icon(Icons.location_on, color: Colors.green, size: 24),
        ),
        title: Text(
          location,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
        ),
        subtitle: Text(
          eventCount,
          style: TextStyle(
            fontSize: 13,
            color: AppColors.textSecondary,
          ),
        ),
        trailing: Icon(Icons.arrow_forward_ios, size: 16, color: AppColors.textSecondary),
        onTap: () {},
      ),
    );
  }
}
