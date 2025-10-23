// void main() async {
//   print('--- INICIANDO EXERCÍCIO 1 ---');
//   await runExercise1();
  
//   print('\n--- INICIANDO EXERCÍCIO 2 ---');
//   await runExercise2();
  
//   print('\n--- FIM DOS EXERCÍCIOS ---');
// }

// // ===================================================
// // CÓDIGO DO EXERCÍCIO 1
// // ===================================================

// Future<void> runExercise1() async {
//   print('Buscando função do usuário...');
//   String userRole = await reportUserRole();
//   print(userRole);

//   print('Buscando número de logins...');
//   String loginCount = await reportLogins();
//   print(loginCount);
// }

// Future<String> reportUserRole() async {
//   var role = await fetchRole();
//   return 'User role: $role';
// }

// Future<String> fetchRole() {
//   return Future.delayed(const Duration(seconds: 2), () => 'UX designer');
// }

// Future<String> reportLogins() async {
//   var logins = await fetchLoginAmount();
//   return 'Total number of logins: $logins';
// }

// Future<int> fetchLoginAmount() {
//   return Future.delayed(const Duration(seconds: 2), () => 42);
// }


// // ===================================================
// // CÓDIGO DO EXERCÍCIO 2
// // ===================================================

// Future<void> runExercise2() async {
//   print('Tentando mudar o nome de usuário...');
//   String result = await changeUsername();
//   print('Resultado: $result');
// }

// Future<String> changeUsername() async {
//   try {
//     var newUsername = await fetchNewUsername();
//     return newUsername;
//   } catch (e) {
//     return e.toString();
//   }
// }

// Future<String> fetchNewUsername() =>
//     Future.delayed(const Duration(seconds: 1),
//         () => throw Exception('Could not fetch username'));

import 'package:flutter/material.dart';
import 'post_service.dart';
import 'post_model.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter HTTP Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
        brightness: Brightness.dark,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final PostService _postService = PostService();
  String _statusMessage = 'Pressione um botão para iniciar a requisição.';
  bool _isLoading = false;

  // Função para unificar a chamada de setState e o loading
  void _executeRequest(Function request) async {
    setState(() {
      _isLoading = true;
      _statusMessage = 'Carregando...';
    });
    try {
      await request();
    } catch (e) {
      setState(() {
        _statusMessage = 'Erro: ${e.toString()}';
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  // Chamadas para cada método do serviço
  void _getPosts() {
    _executeRequest(() async {
      final posts = await _postService.getPosts();
      setState(() {
        _statusMessage = 'Posts encontrados: ${posts.length}\n(Exibindo o primeiro)\nTítulo: ${posts.first.title}';
      });
    });
  }

  void _getPostById() {
    _executeRequest(() async {
      final post = await _postService.getPost(1); // ID 1 como exemplo
      setState(() {
        _statusMessage = 'Post encontrado (ID 1):\nTítulo: ${post.title}\nCorpo: ${post.body}';
      });
    });
  }

  void _createPost() {
    _executeRequest(() async {
      final newPost = Post(
        title: 'Meu Novo Post',
        body: 'Este é o conteúdo do meu post.',
        userId: 1,
      );
      final createdPost = await _postService.createPost(newPost);
      setState(() {
        _statusMessage = 'Post criado com sucesso!\nID: ${createdPost.id}\nTítulo: ${createdPost.title}';
      });
    });
  }

  void _updatePost() {
    _executeRequest(() async {
      final updatedPostData = Post(
        id: 1, // Atualizando o post de ID 1
        title: 'Título Atualizado',
        body: 'Conteúdo foi modificado.',
        userId: 1,
      );
      final updatedPost = await _postService.updatePost(1, updatedPostData);
      setState(() {
        _statusMessage = 'Post atualizado (ID 1):\nTítulo: ${updatedPost.title}';
      });
    });
  }
  
  void _deletePost() {
    _executeRequest(() async {
      await _postService.deletePost(1); // Deletando o post de ID 1
      setState(() {
        _statusMessage = 'Post (ID 1) deletado com sucesso!';
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Atividade HTTP'),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              // Área de Status
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white10,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  _statusMessage,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 16),
                ),
              ),
              const SizedBox(height: 20),
              
              if (_isLoading)
                const Center(child: CircularProgressIndicator())
              else
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        ElevatedButton(
                          onPressed: _getPosts,
                          child: const Text('GET (Lista de Posts)'),
                        ),
                        const SizedBox(height: 10),
                        ElevatedButton(
                          onPressed: _getPostById,
                          child: const Text('GET (Post por ID=1)'),
                        ),
                        const SizedBox(height: 10),
                        ElevatedButton(
                          onPressed: _createPost,
                          child: const Text('POST (Criar Post)'),
                        ),
                        const SizedBox(height: 10),
                        ElevatedButton(
                          onPressed: _updatePost,
                          child: const Text('PUT (Atualizar Post ID=1)'),
                        ),
                        const SizedBox(height: 10),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(backgroundColor: Colors.red.shade700),
                          onPressed: _deletePost,
                          child: const Text('DELETE (Deletar Post ID=1)'),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}