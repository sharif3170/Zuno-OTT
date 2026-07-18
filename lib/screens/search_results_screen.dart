import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:zuno/models/video_model.dart';
import 'package:zuno/data/movies_data.dart';
import 'package:zuno/screens/video_player_screen.dart';
import 'package:zuno/widgets/search_bar_widget.dart';

class SearchResultsScreen extends StatefulWidget {
  final String searchTerm;

  const SearchResultsScreen({super.key, required this.searchTerm});

  @override
  State<SearchResultsScreen> createState() => _SearchResultsScreenState();
}

class _SearchResultsScreenState extends State<SearchResultsScreen> {
  List<VideoModel> _searchResults = [];
  List<VideoModel> _allMovies = [];
  bool _isLoading = false;
  String _currentSearchTerm = '';

  @override
  void initState() {
    super.initState();
    _currentSearchTerm = widget.searchTerm;
    _loadAllMovies();
  }

  _loadAllMovies() async {
    try {
      // Load all movies once
      _allMovies = [
        ...MoviesData.getFeaturedMovies(),
        ...MoviesData.getActionMovies(),
        ...MoviesData.getComedyMovies(),
        ...MoviesData.getDramaMovies(),
        ...MoviesData.getHorrorMovies(),
        ...MoviesData.getRomanceMovies(),
        ...MoviesData.getSciFiMovies(),
        ...MoviesData.getThrillerMovies(),
        ...MoviesData.getKidsMovies(),
      ];

      // Perform initial search if there's a term
      if (_currentSearchTerm.isNotEmpty) {
        _performSearch(_currentSearchTerm);
      }
    } catch (e) {
      debugPrint('Error loading movies: $e');
    }
  }

  _performSearch(String searchTerm) {
    setState(() {
      _currentSearchTerm = searchTerm;
      _isLoading = true;
    });

    try {
      // Small delay to prevent UI freezing
      Future.delayed(const Duration(milliseconds: 10), () {
        if (searchTerm.isEmpty) {
          setState(() {
            _searchResults = [];
            _isLoading = false;
          });
          return;
        }

        // Perform the search immediately
        final results = _allMovies.where((movie) {
          return movie.title.toLowerCase().contains(searchTerm.toLowerCase()) ||
              movie.description.toLowerCase().contains(
                searchTerm.toLowerCase(),
              ) ||
              movie.channelTitle.toLowerCase().contains(
                searchTerm.toLowerCase(),
              );
        }).toList();

        setState(() {
          _searchResults = results;
          _isLoading = false;
        });
      });
    } catch (e) {
      debugPrint('Error performing search: $e');
      setState(() {
        _isLoading = false;
      });
    }
  }

  void _handleSearch(String query) {
    _performSearch(query);
  }

  void _handleVoiceSearch() {
    // Implement voice search functionality here
    debugPrint('Voice search activated');
    // Remove the snackbar popup as per user request
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0f0f1a),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0f0f1a),
        automaticallyImplyLeading: true,
        title: SearchBarWidget(
          onSearchChanged: _handleSearch,
          onSubmitted: _handleSearch,
          onVoiceSearch: _handleVoiceSearch,
          hintText: 'Search movies, TV shows...',
          enableRealTimeSearch: true,
          isTransparent: true, // This now uses the improved dark design
        ),
      ),
      body: _buildContent(),
    );
  }

  Widget _buildContent() {
    // Show loading indicator only when actively searching
    if (_isLoading && _currentSearchTerm.isNotEmpty) {
      return const Center(
        child: CircularProgressIndicator(
          valueColor: AlwaysStoppedAnimation<Color>(Colors.red),
        ),
      );
    }

    if (_searchResults.isEmpty) {
      if (_currentSearchTerm.isEmpty) {
        return const Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.search, size: 80, color: Colors.red),
              SizedBox(height: 20),
              Text(
                'Start typing to search',
                style: TextStyle(
                  fontSize: 24,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 10),
              Text(
                'Search for movies, TV shows, and more',
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
            ],
          ),
        );
      } else {
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.search_off, size: 80, color: Colors.red),
              const SizedBox(height: 20),
              const Text(
                'No results found',
                style: TextStyle(
                  fontSize: 24,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'Try different keywords',
                style: TextStyle(fontSize: 16, color: Colors.grey[400]),
              ),
            ],
          ),
        );
      }
    }

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.red,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              'Search Results (${_searchResults.length})',
              style: const TextStyle(
                fontSize: 18,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
                childAspectRatio: 0.6,
              ),
              itemCount: _searchResults.length,
              itemBuilder: (context, index) {
                final movie = _searchResults[index];
                return _buildMovieCard(movie);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMovieCard(VideoModel movie) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => VideoPlayerScreen(video: movie),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFF1a1a2e),
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(15),
                ),
                child: Stack(
                  children: [
                    CachedNetworkImage(
                      imageUrl: movie.thumbnailUrl,
                      fit: BoxFit.cover,
                      width: double.infinity,
                      placeholder: (context, url) => Container(
                        color: Colors.grey[800],
                        child: const Center(child: CircularProgressIndicator()),
                      ),
                      errorWidget: (context, url, error) => Container(
                        color: Colors.grey[900],
                        child: const Icon(Icons.error),
                      ),
                    ),
                    // Play button overlay
                    Positioned(
                      right: 8,
                      bottom: 8,
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: const BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.play_arrow,
                          color: Colors.white,
                          size: 16,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    movie.title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    movie.channelTitle,
                    style: const TextStyle(color: Colors.grey, fontSize: 11),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
