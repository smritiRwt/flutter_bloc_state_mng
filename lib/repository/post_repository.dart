import 'dart:convert';

import 'package:bloc_app/models/post_model.dart';
import 'package:http/http.dart' as http;

class PostRepository {
  Future<List<PostModel>> fetchPosts() async{
    try{
      print('Fetching posts from API...');
      final response= await http.get(
        Uri.parse('https://jsonplaceholder.typicode.com/posts'),
        headers: {
          'User-Agent': 'Flutter App',
          'Accept': 'application/json',
        },
      );  
      print('API Response status: ${response.statusCode}');
      print('API Response body length: ${response.body.length}');
      if(response.statusCode==200){
        final body=jsonDecode(response.body) as List;
        print('Parsed ${body.length} posts');
        return body.map((post)  => PostModel.fromJson(post)).toList(); 
      }else{
        print('API returned ${response.statusCode}, using mock data');
        return _getMockPosts();
      }

    }catch(e){
      print('Error fetching posts: $e, using mock data');
      return _getMockPosts();
  }
  }

  List<PostModel> _getMockPosts() {
    return [
      PostModel(userId: 1, id: 1, title: 'Mock Post 1', body: 'This is a mock post body 1'),
      PostModel(userId: 1, id: 2, title: 'Mock Post 2', body: 'This is a mock post body 2'),
      PostModel(userId: 2, id: 3, title: 'Mock Post 3', body: 'This is a mock post body 3'),
    ];
  }
}