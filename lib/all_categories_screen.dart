import 'package:flutter/material.dart';

void main() => runApp(MaterialApp(home: AllCategoriesScreen()));

class AllCategoriesScreen extends StatefulWidget {
  const AllCategoriesScreen({super.key});

  @override
  State<AllCategoriesScreen> createState() => _AllCategoriesScreenState();
}

class _AllCategoriesScreenState extends State<AllCategoriesScreen> {
  final List<Map<String, dynamic>> categories = [
    {
      "title": "Graphics Design",
      "subtitle": "Related all categories",
      "icon": Icons.design_services,
      "color": Colors.green,
      "subcategories": [
        "Logo Design",
        "Brand Style Guides",
        "Fonts & Typography",
        "Business Cards & Stationery"
      ]
    },
    {
      "title": "Video Editing",
      "subtitle": "Related all categories",
      "icon": Icons.video_call,
      "color": Colors.blue,
      "subcategories": [
        "YouTube Editing",
        "Reels & Shorts",
        "Color Grading",
        "Animations"
      ]
    },
    {
      "title": "Digital Marketing",
      "subtitle": "Related all categories",
      "icon": Icons.campaign,
      "color": Colors.orange,
      "subcategories": [
        "Social Media Ads",
        "SEO",
        "Email Campaigns",
        "Affiliate Marketing"
      ]
    },
    {
      "title": "Business",
      "subtitle": "Related all categories",
      "icon": Icons.business_center,
      "color": Colors.red,
      "subcategories": [
        "Business Plans",
        "Consulting",
        "Market Research",
        "Pitch Decks"
      ]
    },
    {
      "title": "Programming",
      "subtitle": "Related all categories",
      "icon": Icons.code,
      "color": Colors.cyan,
      "subcategories": [
        "Web Development",
        "App Development",
        "Bug Fixing",
        "Scripts & Automation"
      ]
    },
    {
      "title": "Lifestyle",
      "subtitle": "Related all categories",
      "icon": Icons.self_improvement,
      "color": Colors.pink,
      "subcategories": [
        "Life Coaching",
        "Fitness Advice",
        "Astrology",
        "Cooking Recipes"
      ]
    },
    {
      "title": "Photography",
      "subtitle": "Related all categories",
      "icon": Icons.camera_alt,
      "color": Colors.brown,
      "subcategories": [
        "Photo Editing",
        "Product Photography",
        "Real Estate Photography",
        "Background Removal"
      ]
    },
    {
      "title": "Education & Tutoring",
      "subtitle": "Related all categories",
      "icon": Icons.school,
      "color": Colors.teal,
      "subcategories": [
        "Online Tutoring",
        "Language Lessons",
        "Test Prep",
        "Homework Help"
      ]
    },
  ];

  final Set<int> _expandedIndices = {};

  void _toggleExpanded(int index) {
    setState(() {
      if (_expandedIndices.contains(index)) {
        _expandedIndices.remove(index);
      } else {
        _expandedIndices.add(index);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("All Categories", style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        leading: const BackButton(color: Colors.black),
        elevation: 0,
      ),
      backgroundColor: const Color(0xFFF5F6FA),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final cat = categories[index];
          final isExpanded = _expandedIndices.contains(index);
          return Column(
            children: [
              GestureDetector(
                onTap: () => _toggleExpanded(index),
                child: Container(
                  padding: const EdgeInsets.all(12),
                  margin: const EdgeInsets.only(bottom: 8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4)],
                  ),
                  child: Row(
                    children: [
                      CircleAvatar(
                        backgroundColor: cat['color'].withOpacity(0.1),
                        child: Icon(cat['icon'], color: cat['color']),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(cat['title'], style: const TextStyle(fontWeight: FontWeight.bold)),
                            Text(cat['subtitle'], style: const TextStyle(color: Colors.grey)),
                          ],
                        ),
                      ),
                      Icon(
                        isExpanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                        color: Colors.grey,
                      ),
                    ],
                  ),
                ),
              ),
              AnimatedCrossFade(
                firstChild: const SizedBox.shrink(),
                secondChild: Column(
                  children: List.generate(
                    (cat["subcategories"] as List).length,
                    (i) => Container(
                      margin: const EdgeInsets.only(left: 48, bottom: 8),
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF0F0F0),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.arrow_right, color: Colors.grey),
                          const SizedBox(width: 8),
                          Text(cat["subcategories"][i]),
                        ],
                      ),
                    ),
                  ),
                ),
                crossFadeState:
                    isExpanded ? CrossFadeState.showSecond : CrossFadeState.showFirst,
                duration: const Duration(milliseconds: 300),
              ),
            ],
          );
        },
      ),
    );
  }
}
