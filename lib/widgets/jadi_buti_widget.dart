import 'package:flutter/material.dart';
import '../screens/jadi_buti_detail_screen.dart';
import '../theme/app_theme.dart';
import 'ayur_ui.dart';

class JadiButiWidget extends StatefulWidget {
  const JadiButiWidget({super.key});

  @override
  State<JadiButiWidget> createState() => _JadiButiWidgetState();
}

class _JadiButiWidgetState extends State<JadiButiWidget> {
  final PageController _pageController = PageController(viewportFraction: 0.8);

  final List<Map<String, dynamic>> herbs = [
    {
      'name': 'Tulsi (Holy Basil)',
      'image': 'assets/images/tulsi.jpg',
      'description':
          'Tulsi is known for its powerful healing properties. It helps boost immunity, reduces stress, and supports respiratory health.',
      'subDesc': [
        '🌿 Boosts immunity',
        '🫁 Supports respiratory health',
        '🧘‍♀️ Reduces stress naturally',
      ],
    },
    {
      'name': 'Ashwagandha',
      'image': 'assets/images/ashwagandha.jpg',
      'description':
          'Ashwagandha enhances vitality, reduces anxiety, and supports hormonal balance. It is one of Ayurveda’s best adaptogens.',
      'subDesc': [
        '💪 Increases stamina & energy',
        '😌 Reduces anxiety & fatigue',
        '⚖️ Balances hormones',
      ],
    },
    {
      'name': 'Neem',
      'image': 'assets/images/neem.jpg',
      'description':
          'Neem detoxifies the blood, supports skin health, and has antibacterial and antiviral properties.',
      'subDesc': [
        '🩸 Purifies blood',
        '🌿 Fights bacteria & viruses',
        '✨ Promotes clear skin',
      ],
    },
    {
      'name': 'Turmeric',
      'image': 'assets/images/turmeric.jpg',
      'description':
          'Turmeric contains curcumin, a natural anti-inflammatory compound that supports joint health and immunity.',
      'subDesc': [
        '🔥 Reduces inflammation',
        '🦵 Supports joint health',
        '🛡️ Boosts immunity',
      ],
    },
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(
          title: "Jadi Buti Recommendations",
          subtitle: "Healing herbs from the Ayurvedic tradition",
          icon: Icons.local_florist,
        ),
        const SizedBox(height: 8),

        // 🌿 Swiping Herb Cards
        SizedBox(
          height: 250,
          child: PageView.builder(
            controller: _pageController,
            itemCount: herbs.length,
            itemBuilder: (context, index) {
              final herb = herbs[index];

              return AnimatedBuilder(
                animation: _pageController,
                builder: (context, child) {
                  double value = 1.0;
                  if (_pageController.position.haveDimensions) {
                    value = (_pageController.page! - index);
                    value = (1 - (value.abs() * 0.3)).clamp(0.0, 1.0);
                  }
                  return Center(
                    child: SizedBox(
                      height: Curves.easeOut.transform(value) * 230,
                      width: Curves.easeOut.transform(value) * 330,
                      child: child,
                    ),
                  );
                },
                child: GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => JadiButiDetailScreen(
                          name: herb['name']!,
                          image: herb['image']!,
                          description: herb['description']!,
                        ),
                      ),
                    );
                  },
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    clipBehavior: Clip.hardEdge,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(22),
                      border: Border.all(color: AppColors.sand, width: 2),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.primaryDark.withValues(alpha: 0.15),
                          blurRadius: 10,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        // Background Image
                        Image.asset(
                          herb['image']!,
                          fit: BoxFit.cover,
                        ),
                        // Earthy overlay for text
                        Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                AppColors.primaryDark.withValues(alpha: 0.9),
                                Colors.transparent
                              ],
                              begin: Alignment.bottomCenter,
                              end: Alignment.topCenter,
                            ),
                          ),
                        ),
                        Positioned(
                          top: 12,
                          right: 12,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: AppColors.saffron,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: const Text(
                              "Herb",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                        // Text Content
                        Align(
                          alignment: Alignment.bottomLeft,
                          child: Padding(
                            padding: const EdgeInsets.all(14.0),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  herb['name']!,
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleLarge
                                      ?.copyWith(
                                        color: Colors.white,
                                        fontSize: 20,
                                      ),
                                ),
                                const SizedBox(height: 6),
                                ...List.generate(
                                  (herb['subDesc'] as List<String>).length,
                                  (i) => Text(
                                    herb['subDesc'][i],
                                    style: TextStyle(
                                      color:
                                          Colors.white.withValues(alpha: 0.85),
                                      fontSize: 13,
                                      height: 1.3,
                                    ),
                                  ),
                                ),
                              ],
                            ),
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
      ],
    );
  }
}
