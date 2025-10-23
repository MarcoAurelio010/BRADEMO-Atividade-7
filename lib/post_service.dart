import 'package:http/http.dart' as http;
import 'dart:convert';
import 'post_model.dart';

class PostService {
  final String _baseUrl = "https://jsonplaceholder.typicode.com/posts";

  // GET (para recuperar uma lista)
  Future<List<Post>> getPosts() async {
    final response = await http.get(Uri.parse(_baseUrl));

    if (response.statusCode == 200) {
      // Usa a função helper do nosso modelo para converter a resposta
      return postFromJson(response.body);
    } else {
      throw Exception('Falha ao carregar os posts');
    }
  }

  // GET (para recuperar um único item)
  Future<Post> getPost(int id) async {
    final response = await http.get(Uri.parse('$_baseUrl/$id'));

    if (response.statusCode == 200) {
      return Post.fromJson(json.decode(response.body));
    } else {
      throw Exception('Falha ao carregar o post');
    }
  }

  // POST (para criar um novo item)
  Future<Post> createPost(Post post) async {
    final response = await http.post(
      Uri.parse(_baseUrl),
      headers: <String, String>{
        'Content-Type': 'application/json; charset=UTF-8',
      },
      body: json.encode(post.toJson()),
    );

    if (response.statusCode == 201) { // 201 Created
      return Post.fromJson(json.decode(response.body));
    } else {
      throw Exception('Falha ao criar o post.');
    }
  }

  // PUT (para atualizar um item existente)
  Future<Post> updatePost(int id, Post post) async {
    final response = await http.put(
      Uri.parse('$_baseUrl/$id'),
      headers: <String, String>{
        'Content-Type': 'application/json; charset=UTF-8',
      },
      body: json.encode(post.toJson()),
    );

    if (response.statusCode == 200) {
      return Post.fromJson(json.decode(response.body));
    } else {
      throw Exception('Falha ao atualizar o post.');
    }
  }

  // DELETE (para remover um item)
  Future<void> deletePost(int id) async {
    final response = await http.delete(
      Uri.parse('$_baseUrl/$id'),
      headers: <String, String>{
        'Content-Type': 'application/json; charset=UTF-8',
      },
    );

    if (response.statusCode != 200) {
      throw Exception('Falha ao deletar o post.');
    }
  }
}