import 'dart:async';
import 'package:flutter/material.dart';
import 'post_screen.dart';
import 'hire_now.dart';
import 'all_categories_screen.dart';
import 'profile.dart'; 


void main() => runApp(MyApp());
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: RoleSelectionScreen(),
    );
  }
}

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  _DashboardScreenState createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedIndex = 0;
  int _selectedCategoryIndex = -1;
  final PageController _pageController = PageController(viewportFraction: 0.9);
  int _currentPage = 0;
  late Timer _timer;

  final List<String> bannerImages = [
    'assets/image1.png',
    'assets/image2.png',
    'assets/image3.png',
    'assets/image4.png',
  ];

  final List<Map<String, dynamic>> categories = [
    {
      "title": "Graphics Design",
      "subtitle": "Related all categories",
      "icon": Icons.design_services,
      "color": Colors.green
    },
    {
      "title": "Video Editing",
      "subtitle": "Related all categories",
      "icon": Icons.video_call,
      "color": Colors.blue
    },
    {
      "title": "Digital Marketing",
      "subtitle": "Related all categories",
      "icon": Icons.campaign,
      "color": Colors.orange
    },
    {
      "title": "Business",
      "subtitle": "Related all categories",
      "icon": Icons.business_center,
      "color": Colors.red
    },
  ];

  final List<Map<String, dynamic>> topProfessionals = [
  {
    'image': 'assets/profile1.png',
    'name': 'Cody Fisher',
    'rating': 4.9,
    'reviews': 120,
    'role': 'website developer',
  },
  {
    'image': 'assets/profile2.png',
    'name': 'Jenny Wilson',
    'rating': 4.8,
    'reviews': 98,
    'role': 'UI/UX designer',
  },
 
];



  @override
  void initState() {
    super.initState();
    _startAutoScroll();
  }

  void _startAutoScroll() {
    _timer = Timer.periodic(const Duration(seconds: 3), (timer) {
      if (_currentPage < bannerImages.length - 1) {
        _currentPage++;
      } else {
        _currentPage = 0;
      }

      _pageController.animateToPage(
        _currentPage,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    _timer.cancel();
    super.dispose();
  }

  void _onItemTapped(int index) {
    if (index == 2) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const JobPostScreen()),
      );
    } else {
      setState(() {
        _selectedIndex = index;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      extendBody: true,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Row(
          children: [
            CircleAvatar(child: Icon(Icons.person)),
            SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Dharini ks", style: TextStyle(color: Colors.black, fontSize: 16)),
                Text("I'm a client", style: TextStyle(color:  Color.fromARGB(255, 186, 19, 19), fontSize: 12)),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications, color: Colors.black),
            onPressed: () {},
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              decoration: InputDecoration(
                hintText: "Search services",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
            const SizedBox(height: 16),
           SizedBox(
  height: 180, // slightly increased for lift effect
  child: PageView.builder(
    controller: _pageController,
    itemCount: bannerImages.length,
    onPageChanged: (index) {
      setState(() {
        _currentPage = index;
      });
    },
    itemBuilder: (context, index) {
      bool isCurrent = index == _currentPage;
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          transform: Matrix4.identity()
            ..translate(0.0, isCurrent ? -10.0 : 0.0)
            ..scale(isCurrent ? 1.05 : 1.0),
          curve: Curves.easeInOut,
          child: Center(
            child: Image.asset(
              bannerImages[index],
              fit: BoxFit.cover,
              width: 400,
            ),
          ),
        ),
      );
    },
  ),
),


const SizedBox(height: 10),


Row(
  mainAxisAlignment: MainAxisAlignment.center,
  children: List.generate(bannerImages.length, (index) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: const EdgeInsets.symmetric(horizontal: 4),
      width: _currentPage == index ? 12 : 8,
      height: _currentPage == index ? 12 : 8,
      decoration: BoxDecoration(
        color: _currentPage == index ? Colors.orange : Colors.grey[400],
        shape: BoxShape.circle,
      ),
    );
  }),
),

const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("Categories", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const AllCategoriesScreen()),
                    );
                  },
                  child: const Text("View All"),
                ),
              ],
            ),

        
            SizedBox(
              height: 80,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  var category = categories[index];
                  return AnimatedScale(
                    scale: _selectedCategoryIndex == index ? 1.05 : 1.0,
                    duration: const Duration(milliseconds: 200),
                    child: InkWell(
                      onTap: () {
                        setState(() {
                          _selectedCategoryIndex = index;
                        });
                      },
                      child: Container(
                        width: 160,
                        margin: const EdgeInsets.only(right: 10),
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: _selectedCategoryIndex == index
                                  ? Colors.black26
                                  : Colors.black12,
                              blurRadius: 5,
                            )
                          ],
                          border: _selectedCategoryIndex == index
                              ? Border.all(color: category['color'], width: 1.5)
                              : null,
                        ),
                        child: Row(
                          children: [
                            CircleAvatar(
                              backgroundColor: category['color'],
                              child: Icon(category['icon'], color: Colors.white),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(category['title'],
                                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                                  Text(category['subtitle'],
                                      style: const TextStyle(color: Colors.grey, fontSize: 11)),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("Ongoing Services", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                TextButton(onPressed: () {}, child: const Text("View All"))
              ],
            ),
            const ServiceCard(
              title: "Mobile UI UX design or app UI UX design.",
              milestones: "6/20",
              deadline: "02-06-2025",
              price: null,
              isHiring: false,
            ),
            const SizedBox(height: 20),
            const Text("Hiring Opportunities", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 10),
            const ServiceCard(
              title: "Mobile UI UX design or app UI UX design.",
              price: "\$30",
              isHiring: true,
            ),
            const SizedBox(height: 20),
Row(
  mainAxisAlignment: MainAxisAlignment.spaceBetween,
  children: [
    const Text("Top Professionals", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
    TextButton(onPressed: () {}, child: const Text("View All")),
  ],
),

SizedBox(
  height: 280,
  child: ListView.builder(
    scrollDirection: Axis.horizontal,
    itemCount: topProfessionals.length,
    itemBuilder: (context, index) {
      final pro = topProfessionals[index];
      return Container(
        width: 180,
        margin: const EdgeInsets.only(right: 12),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 6,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          children: [
            CircleAvatar(
              radius: 36,
              backgroundImage: AssetImage(pro['image']),
            ),
            const SizedBox(height: 10),
            Text(
              pro['name'],
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 6),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.star, color: Colors.amber, size: 18),
                const SizedBox(width: 4),
                Text(
                  "${pro['rating']} ",
                  style: const TextStyle(fontSize: 14),
                ),
                Text(
                  "(${pro['reviews']} Review)",
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              pro['role'],
              style: const TextStyle(fontSize: 13),
            ),
            const Spacer(),
            // ✅ Fixed Gradient Button
            Container(
              height: 36,
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFFFF5F6D), Color(0xFFFFC371)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(6),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 4,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  shadowColor: Colors.transparent,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(6),
                  ),
                  padding: EdgeInsets.zero,
                  
                ),
                child: const Text(
                  'Get in touch',
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      );
    },
  ),
),


const Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    SizedBox(height: 30),
    Text(
      "How Hiring Works",
      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
    ),
    SizedBox(height: 16),
    SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          HiringStepWidget(
            icon: Icons.post_add_outlined,
            title: "1. Post a job",
            description: "Tell us what you need done in seconds.",
          ),
          SizedBox(width: 20),
          HiringStepWidget(
            icon: Icons.person_search_outlined,
            title: "2. Choose freelancers",
            description: "Get your first bid in seconds and choose from the best.",
          ),
          SizedBox(width: 20),
          HiringStepWidget(
            icon: Icons.timer_outlined,
            title: "3. Track progress",
            description: "Chat with your freelancer and review their work 24/7.",
          ),
          SizedBox(width: 20),
          HiringStepWidget(
            icon: Icons.verified_user_outlined,
            title: "4. Pay safely",
            description: "Only pay when you're completely satisfied.",
          ),
        ],
      ),
    ),
  ],
)



          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.only(bottom: 20.0, left: 20.0, right: 20.0),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(30),
          child: Container(
            height: 70,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFFFF5F6D), Color(0xFFFFC371)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: BottomNavigationBar(
              backgroundColor: Colors.transparent,
              elevation: 0,
              type: BottomNavigationBarType.fixed,
              selectedItemColor: Colors.white,
              unselectedItemColor: Colors.white70,
              currentIndex: _selectedIndex,
              onTap: _onItemTapped,
              items: const [
                BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
                BottomNavigationBarItem(icon: Icon(Icons.grid_view), label: "Category"),
                BottomNavigationBarItem(icon: Icon(Icons.edit_document), label: "Post"),
                BottomNavigationBarItem(icon: Icon(Icons.bookmark), label: "My Orders"),
                BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class HiringStepWidget extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;

  const HiringStepWidget({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 160,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.white,
        border: Border.all(color: Colors.red.shade100),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(icon, size: 40, color: Colors.red),
          const SizedBox(height: 12),
          Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            description,
            style: const TextStyle(fontSize: 12, color: Colors.black54),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}


class ServiceCard extends StatelessWidget {
  final String title;
  final String? milestones;
  final String? deadline;
  final String? price;
  final bool isHiring;

  const ServiceCard({
    super.key,
    required this.title,
    this.milestones,
    this.deadline,
    this.price,
    required this.isHiring,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: isHiring
          ? () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                       const GigDetailScreen(),
                ),
              );
            }
          : null,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(12),
        height: 170,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: Colors.white,
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 6,
              offset: Offset(0, 3),
            )
          ],
        ),
        child: Row(
          children: [
            Column(
              children: [
                Stack(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.asset(
                        'assets/sample_ui.png',
                        height: 100,
                        width: 100,
                        fit: BoxFit.cover,
                      ),
                    ),
                    Positioned(
                      top: 6,
                      left: 6,
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(color: Colors.black12, blurRadius: 2),
                          ],
                        ),
                        child: const Icon(Icons.favorite_border,
                            size: 16, color: Colors.grey),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                const Row(
                  children: [
                    CircleAvatar(
                      radius: 14,
                      backgroundImage: AssetImage('assets/profile.jpg'),
                    ),
                    SizedBox(width: 6),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("William Liam",
                            style: TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 12)),
                        Text("Seller Level - 1",
                            style:
                                TextStyle(fontSize: 10, color: Colors.grey)),
                      ],
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 4.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                          fontSize: 15, fontWeight: FontWeight.bold),
                    ),
                    const Spacer(),
                    isHiring
                        ? Row(
                            children: [
                              const Icon(Icons.star,
                                  color: Colors.amber, size: 16),
                              const SizedBox(width: 4),
                              const Text("5.0 (520)",
                                  style: TextStyle(fontSize: 12)),
                              const Spacer(),
                              const Text("Price:",
                                  style: TextStyle(fontSize: 12)),
                              Text(
                                " $price",
                                style: const TextStyle(
                                  color: Colors.green,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          )
                        : Row(
                            children: [
                              if (milestones != null)
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text("Milestones achieved",
                                        style: TextStyle(
                                            color: Colors.green, fontSize: 12)),
                                    Text(
                                      milestones!,
                                      style: const TextStyle(
                                        color: Colors.green,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 14,
                                      ),
                                    ),
                                  ],
                                ),
                              const Spacer(),
                              if (deadline != null)
                                Text(
                                  "Deadline\n$deadline",
                                  textAlign: TextAlign.right,
                                  style: const TextStyle(
                                      color: Colors.red, fontSize: 12),
                                ),
                            ],
                          ),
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