import 'package:aula6_exercicio1/post.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      home: Scaffold(
          body: MyHomePage()
      ),
    );
  }
}

class MyHomePage extends StatefulWidget {
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  String resultado = '';

  @override
  initState(){
    super.initState();

    fetchData();
    fetchPosts();
    updatePost();
    deletePost();
  }

  Future<void> fetchData() async {
    var url = Uri.https(
      'jsonplaceholder.typicode.com',
      'posts/1',
    );

    final response = await http.get(url);

    setState(() {
      resultado = response.body;
    });
  }

  Future<void> fetchPosts() async{
    var url = Uri.https(
      'jsonplaceholder.typicode.com',
      'posts',
    );

    final response = await http.get(
      url,
      headers: {'Content-type': 'application/json'},
    );

    print(response.body);
  }

  Future<void> createPost() async {
    var url = Uri.https(
      'jsonplaceholder.typicode.com',
      'posts',
    );

    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: Post(
        1,
        101,
        'Novo título',
        'Novo texto',
      ).toJson(),
    );

    setState(() {
      resultado = response.body;
    });
  }

  Future<void> updatePost() async{
    var url = Uri.https(
      'jsonplaceholder.typicode.com',
      'posts/1',
    );

    final response = await http.put(
      url,
      headers: {'Content-type': 'application/json'},
      body: Post(
        1,
        1,
        'Titulo atualizado',
        '-- O texto foi atualizado -- '
      ).toJson(),
    );

    print(response.body);
  }

  Future<void> deletePost() async{
    var url = Uri.https(
      'jsonplaceholder.typicode.com',
      'posts/1',
    );

    final response = await http.delete(
      url,
      headers: {'Content-type': 'application/json'},
    );

    print(response.statusCode);
  }

  @override
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('HTTP Requests'),
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            ElevatedButton(
              onPressed: fetchData,
              child: Text('GET'),
            ),

            ElevatedButton(
              onPressed: fetchPosts,
              child: Text('GET LISTA'),
            ),

            ElevatedButton(
              onPressed: createPost,
              child: Text('POST'),
            ),

            ElevatedButton(
              onPressed: updatePost,
              child: Text('PUT'),
            ),

            ElevatedButton(
              onPressed: deletePost,
              child: Text('DELETE'),
            ),

            SizedBox(height: 20),

            Expanded(
              child: SingleChildScrollView(
                child: Text(resultado),
              ),
            ),
          ],
        ),
      ),
    );
  }
}