class VideoModel {
  String url;
  VideoModel({required this.url});
  factory VideoModel.fromJson(Map<String, dynamic> data) => VideoModel(
    //  url: data['url'] ?? '',
    url: convertToDirectLink(data['url'] ?? ''),
  );

  static String convertToDirectLink(String link) {
    final regex = RegExp(r'd/([^/]+)/');
    final altRegex = RegExp(r'id=([^&]+)');

    if (regex.hasMatch(link)) {
      final match = regex.firstMatch(link);
      final fileId = match?.group(1);
      return 'https://drive.google.com/uc?export=view&id=$fileId';
    } else if (altRegex.hasMatch(link)) {
      final match = altRegex.firstMatch(link);
      final fileId = match?.group(1);
      return 'https://drive.google.com/uc?export=view&id=$fileId';
    } else {
      return link;
    }
  }
}
