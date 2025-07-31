import 'package:flutter/material.dart';
import '../data/bible_facts_data.dart';
import '../models/bible_fact.dart';
import '../widgets/fact_card.dart';
import 'fact_detail_screen.dart';

class CategoryFactsScreen extends StatefulWidget {
  final String category;

  CategoryFactsScreen({required this.category});

  @override
  _CategoryFactsScreenState createState() => _CategoryFactsScreenState();
}

class _CategoryFactsScreenState extends State<CategoryFactsScreen> {
  @override
  Widget build(BuildContext context) {
    List<BibleFact> categoryFacts = BibleFactsData.getFactsByCategory(widget.category);

    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Container(
              padding: EdgeInsets.all(20),
              color: Color(0xFF8B1538),
              child: Row(
                children: [
                  IconButton(
                    icon: Icon(Icons.arrow_back, color: Colors.white),
                    onPressed: () => Navigator.pop(context),
                  ),
                  SizedBox(width: 10),
                  Text(
                    widget.category,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),

            // Facts List
            Expanded(
              child: categoryFacts.isEmpty
                  ? Center(
                      child: Text(
                        'No facts available in this category',
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.grey[600],
                        ),
                      ),
                    )
                  : ListView.builder(
                      padding: EdgeInsets.all(20),
                      itemCount: categoryFacts.length,
                      itemBuilder: (context, index) {
                        BibleFact fact = categoryFacts[index];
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
      ),
    );
  }
}