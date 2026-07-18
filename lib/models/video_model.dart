class VideoModel {
  final String id;
  final String title;
  final String thumbnailUrl;
  final String channelTitle;
  final String description;
  final String duration;
  final int viewCount;
  final String publishDate;
  final double rating;

  VideoModel({
    required this.id,
    required this.title,
    required this.thumbnailUrl,
    required this.channelTitle,
    required this.description,
    required this.duration,
    required this.viewCount,
    required this.publishDate,
    this.rating = 0.0, // Default rating
  });

  factory VideoModel.fromJson(Map<String, dynamic> json) {
    return VideoModel(
      id: json['id'] ?? '',
      title: json['snippet']['title'] ?? '',
      thumbnailUrl: json['snippet']['thumbnails']['high']['url'] ?? '',
      channelTitle: json['snippet']['channelTitle'] ?? '',
      description: json['snippet']['description'] ?? '',
      duration: json['contentDetails']['duration'] ?? '',
      viewCount:
          int.tryParse(json['statistics']['viewCount']?.toString() ?? '0') ?? 0,
      publishDate: json['snippet']['publishedAt'] ?? '',
      rating: double.tryParse(json['rating']?.toString() ?? '0.0') ?? 0.0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'thumbnailUrl': thumbnailUrl,
      'channelTitle': channelTitle,
      'description': description,
      'duration': duration,
      'viewCount': viewCount,
      'publishDate': publishDate,
      'rating': rating,
    };
  }
}
