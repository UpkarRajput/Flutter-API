import 'dart:convert';
// we can make a model of the response
class CreatePost {
    String title;
    String body;
    int userId;
    int id;

    CreatePost({
        required this.title,
        required this.body,
        required this.userId,
        required this.id,
    });

    factory CreatePost.fromRawJson(String str) => CreatePost.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory CreatePost.fromJson(Map<String, dynamic> json) => CreatePost(
        title: json["title"],
        body: json["body"],
        userId: json["userId"],
        id: json["id"],
    );

    Map<String, dynamic> toJson() => {
        "title": title,
        "body": body,
        "userId": userId,
        "id": id,
    };
}
