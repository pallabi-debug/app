// data/bible_facts_data.dart
import '../models/bible_fact.dart';

class BibleFactsData {
  static List<String> dailyQuotes = [
    "For God so loved the world that he gave his one and only Son, that whoever believes in him shall not perish but have eternal life. - John 3:16",
    "Trust in the Lord with all your heart and lean not on your own understanding. - Proverbs 3:5",
    "I can do all this through him who gives me strength. - Philippians 4:13",
    "The Lord is my shepherd, I lack nothing. - Psalm 23:1",
    "Be strong and courageous. Do not be afraid; do not be discouraged. - Joshua 1:9",
    "Cast all your anxiety on him because he cares for you. - 1 Peter 5:7",
    "And we know that in all things God works for the good of those who love him. - Romans 8:28",
    "The Lord your God is with you, the Mighty Warrior who saves. - Zephaniah 3:17",
    "Peace I leave with you; my peace I give you. - John 14:27",
    "But those who hope in the Lord will renew their strength. - Isaiah 40:31"
  ];

  static List<String> categories = [
    "Old Testament",
    "New Testament",
    "Jesus' Teaching",
    "Psalms",
    "Prophecies",
    "Miracles"
  ];

  static List<BibleFact> facts = [
    BibleFact(
      id: "1",
      heading: "The Ten Commandments",
      bookChapterVerse: "Exodus 20:1-17",
      shortDescription: "God's fundamental laws for humanity",
      fullContent: "The Ten Commandments are a set of biblical principles relating to ethics and worship that play a fundamental role in Judaism and Christianity. They include instructions to worship only God, to honor one's parents, and to keep the sabbath, as well as prohibitions against idolatry, blasphemy, murder, adultery, theft, dishonesty, and coveting.",
      category: "Old Testament",
      imageAsset: "assets/ten_commandments.png",
    ),
    BibleFact(
      id: "2",
      heading: "The Lord's Prayer",
      bookChapterVerse: "Matthew 6:9-13",
      shortDescription: "Jesus teaches how to pray",
      fullContent: "The Lord's Prayer is a central Christian prayer that Jesus taught his disciples. It begins with 'Our Father in heaven, hallowed be your name' and covers themes of reverence for God, daily provision, forgiveness, and protection from evil. This prayer serves as a model for all Christian prayer.",
      category: "Jesus' Teaching",
      imageAsset: "assets/lords_prayer.png",
    ),
    BibleFact(
      id: "3",
      heading: "The Beatitudes",
      bookChapterVerse: "Matthew 5:3-12",
      shortDescription: "Blessings from the Sermon on the Mount",
      fullContent: "The Beatitudes are eight blessings recounted by Jesus in the Sermon on the Mount. They describe the characteristics of the people of the kingdom of heaven, beginning with 'Blessed are the poor in spirit' and including those who mourn, are meek, hunger for righteousness, are merciful, pure in heart, peacemakers, and persecuted.",
      category: "Jesus' Teaching",
      imageAsset: "assets/beatitudes.png",
    ),
    BibleFact(
      id: "4",
      heading: "Creation Story",
      bookChapterVerse: "Genesis 1:1-31",
      shortDescription: "God creates the world in seven days",
      fullContent: "The creation narrative describes how God created the heavens and the earth in six days and rested on the seventh. Each day brought forth different aspects of creation: light, sky, land and vegetation, celestial bodies, sea creatures and birds, land animals and humans, culminating in God's rest on the sabbath.",
      category: "Old Testament",
      imageAsset: "assets/creation.png",
    ),
    BibleFact(
      id: "5",
      heading: "The Great Commission",
      bookChapterVerse: "Matthew 28:16-20",
      shortDescription: "Jesus' final command to disciples",
      fullContent: "The Great Commission is Jesus' instruction to his disciples to spread his teachings to all nations. Jesus commands them to 'go and make disciples of all nations, baptizing them in the name of the Father and of the Son and of the Holy Spirit, and teaching them to obey everything I have commanded you.'",
      category: "New Testament",
      imageAsset: "assets/great_commission.png",
    ),
    BibleFact(
      id: "6",
      heading: "Psalm 23",
      bookChapterVerse: "Psalm 23:1-6",
      shortDescription: "The Lord is my shepherd",
      fullContent: "Psalm 23 is one of the most beloved chapters in the Bible, describing God as a caring shepherd. It speaks of green pastures, still waters, restoration of the soul, walking through the valley of the shadow of death without fear, and dwelling in the house of the Lord forever.",
      category: "Psalms",
      imageAsset: "assets/psalm23.png",
    ),
  ];

  static String getTodayQuote() {
    int dayOfYear = DateTime.now().difference(DateTime(DateTime.now().year, 1, 1)).inDays;
    return dailyQuotes[dayOfYear % dailyQuotes.length];
  }

  static List<BibleFact> getTrendingFacts() {
    return facts.take(4).toList();
  }

  static List<BibleFact> getFactsByCategory(String category) {
    return facts.where((fact) => fact.category == category).toList();
  }

  static List<BibleFact> getFavoriteFacts() {
    return facts.where((fact) => fact.isFavorite).toList();
  }

  static List<BibleFact> searchFacts(String query) {
    return facts.where((fact) => 
      fact.heading.toLowerCase().contains(query.toLowerCase()) ||
      fact.bookChapterVerse.toLowerCase().contains(query.toLowerCase()) ||
      fact.shortDescription.toLowerCase().contains(query.toLowerCase())
    ).toList();
  }
}