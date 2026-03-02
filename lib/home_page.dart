import 'package:flutter/material.dart';
import 'post_detail_page.dart';

class Post {
  final String title;
  final String description;
  final String content;
  final String image;

  Post({
    required this.title,
    required this.description,
    required this.content,
    required this.image,
  });
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});


  @override
  Widget build(BuildContext context) {
    final List<Post> posts = [
      Post(
        title: 'Bài viết 1',
        description: 'Mô tả ngắn gọn về bài viết 1',
        content: '''
        Nội dung chi tiết bài viết 1.
        
        - Đoạn 1
        - Đoạn 2
        - Đoạn 3
        ''',
        image: 'assets/images/img1.jpg',
      ),
      Post(
        title: 'Bài viết 2',
        description: 'Mô tả ngắn gọn về bài viết 2',
        content: '''
        Nội dung chi tiết bài viết 2.
        
        - Đoạn 1
        - Đoạn 2
        - Đoạn 3
        ''',
        image: 'assets/images/img1.jpg',
      ),
      Post(
        title: 'Bài viết 3',
        description: 'Mô tả ngắn gọn về bài viết 3',
        content: '''
        Nội dung chi tiết bài viết 3.
        
        - Đoạn 1
        - Đoạn 2
        - Đoạn 3
        ''',
        image: 'assets/images/img1.jpg',
      ),
      Post(
        title: 'Bài viết 4',
        description: 'Mô tả ngắn gọn về bài viết 4',
        content: '''
        Nội dung chi tiết bài viết 4.
        
        - Đoạn 1
        - Đoạn 2
        - Đoạn 3
        ''',
        image: 'assets/images/img1.jpg',
      ),
      Post(
        title: 'Bài viết 5',
        description: 'Mô tả ngắn gọn về bài viết 5',
        content: '''
        Nội dung chi tiết bài viết 5.
        
        - Đoạn 1
        - Đoạn 2
        - Đoạn 3
        ''',
        image: 'assets/images/img1.jpg',
      ),
      Post(
        title: 'Bài viết 6',
        description: 'Mô tả ngắn gọn về bài viết 6',
        content: '''
        Nội dung chi tiết bài viết 6.
        
        - Đoạn 1
        - Đoạn 2
        - Đoạn 3
        ''',
        image: 'assets/images/img1.jpg',
      ),
      Post(
        title: 'Bài viết 7',
        description: 'Mô tả ngắn gọn về bài viết 7',
        content: '''
        Nội dung chi tiết bài viết 7.
        
        - Đoạn 1
        - Đoạn 2
        - Đoạn 3
        ''',
        image: 'assets/images/img1.jpg',
      ),
      Post(
        title: 'Bài viết 8',
        description: 'Mô tả ngắn gọn về bài viết 8',
        content: '''
        Nội dung chi tiết bài viết 8.
        
        - Đoạn 1
        - Đoạn 2
        - Đoạn 3
        ''',
        image: 'assets/images/img1.jpg',
      ),
      Post(
        title: 'Bài viết 9',
        description: 'Mô tả ngắn gọn về bài viết 9',
        content: '''
        Nội dung chi tiết bài viết 9.
        
        - Đoạn 1
        - Đoạn 2
        - Đoạn 3
        ''',
        image: 'assets/images/img1.jpg',
      ),
      Post(
        title: 'Bài viết 10',
        description: 'Mô tả ngắn gọn về bài viết 10',
        content: '''
        Nội dung chi tiết bài viết 10.
        
        - Đoạn 1
        - Đoạn 2
        - Đoạn 3
        ''',
        image: 'assets/images/img1.jpg',
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Trang chủ'),
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: posts.length,
        itemBuilder: (context, index) {
          final post = posts[index];

          return Card(
            margin: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 6,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: ListTile(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => PostDetailPage(post: post),
                  ),
                );
              },
              leading: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.asset(
                  post.image,
                  width: 60,
                  height: 60,
                  fit: BoxFit.cover,
                ),
              ),
              title: Text(
                post.title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: Text(post.description),
            ),
          );
        },
      ),
    );
  }
}