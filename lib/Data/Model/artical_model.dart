class ArticleModel {
  int? articleId;
  String? title;
  String? text;
  String? articlePhoto;
  String? createdAt;
  int? isFavorite; 

  ArticleModel({
    this.articleId,
    this.title,
    this.text,
    this.articlePhoto,
    this.createdAt,
    this.isFavorite,
  });

  ArticleModel.fromJson(Map<String, dynamic> json) {
    articleId = json['article_id'];
    title = json['title'];
    text = json['text'];
    articlePhoto = json['article_photo'];
    createdAt = json['created_at'];
    isFavorite = json['is_favorite'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['article_id'] = articleId;
    data['title'] = title;
    data['text'] = text;
    data['article_photo'] = articlePhoto;
    data['created_at'] = createdAt;
    data['is_favorite'] = isFavorite;
    return data;
  }
}