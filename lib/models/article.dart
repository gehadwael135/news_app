class Article {
  const Article({
    required this.title,
    required this.description,
    required this.url,
    required this.image,
    required this.source,
  });

  final String title, description, url, image, source;

  factory Article.fromJson(Map<String, dynamic> json) => Article(
        title: json['title'] as String? ?? '',
        description: json['description'] as String? ?? '',
        url: json['url'] as String? ?? '',
        image: json['image'] as String? ?? '',
        source: (json['source'] as Map?)?['name'] as String? ?? '',
      );
}
