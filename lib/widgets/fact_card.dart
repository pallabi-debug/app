// widgets/fact_card.dart
import 'package:flutter/material.dart';
import '../models/bible_fact.dart';

class FactCard extends StatelessWidget {
  final BibleFact fact;
  final VoidCallback onTap;
  final VoidCallback onFavoriteToggle;
  final int index; // Add index parameter to determine color

  FactCard({
    required this.fact,
    required this.onTap,
    required this.onFavoriteToggle,
    required this.index, // Make index required
  });

  // Define color combinations
  static const List<Map<String, dynamic>> colorThemes = [
    {
      'background': Color(0xFFE8F5E8),
      'icon': Color(0xFF2E7D32),
      'iconBg': Color(0xFFC8E6C9),
    },
    {
      'background': Color(0xFFE3F2FD),
      'icon': Color(0xFF1565C0),
      'iconBg': Color(0xFFBBDEFB),
    },
    {
      'background': Color(0xFFFFF3E0),
      'icon': Color(0xFFE65100),
      'iconBg': Color(0xFFFFCC02),
    },
    {
      'background': Color(0xFFF3E5F5),
      'icon': Color(0xFF7B1FA2),
      'iconBg': Color(0xFFE1BEE7),
    },
    {
      'background': Color(0xFFFFEBEE),
      'icon': Color(0xFFC62828),
      'iconBg': Color(0xFFFFCDD2),
    },
    {
      'background': Color(0xFFE0F2F1),
      'icon': Color(0xFF00695C),
      'iconBg': Color(0xFFB2DFDB),
    },
    {
      'background': Color(0xFFF9FBE7),
      'icon': Color(0xFF689F38),
      'iconBg': Color(0xFFDCEDC8),
    },
    {
      'background': Color(0xFFFFF8E1),
      'icon': Color(0xFFF57F17),
      'iconBg': Color(0xFFFFF59D),
    },
    {
      'background': Color(0xFFEDE7F6),
      'icon': Color(0xFF512DA8),
      'iconBg': Color(0xFFD1C4E9),
    },
    {
      'background': Color(0xFFE8EAF6),
      'icon': Color(0xFF303F9F),
      'iconBg': Color(0xFFC5CAE9),
    },
  ];

  @override
  Widget build(BuildContext context) {
    // Get color theme based on index
    final colorTheme = colorThemes[index % colorThemes.length];
    
    return Container(
      margin: EdgeInsets.only(bottom: 15),
      child: Card(
        elevation: 2,
        color: colorTheme['background'],
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(15),
          child: Padding(
            padding: EdgeInsets.all(15),
            child: Row(
              children: [
                // Image placeholder with themed colors
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: colorTheme['iconBg'],
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    Icons.auto_stories,
                    color: colorTheme['icon'],
                    size: 30,
                  ),
                ),
                SizedBox(width: 15),
                
                // Content
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        fact.heading,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      SizedBox(height: 5),
                      Text(
                        fact.bookChapterVerse,
                        style: TextStyle(
                          fontSize: 14,
                          color: colorTheme['icon'],
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        fact.shortDescription,
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey[700],
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                
                // Favorite button
                IconButton(
                  onPressed: onFavoriteToggle,
                  icon: Icon(
                    fact.isFavorite ? Icons.favorite : Icons.favorite_border,
                    color: fact.isFavorite ? Colors.red : Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}