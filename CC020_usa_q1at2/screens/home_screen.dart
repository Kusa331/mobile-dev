import 'package:flutter/material.dart';
import 'search_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  
  static final List<Widget> _widgetOptions = <Widget>[
    const DiscoverPage(),
    
    const Center(child: Text('Search Page Placeholder', style: TextStyle(color: Colors.white))),
    const Center(child: Text('Albums Page Placeholder', style: TextStyle(color: Colors.white))),
    const Center(child: Text('Profile Page Placeholder', style: TextStyle(color: Colors.white))),
  ];

  void _onItemTapped(int index) {
    
    if (index == 1) {
      Navigator.push(
        context,
       
        MaterialPageRoute(builder: (context) => const SearchScreen()),
      );
    } else {
      
      setState(() {
        _selectedIndex = index;
      });
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
     
      body: IndexedStack(
        index: _selectedIndex,
        children: _widgetOptions,
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.explore_outlined),
            activeIcon: Icon(Icons.explore),
            label: 'Discover',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: 'Search',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.album_outlined),
            activeIcon: Icon(Icons.album),
            label: 'Albums',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.cyanAccent,
        unselectedItemColor: Colors.white54,
        backgroundColor: const Color(0xFF1C1832),
        type: BottomNavigationBarType.fixed, // This ensures all labels are visible
        onTap: _onItemTapped,
      ),
    );
  }
}

// The main content for the "Discover" tab
class DiscoverPage extends StatelessWidget {
  const DiscoverPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.symmetric(vertical: 20.0),
        children: [
          // Header with search bar and profile icon
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                       Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const SearchScreen()),
                        );
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      decoration: BoxDecoration(
                        color: const Color(0xFF1C1832),
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: const Row(
                        children: [
                          Icon(Icons.search, color: Colors.white54),
                          SizedBox(width: 8),
                          Text('Search album, song...', style: TextStyle(color: Colors.white54)),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                const CircleAvatar(
                  radius: 24,
                  backgroundImage: NetworkImage('https://placehold.co/100x100/FFC107/FFFFFF?text=U'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 30),
          // "Hot Recommended" section
          _buildSectionHeader(context, 'Hot Recommended', () {}),
          const SizedBox(height: 16),
          SizedBox(
            height: 220,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.only(left: 20),
              children: const [
                MusicCard(
                  imageUrl: 'https://placehold.co/300x300/E91E63/FFFFFF?text=Pop',
                  title: 'Sound Of Water',
                  artist: 'Cyber Melodies',
                ),
                MusicCard(
                  imageUrl: 'https://placehold.co/300x300/2196F3/FFFFFF?text=Rock',
                  title: 'The For Carnation',
                  artist: 'Cyber Melodies',
                ),
                 MusicCard(
                  imageUrl: 'https://placehold.co/300x300/7B61FF/FFFFFF?text=Ambient',
                  title: 'Night Drive',
                  artist: 'Future Wave',
                ),
              ],
            ),
          ),
          const SizedBox(height: 30),
          // "Hot Playlists" section
          _buildSectionHeader(context, 'Hot Playlists', () {}),
          const SizedBox(height: 16),
          SizedBox(
            height: 220,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.only(left: 20),
              children: const [
                 MusicCard(
                  imageUrl: 'https://placehold.co/300x300/4CAF50/FFFFFF?text=Acoustic',
                  title: 'Acoustic Hits',
                  artist: 'Various Artists',
                  likes: '2M',
                  tracks: '20',
                ),
                MusicCard(
                  imageUrl: 'https://placehold.co/300x300/FF9800/FFFFFF?text=Indie',
                  title: 'Indie Vibes',
                  artist: 'Various Artists',
                  likes: '1.5M',
                  tracks: '32',
                ),
                 MusicCard(
                  imageUrl: 'https://placehold.co/300x300/607D8B/FFFFFF?text=Vibes',
                  title: 'Lo-Fi Beats',
                  artist: 'Chillhop Music',
                   likes: '5M',
                   tracks: '50',
                ),
              ],
            ),
          ),
           const SizedBox(height: 30),
          // "Road Trip" section
          _buildSectionHeader(context, 'Road Trip', () {}),
          const SizedBox(height: 16),
            SizedBox(
            height: 220,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.only(left: 20),
              children: const [
                 MusicCard(
                  imageUrl: 'https://placehold.co/300x300/9C27B0/FFFFFF?text=Chill',
                  title: 'Road Trip Mix',
                  artist: 'Various Artists',
                  likes: '3M',
                  tracks: '25',
                ),
                MusicCard(
                  imageUrl: 'https://placehold.co/300x300/00BCD4/FFFFFF?text=Summer',
                  title: 'Summer Hits',
                  artist: 'Various Artists',
                   likes: '4.2M',
                   tracks: '40',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }


  Widget _buildSectionHeader(BuildContext context, String title, VoidCallback onViewAll) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          TextButton(
            onPressed: onViewAll,
            child: const Text('View All', style: TextStyle(color: Colors.white54)),
          ),
        ],
      ),
    );
  }
}


class MusicCard extends StatelessWidget {
  final String imageUrl;
  final String title;
  final String artist;
  final String? likes;
  final String? tracks;

  const MusicCard({
    super.key,
    required this.imageUrl,
    required this.title,
    required this.artist,
    this.likes,
    this.tracks,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 160,
      margin: const EdgeInsets.only(right: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
      
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(
              imageUrl,
              height: 160,
              width: 160,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 12),
          /
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 4),
          
          Row(
            children: [
              if (likes != null) ...[
                const Icon(Icons.favorite, color: Colors.white54, size: 14),
                const SizedBox(width: 4),
                Text(likes!, style: const TextStyle(color: Colors.white54, fontSize: 12)),
                const SizedBox(width: 8),
                 const Text('●', style: TextStyle(color: Colors.white24, fontSize: 8)),
                const SizedBox(width: 8),
              ],
              if (tracks != null) ...[
                const Icon(Icons.music_note, color: Colors.white54, size: 14),
                const SizedBox(width: 4),
                Text('$tracks tracks', style: const TextStyle(color: Colors.white54, fontSize: 12)),
              ] else if (likes == null) ... [
                 Expanded(
                   child: Text(
                    artist,
                    style: const TextStyle(color: Colors.white54, fontSize: 12),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                                 ),
                 ),
              ]
            ],
          ),
        ],
      ),
    );
  }
}