import 'package:flutter/material.dart';

class CategoryCard extends StatelessWidget {
  final String category;
  final VoidCallback onTap;

  CategoryCard({required this.category, required this.onTap});

  @override
  Widget build(BuildContext context) {
    Color cardColor = _getCategoryColor(category);
    return Container(
      width: 90,
      height: 35, // Reduced overall card height
      margin: EdgeInsets.only(right: 10),
      child: Card(
        elevation: 1.5,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(10),
          child: Container(
            padding: EdgeInsets.symmetric(vertical: 2, horizontal: 6), // Keep original padding
            decoration: BoxDecoration(
              color: cardColor,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  _getCategoryIcon(category),
                  size: 20, // Keep original icon size
                  color: Colors.white,
                ),
                SizedBox(height: 2), // Keep original spacing
                Flexible(
                  child: Text(
                    category,
                    style: TextStyle(
                      fontSize: 9, // Keep original font size
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                    textAlign: TextAlign.center,
                    maxLines: 2, // Keep original maxLines
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  IconData _getCategoryIcon(String category) {
    switch (category.toLowerCase()) {
      case 'old testament':
        return Icons.menu_book;
      case 'new testament':
        return Icons.auto_stories;
      case 'jesus\' teaching':
        return Icons.school;
      case 'psalms':
        return Icons.music_note;
      case 'prophecies':
        return Icons.visibility;
      case 'miracles':
        return Icons.auto_fix_high;
      default:
        return Icons.book;
    }
  }

  Color _getCategoryColor(String category) {
    switch (category.toLowerCase()) {
      case 'old testament':
        return Colors.indigo;
      case 'new testament':
        return Colors.deepPurple;
      case 'jesus\' teaching':
        return Colors.blue;
      case 'psalms':
        return Colors.green;
      case 'prophecies':
        return Colors.orange;
      case 'miracles':
        return Colors.teal;
      default:
        return Colors.grey;
    }
  }
}
