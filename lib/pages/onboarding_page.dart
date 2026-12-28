import 'package:material_ui/material_ui.dart';
import '../widgets/my_button_widget.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final PageController controller = PageController();

  int currentPage = 0;

  // the 3 slides
  final List<Map<String, String>> pages = [
    {
      'label': 'KATHMANDU EVENTS',
      'title': 'Celebrate every',
      'highlight': 'moment.',
      'text': 'Find ideas for weddings, birthdays and more.',
      'image': 'assets/images/haldiceremony.jpeg',
    },
    {
      'label': 'DECORATION IDEAS',
      'title': 'Design it your',
      'highlight': 'way.',
      'text': 'Explore styles and save your favourites.',
      'image': 'assets/images/onboard2.jpeg',
    },
    {
      'label': 'ALL IN ONE PLACE',
      'title': 'Your big day,',
      'highlight': 'sorted.',
      'text': 'Keep your plans together from start to finish.',
      'image': 'assets/images/onboard3.jpeg',
    },
  ];

  void goToPage(int page) {
    controller.animateToPage(
      page,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  // back button, app name and skip
  Widget buildHeader(bool isLastPage) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: SizedBox(
        height: 52,
        child: Row(
          children: [
            if (currentPage > 0)
              IconButton(
                onPressed: () => goToPage(currentPage - 1),
                icon: const Icon(Icons.arrow_back, color: Colors.white),
              ),
            const Text(
              'Evently',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const Spacer(),
            if (!isLastPage)
              TextButton(
                onPressed: () => goToPage(pages.length - 1),
                child: Text(
                  'Skip',
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.secondary,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  // one slide
  Widget buildSlide(Map<String, String> page) {
    final gold = Theme.of(context).colorScheme.secondary;

    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            page['label']!,
            style: TextStyle(
              fontSize: 11,
              color: gold,
              fontWeight: FontWeight.bold,
              letterSpacing: 2,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            page['title']!,
            style: const TextStyle(
              fontSize: 34,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          Text(
            page['highlight']!,
            style: TextStyle(
              fontSize: 34,
              color: gold,
              fontStyle: FontStyle.italic,
            ),
          ),
          const SizedBox(height: 20),
          // arch shaped photo
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(180),
                  bottom: Radius.circular(24),
                ),
                image: DecorationImage(
                  image: AssetImage(page['image']!),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            page['text']!,
            style: const TextStyle(fontSize: 14, color: Colors.white70),
          ),
        ],
      ),
    );
  }

  // dots and buttons
  Widget buildFooter(bool isLastPage) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(24, 20, 24, 30),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(pages.length, (index) {
              return AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                margin: const EdgeInsets.symmetric(horizontal: 4),
                width: currentPage == index ? 24 : 8,
                height: 8,
                decoration: BoxDecoration(
                  color: currentPage == index ? colors.primary : Colors.black26,
                  borderRadius: BorderRadius.circular(4),
                ),
              );
            }),
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 114,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (!isLastPage)
                  MyButtonWidget(
                    text: 'Next',
                    onPressed: () => goToPage(currentPage + 1),
                  ),
                if (isLastPage) ...[
                  MyButtonWidget(
                    text: 'Create account',
                    onPressed: () => Navigator.pushNamed(context, '/signup'),
                  ),
                  const SizedBox(height: 10),
                  MyButtonWidget(
                    text: 'Log in',
                    color: colors.surface,
                    textColor: colors.primary,
                    borderColor: colors.primary,
                    onPressed: () => Navigator.pushNamed(context, '/login'),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isLastPage = currentPage == pages.length - 1;

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.primary,
      appBar: AppBar(toolbarHeight: 0),
      body: Column(
        children: [
          buildHeader(isLastPage),
          // swipeable slides
          Expanded(
            child: PageView.builder(
              controller: controller,
              itemCount: pages.length,
              onPageChanged: (index) {
                setState(() {
                  currentPage = index;
                });
              },
              itemBuilder: (context, index) => buildSlide(pages[index]),
            ),
          ),
          buildFooter(isLastPage),
        ],
      ),
    );
  }
}