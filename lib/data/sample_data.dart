import '../models/movie.dart';

final List<Movie> movies = [
  Movie(
    id: 1,
    title: "Avengers: Endgame",
    posterUrl:
    "https://images.unsplash.com/photo-1489599849927-2ee91cede3ba",
    overview:
    "The Avengers assemble one final time to reverse Thanos' actions and restore balance to the universe.",
    genres: ["Action", "Adventure", "Sci-Fi"],
    rating: 8.9,
    trailers: [
      "Official Trailer",
      "Final Battle Trailer",
      "Behind The Scenes"
    ],
  ),
  Movie(
    id: 2,
    title: "Avatar",
    posterUrl:
    "https://images.unsplash.com/photo-1517604931442-7e0c8ed2963c",
    overview:
    "A marine on an alien planet becomes torn between following orders and protecting the world he feels is his home.",
    genres: ["Fantasy", "Adventure"],
    rating: 8.5,
    trailers: [
      "Official Trailer",
      "Pandora Featurette",
      "Making Of Avatar"
    ],
  ),
  Movie(
    id: 3,
    title: "Batman Begins",
    posterUrl:
    "https://images.unsplash.com/photo-1536440136628-849c177e76a1",
    overview:
    "Bruce Wayne becomes Batman and fights corruption in Gotham City.",
    genres: ["Action", "Crime", "Drama"],
    rating: 8.3,
    trailers: [
      "Official Trailer",
      "Gotham Featurette",
      "Batman Training"
    ],
  ),
];