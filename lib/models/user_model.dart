class UserModel {
  final String name;
  final String email;
  final String? uid;
  final String membershipStatus;
  final int watchedMovies;
  final int savedMovies;
  final int totalHours;

  UserModel({
    required this.name,
    required this.email,
    this.uid,
    this.membershipStatus = 'Premium',
    this.watchedMovies = 0,
    this.savedMovies = 0,
    this.totalHours = 0,
  });

  // Create a copy with updated values
  UserModel copyWith({
    String? name,
    String? email,
    String? uid,
    String? membershipStatus,
    int? watchedMovies,
    int? savedMovies,
    int? totalHours,
  }) {
    return UserModel(
      name: name ?? this.name,
      email: email ?? this.email,
      uid: uid ?? this.uid,
      membershipStatus: membershipStatus ?? this.membershipStatus,
      watchedMovies: watchedMovies ?? this.watchedMovies,
      savedMovies: savedMovies ?? this.savedMovies,
      totalHours: totalHours ?? this.totalHours,
    );
  }
}
