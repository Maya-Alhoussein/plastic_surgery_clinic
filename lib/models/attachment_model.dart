class Attachment {
  final int id;
  final String url;

  Attachment({
    required this.id,
    required this.url,
  });

  factory Attachment.fromJson(Map<String, dynamic> json) => Attachment(
    id: json['id'] as int,
    url: json['url'] as String,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'url': url,
  };
}