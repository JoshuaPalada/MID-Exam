import 'package:flutter/material.dart';

void main() {
  runApp(const GrcApp());
}

class GrcApp extends StatelessWidget {
  const GrcApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Global Reciprocal Colleges',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.red,
      ),
      home: const GRCHomePage(),
    );
  }
}

class GRCHomePage extends StatefulWidget {
  const GRCHomePage({super.key});

  @override
  State<GRCHomePage> createState() => _GRCHomePageState();
}

class _GRCHomePageState extends State<GRCHomePage> {
  int _selectedIndex = 0;

  final List<String> _titles = [
    "College of Computer Studies",
    "About Us",
    "Requirements",
    "Contact Us"
  ];

  final List<IconData> _icons = [
    Icons.computer,
    Icons.info,
    Icons.school,
    Icons.contact_mail,
  ];

  final List<Widget> _pages = [
    // CCS PAGE
    Column(
      children: [
        const Text(
          "College of Computer Studies",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 20),
        Image.network(
          "https://tse1.mm.bing.net/th/id/OIP.xQM9Ydi7NEQfvsDzhMunFwHaDy?rs=1&pid=ImgDetMain&o=7&rm=3",
          height: 400,
          fit: BoxFit.cover,
        ),
        const SizedBox(height: 100),
        const Text(
          "The BS Information Technology stands for Bachelor of Science in Information Technology. It is an undergraduate degree program that focuses on the study of computing technology, software development, information systems, and IT management. The program equips students with the knowledge and skills needed to work in various sectors of the tech industry, including systems administration, database management, software engineering, network security, and IT project management. ",
          textAlign: TextAlign.center,
        ),
      ],
    ),

    // ABOUT PAGE
    const Column(
      children: [
        Text(
          "About Global Reciprocal Colleges",
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 20),
        Text(
          "Global Reciprocal Colleges (GRC) is creating a individuals with values "
              "Our main objectives, touching hearts, renewing minds, and transforming lives.",
          textAlign: TextAlign.center,
        ),
      ],
    ),

    // ADMISSIONS PAGE
    const Column(
      children: [
        Text(
          "Admission",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 20),
        Text(
          "We welcome our aspiring students"
              "Freshman Requirements:"
              "- Form 137 / 138A"
              "- Good Moral Character"
              "- 2 pcs 2×2 & 1×1 photos"
              "- Birth certificate (PSA)",
          textAlign: TextAlign.center,
        ),
      ],
    ),

    // CONTACT PAGE
    const Column(
      children: [
        Text(
          "Contact Us",
          style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 20),
        Text(
          "Address: 454 GRC Bldg., Rizal Ave. corner 9th Ave, East Grace Park, Caloocan City"
              "Admissions: 09325574821 / 09795985412 "
              "Email: globalreciprocalcolleges@grc.edu.ph"
              "Registrar: 7800-553-2532 ",
          textAlign: TextAlign.center,
        ),
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Global Reciprocal Colleges'),
        centerTitle: true,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildProfile(),
            _buildMenu(),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: _pages[_selectedIndex],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfile() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 40),
      child: Column(
        children: [
          Container(
            width: 400,
            height: 400,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                width: 4,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
              image: const DecorationImage(
                image: NetworkImage(
                    "https://static.vecteezy.com/system/resources/previews/013/797/017/non_2x/grc-letter-logo-design-in-illustration-logo-calligraphy-designs-for-logo-poster-invitation-etc-free-vector.jpg"), // Profile Placeholder
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(height: 15),
          const Text(
            "Global Reciprocal Colleges",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const Text(
            "Touching Hearts, Renewing Minds, Transforming Lives",
            style: TextStyle(fontSize: 14, color: Colors.red),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildMenu() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: List.generate(_titles.length, (index) {
          return GestureDetector(
            onTap: () {
              setState(() {
                _selectedIndex = index;
              });
            },
            child: Column(
              children: [
                CircleAvatar(
                  radius: 26,
                  backgroundColor:
                  _selectedIndex == index ? Colors.blue : Colors.grey[300],
                  child: Icon(
                    _icons[index],
                    color: Colors.grey,
                    size: 28,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  _titles[index],
                  style: TextStyle(
                    fontWeight: _selectedIndex == index
                        ? FontWeight.bold
                        : FontWeight.normal,
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }
}