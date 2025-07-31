import 'package:flutter/material.dart';
import '../data/bible_facts_data.dart';
import '../models/bible_fact.dart';
import '../widgets/fact_card.dart';
import 'fact_detail_screen.dart';

class FavoritesScreen extends StatefulWidget {
  @override
  _FavoritesScreenState createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  @override
  Widget build(BuildContext context) {
    List<BibleFact> favoriteFacts = BibleFactsData.getFavoriteFacts();

    return SafeArea(
      child: Column(
        children: [
          // Header
          Container(
            padding: EdgeInsets.all(20),
            color: Color(0xFF8B1538),
            child: Row(
              children: [
                Icon(Icons.arrow_back, color: Colors.white),
                SizedBox(width: 15),
                Text(
                  'Favorites',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),

          // Content
          Padding(
            padding: EdgeInsets.all(20),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Explore hidden gems from the Scriptures.',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey[700],
                ),
              ),
            ),
          ),

          Expanded(
            child: favoriteFacts.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.favorite_border,
                          size: 80,
                          color: Colors.grey[400],
                        ),
                        SizedBox(height: 20),
                        Text(
                          'No favorite facts yet',
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.grey[600],
                          ),
                        ),
                        SizedBox(height: 10),
                        Text(
                          'Start adding facts to your favorites!',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[500],
                          ),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    itemCount: favoriteFacts.length,
                    itemBuilder: (context, index) {
                      BibleFact fact = favoriteFacts[index];
                      return FactCard(
                        fact: fact,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => FactDetailScreen(fact: fact),
                            ),
                          );
                        },
                        onFavoriteToggle: () async {
                          await BibleFactsData.toggleFavorite(fact);
                          setState(() {});
                        },
                        index: index,
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}