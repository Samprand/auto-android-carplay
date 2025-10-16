class RadioStation {
  final String id;
  final String name;
  final String streamUrl;
  final String? imageUrl;
  final String? description;
  final String? genre;

  RadioStation({
    required this.id,
    required this.name,
    required this.streamUrl,
    this.imageUrl,
    this.description,
    this.genre,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'streamUrl': streamUrl,
        'imageUrl': imageUrl,
        'description': description,
        'genre': genre,
      };

  factory RadioStation.fromJson(Map<String, dynamic> json) => RadioStation(
        id: json['id'] as String,
        name: json['name'] as String,
        streamUrl: json['streamUrl'] as String,
        imageUrl: json['imageUrl'] as String?,
        description: json['description'] as String?,
        genre: json['genre'] as String?,
      );
}
