import 'package:flutter/material.dart';

void main() {
  runApp(const ResponsiveMovieApp());
}

class Movie {
  final String title;
  final int year;
  final List<String> genres;
  final String posterUrl;
  final double rating;

  Movie({
    required this.title,
    required this.year,
    required this.genres,
    required this.posterUrl,
    required this.rating,
  });
}

final List<Movie> allMovies = [
  Movie(
    title: 'Inception',
    year: 2010,
    genres: ['Action', 'Sci-Fi', 'Thriller'],
    posterUrl: 'https://images.unsplash.com/photo-1536440136628-849c177e76a1?w=400&q=80',
    rating: 8.8,
  ),
  Movie(
    title: 'The Dark Knight',
    year: 2008,
    genres: ['Action', 'Crime', 'Drama'],
    posterUrl: 'https://images.unsplash.com/photo-1509347528160-9a9e33742cdb?w=400&q=80',
    rating: 9.0,
  ),
  Movie(
    title: 'Interstellar',
    year: 2014,
    genres: ['Adventure', 'Drama', 'Sci-Fi'],
    posterUrl: 'https://images.unsplash.com/photo-1446776811953-b23d57bd21aa?w=400&q=80',
    rating: 8.6,
  ),
  Movie(
    title: 'Parasite',
    year: 2019,
    genres: ['Comedy', 'Drama', 'Thriller'],
    posterUrl: 'https://images.unsplash.com/photo-1585647347384-2593bc35786b?w=400&q=80',
    rating: 8.5,
  ),
  Movie(
    title: 'Avengers: Endgame',
    year: 2019,
    genres: ['Action', 'Adventure', 'Drama'],
    posterUrl: 'https://images.unsplash.com/photo-1608889175123-8ee362201f81?w=400&q=80',
    rating: 8.4,
  ),
  Movie(
    title: 'The Matrix',
    year: 1999,
    genres: ['Action', 'Sci-Fi'],
    posterUrl: 'https://images.unsplash.com/photo-1526304640581-d334cdbbf45e?w=400&q=80',
    rating: 8.7,
  ),
];

final List<String> availableGenres = [
  'Action', 'Adventure', 'Sci-Fi', 'Thriller', 'Crime', 'Drama', 'Comedy'
];

enum SortOption {
  aToZ,
  zToA,
  year,
  rating;

  String get label {
    switch (this) {
      case SortOption.aToZ: return 'A–Z';
      case SortOption.zToA: return 'Z–A';
      case SortOption.year: return 'Year';
      case SortOption.rating: return 'Rating';
    }
  }
}

class ResponsiveMovieApp extends StatelessWidget {
  const ResponsiveMovieApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Movie Browser',
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.grey[100],
      ),
      home: const GenreScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class GenreScreen extends StatefulWidget {
  const GenreScreen({super.key});

  @override
  State<GenreScreen> createState() => _GenreScreenState();
}

class _GenreScreenState extends State<GenreScreen> {
  String searchQuery = '';
  Set<String> selectedGenres = {};
  SortOption selectedSort = SortOption.aToZ;

  List<Movie> get visibleMovies {
    // 1. Filter
    var filtered = allMovies.where((movie) {
      // Filter by search query
      final matchesSearch = movie.title.toLowerCase().contains(searchQuery.toLowerCase());
      
      // Filter by genre
      final matchesGenre = selectedGenres.isEmpty || 
          movie.genres.any((g) => selectedGenres.contains(g));
          
      return matchesSearch && matchesGenre;
    }).toList();

    // 2. Sort
    filtered.sort((a, b) {
      switch (selectedSort) {
        case SortOption.aToZ:
          return a.title.compareTo(b.title);
        case SortOption.zToA:
          return b.title.compareTo(a.title);
        case SortOption.year:
          return b.year.compareTo(a.year);
        case SortOption.rating:
          return b.rating.compareTo(a.rating);
      }
    });

    return filtered;
  }

  void _clearFilters() {
    setState(() {
      searchQuery = '';
      selectedGenres.clear();
      selectedSort = SortOption.aToZ;
    });
  }

  @override
  Widget build(BuildContext context) {
    final movies = visibleMovies;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Title Heading
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Find a Movie',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  if (selectedGenres.isNotEmpty || searchQuery.isNotEmpty)
                    TextButton.icon(
                      onPressed: _clearFilters,
                      icon: const Icon(Icons.clear),
                      label: const Text('Clear'),
                    )
                ],
              ),
              const SizedBox(height: 16),

              // 2. Search Bar
              TextField(
                decoration: InputDecoration(
                  hintText: 'Search movies by title...',
                  prefixIcon: const Icon(Icons.search),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: const EdgeInsets.symmetric(vertical: 0),
                ),
                onChanged: (value) {
                  setState(() {
                    searchQuery = value;
                  });
                },
              ),
              const SizedBox(height: 16),

              // 3. Genre Chips
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.only(top: 8.0, right: 8.0),
                    child: Icon(Icons.filter_list, size: 20),
                  ),
                  Expanded(
                    child: Wrap(
                      spacing: 8.0,
                      runSpacing: 0.0,
                      children: availableGenres.map((genre) {
                        final isSelected = selectedGenres.contains(genre);
                        return FilterChip(
                          label: Text(genre),
                          selected: isSelected,
                          onSelected: (selected) {
                            setState(() {
                              if (selected) {
                                selectedGenres.add(genre);
                              } else {
                                selectedGenres.remove(genre);
                              }
                            });
                          },
                          backgroundColor: Colors.white,
                          selectedColor: Colors.indigo.withOpacity(0.2),
                          checkmarkColor: Colors.indigo,
                        );
                      }).toList(),
                    ),
                  ),
                  if (selectedGenres.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(left: 8.0, top: 4.0),
                      child: CircleAvatar(
                        radius: 12,
                        backgroundColor: Colors.indigo,
                        child: Text(
                          '${selectedGenres.length}',
                          style: const TextStyle(fontSize: 12, color: Colors.white),
                        ),
                      ),
                    )
                ],
              ),
              const SizedBox(height: 16),

              // 4. Sort Dropdown
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  const Text('Sort by: '),
                  const SizedBox(width: 8),
                  DropdownButton<SortOption>(
                    value: selectedSort,
                    items: SortOption.values.map((option) {
                      return DropdownMenuItem(
                        value: option,
                        child: Text(option.label),
                      );
                    }).toList(),
                    onChanged: (value) {
                      if (value != null) {
                        setState(() {
                          selectedSort = value;
                        });
                      }
                    },
                  ),
                ],
              ),
              const SizedBox(height: 8),

              // 5. Responsive Movie List
              Expanded(
                child: movies.isEmpty
                    ? const Center(child: Text('No movies found.'))
                    : LayoutBuilder(
                        builder: (context, constraints) {
                          if (constraints.maxWidth < 800) {
                            // Small screens: single column list
                            return ListView.builder(
                              itemCount: movies.length,
                              itemBuilder: (context, index) {
                                return _buildMovieCard(movies[index]);
                              },
                            );
                          } else {
                            // Wider screens: two column grid
                            return GridView.count(
                              crossAxisCount: 2,
                              childAspectRatio: 2.5,
                              crossAxisSpacing: 16,
                              mainAxisSpacing: 16,
                              children: movies.map((movie) => _buildMovieCard(movie)).toList(),
                            );
                          }
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMovieCard(Movie movie) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      clipBehavior: Clip.antiAlias,
      child: LayoutBuilder(
        builder: (context, constraints) {
          // Adjust poster width based on available constraints width
          final posterWidth = constraints.maxWidth > 500 ? 120.0 : 100.0;
          
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Poster Image
              Image.network(
                movie.posterUrl,
                width: posterWidth,
                height: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  width: posterWidth,
                  height: double.infinity,
                  color: Colors.grey[300],
                  child: const Icon(Icons.broken_image, color: Colors.grey),
                ),
              ),
              // Movie Details
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        movie.title,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '${movie.year}',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[600],
                        ),
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 4,
                        children: movie.genres
                            .map((g) => Chip(
                                  label: Text(g, style: const TextStyle(fontSize: 10)),
                                  padding: EdgeInsets.zero,
                                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                ))
                            .toList(),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          const Icon(Icons.star, color: Colors.amber, size: 16),
                          const SizedBox(width: 4),
                          Text(
                            movie.rating.toStringAsFixed(1),
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ],
                      )
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
