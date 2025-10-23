import 'dart:convert';

// Função para converter uma lista de JSON em uma lista de Posts
List<Post> postFromJson(String str) => 
        List<Post>.from(json.decode(str).map((x) => Post.fromJson(x)));

// Função para converter um Post em uma string JSON
String postToJson(Post data) => json.encode(data.toJson());

class Post {
    final int? userId;
    final int? id;
    final String title;
    final String body;

    Post({
        this.userId,
        this.id,
        required this.title,
        required this.body,
    });

    // Factory constructor para criar um Post a partir de um mapa (JSON)
    factory Post.fromJson(Map<String, dynamic> json) => Post(
        userId: json["userId"],
        id: json["id"],
        title: json["title"],
        body: json["body"],
    );

    // Método para converter um Post em um mapa (JSON)
    Map<String, dynamic> toJson() => {
        "userId": userId,
        "id": id,
        "title": title,
        "body": body,
    };
}