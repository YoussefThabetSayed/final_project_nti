import 'package:flutter/material.dart';


class BookDetailsScreen extends StatelessWidget {
  const BookDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
    
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'book details',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1F2937),
          ),
        ),
        
      ),
    
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
    
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Book Image
            ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: Image.network(
                'https://your-image-url.com/book.jpg',
                width: 90,
                height: 120,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: 90,
                    height: 120,
                    color: const Color(0xFF2563EB),
                    child: const Icon(
                      Icons.menu_book,
                      color: Colors.white,
                      size: 40,
                    ),
                  );
                },
              ),
            ),
    
            const SizedBox(height: 14),
    
            // Category
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 4,
              ),
              decoration: BoxDecoration(
                color: const Color(0xFFEAF2FF),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Text(
                'Great Book by Ma\'at',
                style: TextStyle(fontSize: 12, color: Color(0xFF2563EB)),
              ),
            ),
    
            const SizedBox(height: 10),
    
            // Book Title
            const Text(
              'Great Book without a Title',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
                color: Color(0xFF111827),
              ),
            ),
    
            const SizedBox(height: 5),
    
            // Author
            const Text(
              'Dr. Ma\'at Ibrahim',
              style: TextStyle(fontSize: 13, color: Color(0xFF9CA3AF)),
            ),
    
            const SizedBox(height: 10),
    
            // Description Box
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFFAFBFC),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: const Color(0xFFE5E7EB)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'Description about the teacher',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF374151),
                    ),
                  ),
    
                  SizedBox(height: 10),
    
                  Text(
                    'He is a charismatic and global figure, a renowned Egyptian scholar, a great diplomat, and the head of general intelligence.',
                   
                    style: TextStyle(
                      fontSize: 12,
                      height: 1.7,
                      color: Color(0xFF6B7280),
                    ),
                  ),
                ],
              ),
            ),
    
            const SizedBox(height: 20),
    
            // Favorite Button
            Container(
              width: double.infinity,
              height: 48,
              decoration: BoxDecoration(
                color: const Color(0xFFFFF1F2),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: const Color(0xFFFBCDD5)),
              ),
              child: TextButton(
                onPressed: () {},
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Text(
                      'In Favorites',
                      style: TextStyle(
                        color: Color(0xFFDB2850),
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                    SizedBox(width: 8),
                    Icon(Icons.favorite, color: Color(0xFFDB2850), size: 18),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
