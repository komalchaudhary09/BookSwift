
import 'package:book_swift/pages/bottom_screen/bus_page.dart';
import 'package:book_swift/pages/bottom_screen/domestic_flight_page.dart';
import 'package:book_swift/pages/bottom_screen/internation_flight_page.dart';
import 'package:book_swift/pages/bottom_screen/statement_page.dart';
import 'package:material_ui/material_ui.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  final List<Widget> lstBottomScreen = [
    const HomeContentPage(),
    const StatementPage(),
    const DomesticFlightPage(),
    const InternationFlightPage(),
    const BusPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      // App Bar
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 2,
        automaticallyImplyLeading: false,
        title: Row(
          children: [
            const Icon(
              Icons.send,
              color: Color(0xFF087F55),
              size: 25,
            ),
            const SizedBox(width: 8),
            const Text(
              'BookSwift',
              style: TextStyle(
                color: Color(0xFF087F55),
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(
              Icons.person,
              color: Color(0xFF087F55),
              size: 27,
            ),
          ),
        ],
      ),

      body: lstBottomScreen[_selectedIndex],

      // Bottom Navigation
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        showSelectedLabels: false,
        showUnselectedLabels: false,

        backgroundColor: Colors.white,
        selectedItemColor: const Color.fromARGB(255, 75, 247, 112),
        unselectedItemColor: const Color(0xFF087F55),

        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home, size: 28),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.receipt_long, size: 26),
            label: 'Statement',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.flight, size: 29),
            label: 'Domestic',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.public, size: 28),
            label: 'International',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.directions_bus, size: 28),
            label: 'Bus',
          ),
        ],

        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      ),
    );
  }
}

// HOME CONTENT PAGE

class HomeContentPage extends StatelessWidget {
  const HomeContentPage({super.key});

  static const Color primaryColor = Color(0xFF087F55);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Tagline
            const SizedBox(height: 5),

            const Text(
              'FLY  ·  RIDE  ·  EXPLORE',
              style: TextStyle(
                color: primaryColor,
                fontSize: 12,
                fontWeight: FontWeight.bold,
                letterSpacing: 1,
              ),
            ),

            const SizedBox(height: 16),

            // Heading
            const Text(
              'BookSwift',
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
                color: Color(0xFF164D3D),
              ),
            ),

            const SizedBox(height: 18),

            // Description
            const Text(
              "We are a travel booking platform that connects you "
              "to the best flights and buses, making your journey "
              "simple, safe and affordable. Whether you're going "
              "for work, family or adventure - we're here to help "
              "you reach your destination with ease.",

              style: TextStyle(
                color: Color(0xFF578C7A),
                fontSize: 13,
                height: 1.35,
              ),
            ),

            const SizedBox(height: 25),

            // Travel Images
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [

                Transform.rotate(
                  angle: -0.16,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Image.network(
                      'https://images.unsplash.com/photo-1615317779547-2078d82c549a?q=80&w=686&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=NHwxMjA3fDA%3D',
                      width: 120,
                      height: 120,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          width: 120,
                          height: 120,
                          color: Colors.green.shade100,
                          child: const Icon(Icons.flight, size: 45),
                        );
                      },
                    ),
                  ),
                ),

                Transform.rotate(
                  angle: 0.16,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Image.network(
                      'https://images.unsplash.com/photo-1570125909232-eb263c188f7e?q=80&w=1171&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=NHwxMjA3fDA%3D',
                      width: 120,
                      height: 120,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          width: 120,
                          height: 120,
                          color: Colors.green.shade100,
                          child: const Icon(
                            Icons.train,
                            size: 45,
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 35),

            // Features
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [

                FeatureItem(
                  icon: Icons.verified_user,
                  title: 'Safe and Secure',
                  subtitle: 'your data is protected',
                ),

                FeatureItem(
                  icon: Icons.local_offer,
                  title: 'Best Prices',
                  subtitle: 'Get deals always',
                ),

                FeatureItem(
                  icon: Icons.headset_mic,
                  title: '24/7 Support',
                  subtitle: 'We are here to help',
                ),
              ],
            ),

            const SizedBox(height: 22),

            // Popular Destinations Container
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),

              decoration: BoxDecoration(
                color: const Color(0xFFD0EEE4),
                borderRadius: BorderRadius.circular(12),
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  // Destination Heading
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [

                      const Text(
                        'Popular Destination',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF245C4B),
                        ),
                      ),

                      TextButton(
                        onPressed: () {},
                        child: const Text(
                          'view all →',
                          style: TextStyle(
                            fontSize: 11,
                            color: Color(0xFF578C7A),
                          ),
                        ),
                      ),
                    ],
                  ),

                  // Destination List
                  const DestinationItem(
                    image:
                        'https://images.unsplash.com/photo-1605640840605-14ac1855827b?q=80&w=1333&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=NHwxMjA3fDA%3D',
                    city: 'Kathmandu',
                    country: 'Nepal',
                  ),

                  const DestinationItem(
                    image:
                        'https://images.unsplash.com/photo-1605649487212-47bdab064df7?w=300',
                    city: 'Pokhara',
                    country: 'Nepal',
                  ),

                  const DestinationItem(
                    image:
                        'https://images.unsplash.com/photo-1587474260584-136574528ed5?w=300',
                    city: 'Delhi',
                    country: 'India',
                  ),

                  const DestinationItem(
                    image:
                        'https://images.unsplash.com/photo-1508009603885-50cf7c579365?w=300',
                    city: 'Bangkok',
                    country: 'Thailand',
                  ),

                  const DestinationItem(
                    image:
                        'https://images.unsplash.com/photo-1518684079-3c830dcef090?q=80&w=687&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=NHwxMjA3fDA%3D',
                    city: 'Dubai',
                    country: 'United Arab Emirates',
                  ),
                ],
              ),
            ),

            const SizedBox(height: 15),
          ],
        ),
      ),
    );
  }
}

// FEATURE ITEM WIDGET

class FeatureItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const FeatureItem({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [

          Icon(
            icon,
            color: const Color(0xFF087F55),
            size: 24,
          ),

          const SizedBox(height: 10),

          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.bold,
              color: Color(0xFF245C4B),
            ),
          ),

          const SizedBox(height: 8),

          Text(
            subtitle,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 9,
              color: Color(0xFF578C7A),
            ),
          ),
        ],
      ),
    );
  }
}

// DESTINATION ITEM WIDGET

class DestinationItem extends StatelessWidget {
  final String image;
  final String city;
  final String country;

  const DestinationItem({
    super.key,
    required this.image,
    required this.city,
    required this.country,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 9),

      padding: const EdgeInsets.all(5),

      decoration: BoxDecoration(
        color: const Color(0xFFF0F7F4),
        borderRadius: BorderRadius.circular(12),
      ),

      child: Row(
        children: [

          // Destination Image
          ClipRRect(
            borderRadius: BorderRadius.circular(9),

            child: Image.network(
              image,
              width: 80,
              height: 42,
              fit: BoxFit.cover,

              errorBuilder: (context, error, stackTrace) {
                return Container(
                  width: 80,
                  height: 42,
                  color: Colors.green.shade100,
                  child: const Icon(Icons.location_on),
                );
              },
            ),
          ),

          const SizedBox(width: 10),

          // City and Country
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Text(
                  city,
                  style: const TextStyle(
                    fontSize: 11,
                    color: Color(0xFF52665F),
                    fontWeight: FontWeight.w500,
                  ),
                ),

                Text(
                  country,
                  style: const TextStyle(
                    fontSize: 9,
                    color: Color(0xFF82958E),
                  ),
                ),
              ],
            ),
          ),

          // Arrow
          const Icon(
            Icons.arrow_forward,
            size: 15,
            color: Color(0xFF578C7A),
          ),

          const SizedBox(width: 5),
        ],
      ),
    );
  }
}
