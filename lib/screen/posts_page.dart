import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../block/post_bloc.dart';
import '../block/post_event.dart';
import '../block/post_state.dart';
import '../repository/post_repository.dart';



class PostsPage extends StatelessWidget {
  final PostRepository postRepository;
  const PostsPage({required this.postRepository, super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => PostBloc(postRepository)..add(FetchPosts()),
      child: Scaffold(
        appBar: AppBar(title: const Text('Posts')),
        body: BlocBuilder<PostBloc, PostState>(
          builder: (context, state) {
            if (state is PostLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is PostLoaded) {
              return ListView.builder(
                itemCount: state.posts.length,
                itemBuilder: (context, index) {
                  final post = state.posts[index];
                  return ListTile(
                    title: Text(post.title),
                    subtitle: Text(post.body),
                  );
                },
              );
            } else if (state is PostError) {
              return Center(
                  child: Text(
                    'Ошибка: ${state.message}',
                    style: const TextStyle(color: Colors.red),
                  ));
            } else {
              return const Center(child: Text('Начните загрузку'));
            }
          },
        ),
      ),
    );
  }
}
