import 'package:flutter/material.dart';

class GigDetailScreen extends StatelessWidget {
  const GigDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F9F9),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: const BackButton(color: Colors.black),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Banner with images and indicators
            SizedBox(
              height: 280,
              child: Stack(
                children: [
                  PageView(
                    children: [
                      Image.asset('assets/ui1.png', fit: BoxFit.cover),
                      Image.asset('assets/ui2.png', fit: BoxFit.cover),
                    ],
                  ),
                  Positioned(
                    bottom: 8,
                    left: 0,
                    right: 0,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(
                        2,
                        (index) => Container(
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          width: 8,
                          height: 8,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: index == 0 ? Colors.black : Colors.grey,
                          ),
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ),

            // Details container
            Container(
              padding: const EdgeInsets.all(16),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Mobile UI UX design or app UI UX design",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: const [
                      Icon(Icons.star, color: Colors.amber, size: 16),
                      SizedBox(width: 4),
                      Text("5.0 (520 Reviews)", style: TextStyle(color: Colors.grey)),
                      Spacer(),
                      Icon(Icons.favorite, color: Color(0xFFFF4B2B)),
                      SizedBox(width: 4),
                      Text("807", style: TextStyle(color: Colors.grey)),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Seller Info
                  Row(
                    children: [
                      const CircleAvatar(
                        radius: 20,
                        backgroundImage: AssetImage('assets/william.png'),
                      ),
                      const SizedBox(width: 10),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text("William Liam", style: TextStyle(fontWeight: FontWeight.bold)),
                          Text("Seller Level - 1", style: TextStyle(color: Color(0xFFFF4B2B))),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  const Text("Details", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 8),
                  const Text(
                    "Lorem ipsum dolor sit amet consectetur. Tortor sapien aliquam amet elit. Quis varius amet gravida molestie rhoncus. Read More...",
                    style: TextStyle(color: Colors.grey),
                  ),
                  const SizedBox(height: 24),

                  const Text("Price", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 12),

                  Container(
                    decoration: BoxDecoration(
                      color: Colors.grey[100],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: DefaultTabController(
                      length: 3,
                      child: Column(
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [Color(0xFFFF416C), Color(0xFFFF4B2B)],
                              ),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const TabBar(
                              labelColor: Colors.white,
                              unselectedLabelColor: Colors.black,
                              indicator: BoxDecoration(
                                color: Colors.transparent,
                              ),
                              tabs: [
                                Tab(text: "Basic"),
                                Tab(text: "Standard"),
                                Tab(text: "Premium"),
                              ],
                            ),
                          ),
                          Container(
                            height: 360,
                            padding: const EdgeInsets.all(16),
                            child: TabBarView(
                              children: [
                                buildPriceCard("30", "6 pages", [
                                  [true, "3 Page/Screen"],
                                  [false, "2 Custom assets"],
                                  [true, "Responsive design"],
                                  [false, "Prototype"],
                                  [true, "Source file"],
                                ]),
                                buildPriceCard("60", "12 pages", [
                                  [true, "6 Page/Screen"],
                                  [true, "4 Custom assets"],
                                  [true, "Responsive design"],
                                  [true, "Prototype"],
                                  [true, "Source file"],
                                ]),
                                buildPriceCard("100", "Unlimited pages", [
                                  [true, "Unlimited Page/Screen"],
                                  [true, "10+ Custom assets"],
                                  [true, "Responsive design"],
                                  [true, "Prototype"],
                                  [true, "Source file"],
                                ]),
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Reviews Section
                  const Text("Reviews", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: const Color.fromARGB(255, 174, 50, 15)),
                        ),
                        child: const Text(
                          "4.9",
                          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color.fromARGB(255, 239, 134, 120)),
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Total 512 reviews", style: TextStyle(color: Color.fromARGB(255, 0, 0, 0))),
                          SizedBox(height: 4),
                        ],
                      )
                    ],
                  ),
                  const SizedBox(height: 12),
                  Column(
                    children: [
                      buildStarBar(5, 12),
                      buildStarBar(4, 5),
                      buildStarBar(3, 4),
                      buildStarBar(2, 2),
                      buildStarBar(1, 0),
                    ],
                  ),
                  const SizedBox(height: 16),
                  buildReviewCard("Abdul Korim", "4.9", "5, June 2023", "assets/avatar1.png"),
                  buildReviewCard("Ibne Riead", "5.0", "5, June 2023", "assets/avatar2.png",
                      icons: ['assets/icon11.png', 'assets/icon2.png', 'assets/icon3.png']),
                  const SizedBox(height: 16),
                  Center(
                    child: OutlinedButton(
                      onPressed: () {},
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      child: const Text("View all reviews"),
                    ),
                  ),

                  const SizedBox(height: 32),

                  // Order Button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(40),
                        ),
                        backgroundColor: Colors.transparent,
                        elevation: 0,
                      ).copyWith(
                         backgroundColor: MaterialStateProperty.all(Colors.transparent),
      foregroundColor: MaterialStateProperty.all(Colors.white),
                      ),
                      child: Ink(
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0xFFFF416C), Color(0xFFFF4B2B)],
                          ),
                          borderRadius: BorderRadius.circular(40),
                        ),
                        child: Container(
                          alignment: Alignment.center,
                          height: 50,
                          child: const Text(
                            "Hire Now",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  static Widget buildPriceCard(String price, String pages, List<List<dynamic>> features) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("\$$price", style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 22)),
        const SizedBox(height: 4),
        Text("I can design the website with $pages.", style: const TextStyle(fontSize: 14)),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: const [
            Row(
              children: [
                Icon(Icons.access_time, size: 16, color: Color(0xFFFF4B2B)),
                SizedBox(width: 4),
                Text("Delivery days", style: TextStyle(color: Colors.grey)),
                SizedBox(width: 4),
                Text("2 Days"),
              ],
            ),
            Row(
              children: [
                Icon(Icons.refresh, size: 16, color: Color(0xFFFF4B2B)),
                SizedBox(width: 4),
                Text("Revisions", style: TextStyle(color: Colors.grey)),
                SizedBox(width: 4),
                Text("Unlimited"),
              ],
            ),
          ],
        ),
        const SizedBox(height: 16),
        ...features.map((item) => buildFeatureRow(item[1], item[0])).toList(),
        const SizedBox(height: 16),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFFF4B2B),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
            child: const Text(
              "Select Offer",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ],
    );
  }

  static Widget buildFeatureRow(String feature, bool available) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(
            available ? Icons.check : Icons.close,
            size: 18,
            color: available ? const Color(0xFFFF4B2B) : Colors.grey,
          ),
          const SizedBox(width: 8),
          Text(
            feature,
            style: TextStyle(
              color: available ? Colors.black : Colors.grey,
              fontWeight: available ? FontWeight.normal : FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }

  static Widget buildStarBar(int stars, int count) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        children: [
          Row(
            children: List.generate(
              stars,
              (index) => const Icon(Icons.star, color: Colors.amber, size: 14),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: LinearProgressIndicator(
              value: count / 12,
              backgroundColor: Colors.grey[300],
              valueColor: const AlwaysStoppedAnimation<Color>(Color.fromARGB(255, 234, 146, 124)),
            ),
          ),
        ],
      ),
    );
  }

  static Widget buildReviewCard(String name, String rating, String date, String imagePath,
      {List<String>? icons}) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: const Color(0xFFF9F9F9),
        boxShadow: [
          BoxShadow(color: Colors.grey.shade200, blurRadius: 6, offset: const Offset(0, 2)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(radius: 20, backgroundImage: AssetImage(imagePath)),
              const SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
                  Row(
                    children: [
                      const Icon(Icons.star, size: 14, color: Colors.amber),
                      const SizedBox(width: 4),
                      Text(rating),
                    ],
                  )
                ],
              ),
              const Spacer(),
              Text(date, style: const TextStyle(color: Colors.grey)),
            ],
          ),
          const SizedBox(height: 8),
          const Text("Nibh nibh quis dolor in. Etiam cras nisi, turpis quisque diam"),
          if (icons != null) ...[
            const SizedBox(height: 8),
            SingleChildScrollView(
  scrollDirection: Axis.horizontal,
  child: Row(
    children: icons.map((icon) {
      return Padding(
        padding: const EdgeInsets.only(right: 8),
        child: Image.asset(icon, width: 50, height: 50),
      );
    }).toList(),
  ),
)      
          ]
        ],
      ),
    );
  }
}
