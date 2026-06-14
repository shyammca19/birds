class Bird {
  final String name;
  final String species;
  final String location;
  final String imageUrl;

  Bird({
    required this.name,
    required this.species,
    required this.location,
    required this.imageUrl,
  });

  factory Bird.fromJson(Map<String, dynamic> json) {
    final taxon = json['taxon'] ?? {};
    final photos = json['photos'] as List<dynamic>? ?? [];

    // iNaturalist returns tiny 'square' images by default.
    // We replace 'square' with 'medium' in the URL to get a better quality photo.
    String imgUrl = '';
    if (photos.isNotEmpty && photos[0]['url'] != null) {
      imgUrl = photos[0]['url'].replaceAll('square', 'medium');
    }

    return Bird(
      // Prefer the common name, fall back to the user's guess, or say 'Unknown'
      name:
          taxon['preferred_common_name'] ??
          json['species_guess'] ??
          'Unknown Bird',
      species: taxon['name'] ?? 'Unknown Species',
      location: json['place_guess'] ?? 'Unknown Location',
      imageUrl: imgUrl,
    );
  }
}
