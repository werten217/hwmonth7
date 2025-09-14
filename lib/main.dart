import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'model/post.dart';
import 'repository/post_repository.dart';
import 'screen/posts_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();
  Hive.registerAdapter(PostAdapter());
  await Hive.openBox<Post>('postsBox');

  final postRepository = PostRepository();

  runApp(MyApp(postRepository: postRepository));
}

class MyApp extends StatelessWidget {
  final PostRepository postRepository;
  const MyApp({required this.postRepository, super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter BLoC + Hive Demo',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: PostsPage(postRepository: postRepository),
    );
  }
}

