import 'package:flutter/material.dart';
import 'package:freelance/browse_projects_screen.dart';
import 'dart:async';
import 'hire_now.dart';
import 'all_categories_screen.dart';
import 'stacked_cards.dart';


class FreelancerScreen extends StatefulWidget {
  const FreelancerScreen({super.key});

  @override
  _FreelancerScreenState createState() => _FreelancerScreenState();
}

class _FreelancerScreenState extends State<FreelancerScreen> {
  int _selectedIndex = 0;
  int _selectedCategoryIndex = -1;
  final PageController _pageController = PageController(viewportFraction: 0.9);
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
        MaterialPageRoute(builder: (context) => const ProjectBrowseDrawerScreen()),
      );
    } else {
      setState(() {
        _selectedIndex = index;
      });
    }
  }


  
  Widget _buildStatCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required List<Color> gradientColors,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 6),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          colors: gradientColors,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: gradientColors.last.withOpacity(0.3),
            blurRadius: 10,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Colors.white, size: 32),
          const SizedBox(height: 10),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 13,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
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
                Text("I'm a Freelancer", style: TextStyle(color: Color.fromARGB(255, 186, 19, 19), fontSize: 12)),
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
                hintText: "Search projects..",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
            const SizedBox(height: 16),
           // Stat Cards Grid
          
  Row(
              children: [
                Expanded(
                  child: AnimatedStatCard(
                    delayMilliseconds: 0,
                    child: _buildStatCard(
                      title: "Total Earnings",
                      subtitle: "₹85,000",
                      icon: Icons.currency_rupee,
                      color: Colors.transparent,
                      gradientColors: [Color(0xFF00C6FF), Color(0xFF0072FF)],
                    ),
                  ),
                ),
                Expanded(
                  child: AnimatedStatCard(
                    delayMilliseconds: 200,
                    child: _buildStatCard(
                      title: "Active Bids",
                      subtitle: "8",
                      icon: Icons.upload,
                      color: Colors.transparent,
                      gradientColors: [Color(0xFF232526), Color(0xFF414345)],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: AnimatedStatCard(
                    delayMilliseconds: 400,
                    child: _buildStatCard(
                      title: "Ongoing",
                      subtitle: "5 Projects",
                      icon: Icons.sync,
                      color: Colors.transparent,
                      gradientColors: [Color(0xFF8E2DE2), Color(0xFF4A00E0)],
                    ),
                  ),
                ),
                Expanded(
                  child: AnimatedStatCard(
                    delayMilliseconds: 600,
                    child: _buildStatCard(
                      title: "Completed",
                      subtitle: "23 Projects",
                      icon: Icons.check_circle,
                      color: Colors.transparent,
                      gradientColors: [Color(0xFFFFA726), Color(0xFFFF7043)],
                    ),
                  ),
                ),
              ],
            ),


            

        




const SizedBox(height: 10),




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
            Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text("Suggested Jobs", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        TextButton(onPressed: () {}, child: const Text("See all")),
      ],
    ),
    const SizedBox(height: 10),

   SizedBox(
  height: 400, 
  child: SwipeStackedCards(),
),

  ],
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
                colors: [Color(0xFF8E2DE2), Color.fromARGB(255, 107, 188, 236)],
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


class AnimatedStatCard extends StatefulWidget {
  final Widget child;
  final int delayMilliseconds;

  const AnimatedStatCard({
    Key? key,
    required this.child,
    this.delayMilliseconds = 0,
  }) : super(key: key);

  @override
  _AnimatedStatCardState createState() => _AnimatedStatCardState();
}

class _AnimatedStatCardState extends State<AnimatedStatCard> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.2),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeIn,
    );

    Future.delayed(Duration(milliseconds: widget.delayMilliseconds), () {
      if (mounted) _controller.forward();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SlideTransition(
      position: _slideAnimation,
      child: FadeTransition(
        opacity: _fadeAnimation,
        child: widget.child,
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
