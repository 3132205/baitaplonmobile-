import 'package:flutter/material.dart';

// Model dữ liệu bài viết
class BeautyArticle {
  final String title;
  final String imageUrl;
  final String author;
  final String date;
  final String content;
  final String tag;

  BeautyArticle({
    required this.title,
    required this.imageUrl,
    required this.author,
    required this.date,
    required this.content,
    this.tag = "XU HƯỚNG MỚI", // Việt hóa tag
  });
}

class ArticleDetailScreen extends StatelessWidget {
  final BeautyArticle article;

  const ArticleDetailScreen({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      // Nút "Lưu bài viết" cố định ở góc dưới nếu cần
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: const Color(0xFFF2426E),
        child: const Icon(Icons.bookmark_border, color: Colors.white),
      ),
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 400,
            pinned: true,
            backgroundColor: const Color(0xFFF2426E),
            // Thêm các nút chức năng góc phải
            actions: [
              IconButton(
                icon: const CircleAvatar(
                  backgroundColor: Colors.white24,
                  child: Icon(Icons.share, color: Colors.white, size: 18),
                ),
                onPressed: () {},
              ),
              const SizedBox(width: 10),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Hero(
                tag: article.title,
                child: Image.network(
                  article.imageUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stack) => Container(color: Colors.grey[200]),
                ),
              ),
            ),
            leading: IconButton(
              icon: const CircleAvatar(
                backgroundColor: Colors.white,
                child: Icon(Icons.arrow_back_ios_new, color: Colors.black, size: 18),
              ),
              onPressed: () => Navigator.pop(context),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(25),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Nhãn phân loại bài viết
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF2426E).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: Text(
                      article.tag.toUpperCase(),
                      style: const TextStyle(color: Color(0xFFF2426E), fontWeight: FontWeight.bold, fontSize: 10),
                    ),
                  ),
                  const SizedBox(height: 15),
                  // Tiêu đề bài viết
                  Text(
                    article.title,
                    style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold, height: 1.3, letterSpacing: -0.5),
                  ),
                  const SizedBox(height: 20),
                  // Thông tin tác giả
                  Row(
                    children: [
                      const CircleAvatar(
                        radius: 15,
                        backgroundImage: NetworkImage('https://i.pravatar.cc/150?u=author'),
                      ),
                      const SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(article.author, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                          Text(article.date, style: const TextStyle(color: Colors.grey, fontSize: 12)),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 25),
                  const Divider(thickness: 1),
                  const SizedBox(height: 20),
                  // Nội dung bài viết
                  Text(
                    article.content,
                    textAlign: TextAlign.justify, // Căn lề đều hai bên cho chuyên nghiệp
                    style: const TextStyle(fontSize: 16, height: 1.8, color: Colors.black87, letterSpacing: 0.2),
                  ),
                  const SizedBox(height: 100),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}