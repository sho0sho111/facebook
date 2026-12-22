class PostModel {
  String name;
  String time;
  String text;
  int likes;
  int comments;

  PostModel({
    required this.name,
    required this.time,
    required this.text,
    required this.likes,
    required this.comments,
  });
}