import 'package:flutter/material.dart';

class SwipeStackedCards extends StatefulWidget {
  const SwipeStackedCards({super.key});

  @override
  State<SwipeStackedCards> createState() => _SwipeStackedCardsState();
}

class _SwipeStackedCardsState extends State<SwipeStackedCards>
    with TickerProviderStateMixin {
  final List<Map<String, String>> jobCards = [
    {
      'company': 'OpenAI',
      'title': 'AI Researcher',
      'salary': '\$120k - \$150k',
    },
    {
      'company': 'Google',
      'title': 'Flutter Developer',
      'salary': '\$100k - \$130k',
    },
    {
      'company': 'Amazon',
      'title': 'Cloud Engineer',
      'salary': '\$110k - \$140k',
    },
    {
      'company': 'Netflix',
      'title': 'Product Designer',
      'salary': '\$90k - \$120k',
    },
    {
      'company': 'Tesla',
      'title': 'Software Architect',
      'salary': '\$130k - \$160k',
    },
  ];

  final List<Color> cardColors = [
    const Color(0xFF6C63FF),
    const Color(0xFF00BFA6),
    const Color(0xFFFF6584),
    const Color(0xFF4DD0E1),
    const Color(0xFF9575CD),
  ];

  late AnimationController _slideController;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _opacityAnimation;

  bool isAnimating = false;
  bool swipeLeft = true;

  @override
  void initState() {
    super.initState();
    _slideController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );

    _slideAnimation = Tween<Offset>(
      begin: Offset.zero,
      end: const Offset(-2.0, 0),
    ).animate(CurvedAnimation(
      parent: _slideController,
      curve: Curves.easeOut,
    ));

    _opacityAnimation =
        Tween<double>(begin: 1, end: 0).animate(_slideController);
  }

  void _triggerSwipe(bool left) {
    if (isAnimating) return;

    swipeLeft = left;

    _slideAnimation = Tween<Offset>(
      begin: Offset.zero,
      end: left ? const Offset(-2.0, 0) : const Offset(2.0, 0),
    ).animate(CurvedAnimation(
      parent: _slideController,
      curve: Curves.easeOut,
    ));

    setState(() => isAnimating = true);
    _slideController.forward().then((_) {
      setState(() {
        final card = jobCards.removeAt(0);
        jobCards.add(card);

        final color = cardColors.removeAt(0);
        cardColors.add(color);

        isAnimating = false;
        _slideController.reset();
      });
    });
  }

  @override
  void dispose() {
    _slideController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: GestureDetector(
          onHorizontalDragEnd: (details) {
            if (details.primaryVelocity! < 0) {
              _triggerSwipe(true); // swipe left
            } else if (details.primaryVelocity! > 0) {
              _triggerSwipe(false); // swipe right
            }
          },
          child: SizedBox(
            width: 280,
            height: 380,
            child: Stack(
              clipBehavior: Clip.none,
              children: List.generate(jobCards.length, (i) {
                final index = jobCards.length - i - 1;
                final scale = 1 - (index * 0.04);
                final offsetY = index * 20.0;

                final card = jobCards[index];
                final color = cardColors[index % cardColors.length];

                if (index == 0 && isAnimating) {
                  return AnimatedBuilder(
                    animation: _slideController,
                    builder: (context, child) {
                      return SlideTransition(
                        position: _slideAnimation,
                        child: Opacity(
                          opacity: _opacityAnimation.value,
                          child: child,
                        ),
                      );
                    },
                    child: _buildCard(color, card),
                  );
                }

                return AnimatedPositioned(
                  duration: const Duration(milliseconds: 300),
                  top: offsetY,
                  left: 0,
                  right: 0,
                  child: AnimatedScale(
                    duration: const Duration(milliseconds: 300),
                    scale: scale,
                    child: _buildCard(color, card),
                  ),
                );
              }),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCard(Color color, Map<String, String> job) {
    return Container(
      height: 340,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(24),
        boxShadow: const [
          BoxShadow(color: Colors.black26, blurRadius: 12, offset: Offset(2, 4))
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Spacer(),
          Text(
            '💼 ${job['company']}',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '📌 ${job['title']}',
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '💰 ${job['salary']}',
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 16,
            ),
          ),
          const Spacer(),
          Align(
            alignment: Alignment.bottomRight,
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: color,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: () {
                // Action for See Details
              },
              icon: const Icon(Icons.arrow_forward),
              label: const Text("See details"),
            ),
          ),
        ],
      ),
    );
  }
}
