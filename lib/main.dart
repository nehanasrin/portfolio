import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

// Color Palette Constants - Monochrome Minimalist Theme
const kCharcoal = Color(0xFF1C2833); 
const kDarkSilver = Color(0xFF71706E);
const kPlatinum = Color(0xFFE5E4E2);
const kWhiteSmoke = Color(0xFFF5F5F5);

void main() {
  runApp(const PortfolioApp());
}

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Neha Nasrin | Portfolio',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        primaryColor: kPlatinum,
        scaffoldBackgroundColor: kCharcoal,
        textTheme: GoogleFonts.loraTextTheme(
          ThemeData.dark().textTheme.apply(
            bodyColor: kWhiteSmoke,
            displayColor: Colors.white,
          ),
        ),
        useMaterial3: true,
      ),
      home: const PortfolioHomePage(),
    );
  }
}

class PortfolioHomePage extends StatefulWidget {
  const PortfolioHomePage({super.key});

  @override
  State<PortfolioHomePage> createState() => _PortfolioHomePageState();
}

class _PortfolioHomePageState extends State<PortfolioHomePage> {
  final ScrollController _scrollController = ScrollController();
  final GlobalKey _aboutKey = GlobalKey();
  final GlobalKey _experienceKey = GlobalKey();
  final GlobalKey _projectsKey = GlobalKey();
  final GlobalKey _educationKey = GlobalKey();
  final GlobalKey _contactKey = GlobalKey();
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  void _scrollTo(GlobalKey key) {
    if (_scaffoldKey.currentState?.isEndDrawerOpen ?? false) {
      Navigator.pop(context);
    }
    Scrollable.ensureVisible(
      key.currentContext!,
      duration: const Duration(milliseconds: 800),
      curve: Curves.easeInOutQuart,
    );
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isMobile = width < 900;

    return Scaffold(
      key: _scaffoldKey,
      endDrawer: isMobile ? _buildDrawer() : null,
      body: Stack(
        children: [
          // Background Gradient
          Container(
            decoration: const BoxDecoration(
              gradient: RadialGradient(
                center: Alignment(-0.8, -0.6),
                radius: 1.5,
                colors: [
                  Color(0xFF2C3E50),
                  kCharcoal,
                ],
              ),
            ),
          ),
          
          // Main Content
          SingleChildScrollView(
            controller: _scrollController,
            child: Column(
              children: [
                _buildNavBar(isMobile),
                HeroSection(onExplore: () => _scrollTo(_projectsKey)),
                AboutSection(key: _aboutKey),
                ExperienceSection(key: _experienceKey),
                ProjectsSection(key: _projectsKey),
                EducationSection(key: _educationKey),
                ContactSection(key: _contactKey),
                _buildFooter(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavBar(bool isMobile) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : 50, 
        vertical: 20
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'NEHA NASRIN',
            style: GoogleFonts.playfairDisplay(
              fontSize: isMobile ? 22 : 26,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.5,
              color: kPlatinum,
            ),
          ),
          if (isMobile)
            IconButton(
              icon: const Icon(Icons.menu, color: kPlatinum),
              onPressed: () => _scaffoldKey.currentState?.openEndDrawer(),
            )
          else
            Row(
              children: [
                _navButton('About', _aboutKey),
                _navButton('Experience', _experienceKey),
                _navButton('Projects', _projectsKey),
                _navButton('Education', _educationKey),
                _navButton('Contact', _contactKey),
              ],
            ),
        ],
      ),
    );
  }

  Widget _buildDrawer() {
    return Drawer(
      backgroundColor: kCharcoal,
      child: ListView(
        padding: const EdgeInsets.symmetric(vertical: 50, horizontal: 20),
        children: [
          Text(
            'NAVIGATION',
            style: GoogleFonts.playfairDisplay(
              fontSize: 14, 
              color: kPlatinum.withOpacity(0.5),
              letterSpacing: 3,
            ),
          ),
          const Divider(color: Colors.white10, height: 40),
          _drawerItem('About', _aboutKey),
          _drawerItem('Experience', _experienceKey),
          _drawerItem('Projects', _projectsKey),
          _drawerItem('Education', _educationKey),
          _drawerItem('Contact', _contactKey),
        ],
      ),
    );
  }

  Widget _drawerItem(String title, GlobalKey key) {
    return ListTile(
      title: Text(
        title, 
        style: GoogleFonts.playfairDisplay(fontSize: 20, color: kWhiteSmoke)
      ),
      onTap: () => _scrollTo(key),
    );
  }

  Widget _navButton(String title, GlobalKey key) {
    return TextButton(
      onPressed: () => _scrollTo(key),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Text(
          title,
          style: const TextStyle(color: kWhiteSmoke, fontSize: 16),
        ),
      ),
    );
  }

  Widget _buildFooter() {
    return Container(
      padding: const EdgeInsets.all(40),
      child: Text(
        '© 2026 Neha Nasrin. Built with Flutter Web.',
        style: TextStyle(color: kWhiteSmoke.withOpacity(0.3)),
      ),
    );
  }
}

class HeroSection extends StatelessWidget {
  final VoidCallback onExplore;
  const HeroSection({super.key, required this.onExplore});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isMobile = size.width < 900;

    return Container(
      constraints: BoxConstraints(minHeight: size.height * 0.8),
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 30 : 100,
        vertical: isMobile ? 50 : 0,
      ),
      child: isMobile 
        ? Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildProfileImage(size),
              const SizedBox(height: 50),
              _buildHeroContent(isMobile),
            ],
          )
        : Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(
                flex: 3,
                child: _buildHeroContent(isMobile),
              ),
              Expanded(
                flex: 2,
                child: Center(child: _buildProfileImage(size)),
              ),
            ],
          ),
    );
  }

  Widget _buildHeroContent(bool isMobile) {
    return AnimationConfiguration.synchronized(
      child: FadeInAnimation(
        duration: const Duration(seconds: 1),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: isMobile ? CrossAxisAlignment.center : CrossAxisAlignment.start,
          children: [
            Text(
              'Hello, I\'m',
              style: GoogleFonts.playfairDisplay(
                fontSize: isMobile ? 22 : 28, 
                color: kPlatinum, 
                fontStyle: FontStyle.italic
              ),
            ),
            const SizedBox(height: 10),
            Text(
              'NEHA NASRIN',
              textAlign: isMobile ? TextAlign.center : TextAlign.left,
              style: GoogleFonts.playfairDisplay(
                fontSize: isMobile ? 42 : 82,
                fontWeight: FontWeight.w900,
                letterSpacing: -1,
                color: Colors.white,
                height: 1.1,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'Flutter Developer | QA Engineer | Software Tester',
              textAlign: isMobile ? TextAlign.center : TextAlign.left,
              style: GoogleFonts.lora(
                fontSize: isMobile ? 18 : 22,
                color: kWhiteSmoke.withOpacity(0.8),
                fontWeight: FontWeight.w300,
                fontStyle: FontStyle.italic,
              ),
            ),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: onExplore,
              style: ElevatedButton.styleFrom(
                backgroundColor: kPlatinum,
                foregroundColor: kCharcoal,
                padding: EdgeInsets.symmetric(
                  horizontal: isMobile ? 40 : 50, 
                  vertical: 22
                ),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(0)),
                elevation: 5,
              ),
              child: Text(
                'Discover My Journey', 
                style: GoogleFonts.playfairDisplay(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                )
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileImage(Size size) {
    final isSmall = size.width < 600;
    return Container(
      width: isSmall ? 250 : 350,
      height: isSmall ? 250 : 350,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: kPlatinum.withOpacity(0.2), width: 1),
        boxShadow: [
          BoxShadow(
            color: kPlatinum.withOpacity(0.05),
            blurRadius: 100,
            spreadRadius: 20,
          ),
        ],
      ),
      child: ClipOval(
        child: Image.asset('assets/picture.jpeg', fit: BoxFit.cover),
      ),
    );
  }
}

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isSmall = width < 600;

    return Container(
      padding: EdgeInsets.symmetric(vertical: 80, horizontal: isSmall ? 20 : 40),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 900),
        child: Column(
          children: [
            _sectionTitle('About My Passion', width),
            const SizedBox(height: 40),
            Text(
              'Motivated undergraduate student pursuing B.Sc. in Multimedia and Web Technology with hands-on experience in Flutter mobile app development. Skilled in building cross-platform applications, UI design, and integrating APIs. Passionate about developing user-friendly applications and continuously learning new technologies.',
              textAlign: TextAlign.center,
              style: GoogleFonts.lora(
                fontSize: isSmall ? 18 : 20, 
                color: kWhiteSmoke.withOpacity(0.9), 
                height: 1.8
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ExperienceSection extends StatelessWidget {
  const ExperienceSection({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 80, horizontal: 20),
      child: Column(
        children: [
          _sectionTitle('Professional Tenure', width),
          const SizedBox(height: 60),
          _experienceTile(
            'Flutter Developer Intern',
            'Acadeno Technologies Private Limited',
            'Present',
            'Currently working as an intern, gaining hands-on experience in a professional environment. Contributing to ongoing projects, collaborating with team members, and continuously learning new tools and technologies.',
            width,
          ),
          const SizedBox(height: 40),
          _experienceTile(
            'Flutter Developer Intern',
            'Maitexa Technologies Private Limited',
            'Past',
            'Gained hands-on experience in a professional work environment, contributing to real-time projects and learning industry practices. Developed skills in problem-solving, teamwork, and communication.',
            width,
          ),
        ],
      ),
    );
  }

  Widget _experienceTile(String title, String company, String period, String description, double width) {
    final isSmall = width < 600;
    return Container(
      padding: EdgeInsets.all(isSmall ? 20 : 35),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.02),
        borderRadius: BorderRadius.zero,
        border: Border.all(color: kDarkSilver.withOpacity(0.2)),
      ),
      constraints: const BoxConstraints(maxWidth: 800),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (isSmall)
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title, 
                  style: GoogleFonts.playfairDisplay(
                    fontSize: 20, 
                    fontWeight: FontWeight.bold, 
                    color: kPlatinum
                  )
                ),
                const SizedBox(height: 5),
                Text(
                  period, 
                  style: GoogleFonts.lora(
                    fontSize: 14,
                    fontStyle: FontStyle.italic, 
                    color: Colors.white24
                  )
                ),
              ],
            )
          else
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    title, 
                    style: GoogleFonts.playfairDisplay(
                      fontSize: 24, 
                      fontWeight: FontWeight.bold, 
                      color: kPlatinum
                    )
                  ),
                ),
                Text(
                  period, 
                  style: GoogleFonts.lora(
                    fontSize: 14,
                    fontStyle: FontStyle.italic, 
                    color: Colors.white24
                  )
                ),
              ],
            ),
          const SizedBox(height: 10),
          Text(
            company, 
            style: GoogleFonts.lora(
              fontSize: 16, 
              color: Colors.white54, 
              fontStyle: FontStyle.italic
            )
          ),
          const SizedBox(height: 20),
          Text(
            description, 
            style: GoogleFonts.lora(
              color: kWhiteSmoke, 
              height: 1.6,
              fontSize: isSmall ? 15 : 16,
            )
          ),
        ],
      ),
    );
  }
}

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final List<Map<String, String>> projects = [
      {
        'title': 'BMI Calculator',
        'desc': 'Mobile application to calculate Body Mass Index with real-time result display.',
        'url': 'https://github.com/nehanasrin/bmi',
      },
      {
        'title': 'Daily Routine Manager',
        'desc': 'Organize and manage daily activities with scheduling and task tracking.',
        'url': 'https://github.com/nehanasrin/daily_routine_manager',
      },
      {
        'title': 'To-Do List App',
        'desc': 'Task management app to add, update, and delete daily tasks with local data handling.',
        'url': 'https://github.com/nehanasrin/todo_app',
      },
      {
        'title': 'Calculator App',
        'desc': 'Responsive arithmetic calculator with state management.',
        'url': 'https://github.com/nehanasrin/calculatorapp',
      },
      {
        'title': 'Registration App',
        'desc': 'User registration app with form validation and responsive design.',
        'url': 'https://github.com/nehanasrin/registration',
      },
      {
        'title': 'Quiz App',
        'desc': 'Interactive quiz with score calculation and multiple navigation.',
        'url': 'https://github.com/nehanasrin/quizapp',
      },
      {
        'title': 'Student Directory',
        'desc': 'Management app with add, edit, delete, and search functionality.',
        'url': 'https://github.com/nehanasrin/student_directoryapp',
      },
      {
        'title': 'WhatsApp UI Clone',
        'desc': 'Design-focused clone featuring chat screens and status section.',
        'url': 'https://github.com/nehanasrin/whatsappui',
      },
    ];

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 80, horizontal: 20),
      child: Column(
        children: [
          _sectionTitle('Curated Projects', width),
          const SizedBox(height: 60),
          Wrap(
            spacing: 30,
            runSpacing: 30,
            alignment: WrapAlignment.center,
            children: projects.map((p) => _projectCard(p, width)).toList(),
          ),
        ],
      ),
    );
  }

  Widget _projectCard(Map<String, String> project, double screenWidth) {
    final isSmall = screenWidth < 600;
    return Container(
      width: isSmall ? screenWidth - 40 : 350,
      padding: const EdgeInsets.all(35),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.02),
        borderRadius: BorderRadius.zero,
        border: Border.all(color: kDarkSilver.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(FontAwesomeIcons.github, color: kPlatinum, size: 24),
          const SizedBox(height: 25),
          Text(
            project['title']!, 
            style: GoogleFonts.playfairDisplay(
              fontSize: 22, 
              fontWeight: FontWeight.bold, 
              color: Colors.white
            )
          ),
          const SizedBox(height: 10),
          Text(
            project['desc']!, 
            style: GoogleFonts.lora(
              color: Colors.white60, 
              height: 1.5, 
              fontStyle: FontStyle.italic
            )
          ),
          const SizedBox(height: 20),
          TextButton(
            onPressed: () => launchUrl(Uri.parse(project['url']!)),
            child: Text(
              'View Project Details →', 
              style: GoogleFonts.playfairDisplay(
                color: kPlatinum, 
                fontWeight: FontWeight.bold, 
                fontStyle: FontStyle.italic
              )
            ),
          ),
        ],
      ),
    );
  }
}

class EducationSection extends StatelessWidget {
  const EducationSection({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 80, horizontal: 20),
      child: Column(
        children: [
          _sectionTitle('Academic Background', width),
          const SizedBox(height: 60),
          _educationTile('BSC MULTIMEDIA AND WEB TECHNOLOGY', 'Nilgiri college of arts and science', '2024 - Present', width),
          const SizedBox(height: 20),
          _educationTile('HIGHER SECONDARY EDUCATION (12TH)', 'GHSS Meppadi', '2022 - 2024', width),
        ],
      ),
    );
  }

  Widget _educationTile(String title, String school, String period, double width) {
    final isSmall = width < 600;
    return Container(
      padding: const EdgeInsets.all(25),
      width: 800,
      decoration: BoxDecoration(
        border: Border(left: BorderSide(color: kPlatinum.withOpacity(0.3), width: 1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title, 
            style: GoogleFonts.playfairDisplay(
              fontSize: isSmall ? 16 : 18, 
              fontWeight: FontWeight.bold, 
              color: Colors.white
            )
          ),
          Text(
            school, 
            style: GoogleFonts.lora(
              fontSize: 15,
              color: kWhiteSmoke.withOpacity(0.7), 
              fontStyle: FontStyle.italic
            )
          ),
          Text(
            period, 
            style: GoogleFonts.lora(
              fontSize: 14,
              color: kWhiteSmoke.withOpacity(0.4)
            )
          ),
        ],
      ),
    );
  }
}

class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isSmall = width < 600;

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 80, horizontal: 20),
      child: Column(
        children: [
          _sectionTitle('Get In Touch', width),
          const SizedBox(height: 40),
          Text(
            'I am always open to new opportunities and collaborations.', 
            textAlign: TextAlign.center,
            style: GoogleFonts.lora(
              fontSize: isSmall ? 16 : 18,
              fontStyle: FontStyle.italic
            ),
          ),
          const SizedBox(height: 40),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 20,
            runSpacing: 20,
            children: [
              _contactIcon(FontAwesomeIcons.envelope, 'mailto:nehanasrin004@gmail.com', 'Email Me', isSmall),
              _contactIcon(FontAwesomeIcons.phone, 'tel:7594816396', 'Call Me', isSmall),
              _contactIcon(FontAwesomeIcons.whatsapp, 'https://wa.me/917594816396', 'WhatsApp', isSmall),
              _contactIcon(FontAwesomeIcons.locationDot, 'https://www.google.com/maps/search/?api=1&query=Wayanad+Kerala', 'Wayanad', isSmall),
            ],
          ),
          const SizedBox(height: 30),
          Text(
            'Wayanad, Kerala', 
            style: GoogleFonts.lora(
              color: Colors.white24, 
              fontStyle: FontStyle.italic
            )
          ),
        ],
      ),
    );
  }

  Widget _contactIcon(IconData icon, String url, String tooltip, bool isSmall) {
    return Tooltip(
      message: tooltip,
      child: IconButton(
        onPressed: () async {
          final Uri uri = Uri.parse(url);
          try {
            await launchUrl(
              uri,
              mode: LaunchMode.externalApplication,
            );
          } catch (e) {
            debugPrint('Could not launch $url');
          }
        },
        icon: Icon(icon, color: kPlatinum, size: isSmall ? 20 : 24),
        style: IconButton.styleFrom(
          backgroundColor: kPlatinum.withOpacity(0.02),
          hoverColor: kPlatinum.withOpacity(0.08),
          padding: EdgeInsets.all(isSmall ? 15 : 22),
          shape: const CircleBorder(side: BorderSide(color: Colors.white10)),
        ),
      ),
    );
  }
}

Widget _sectionTitle(String title, double width) {
  final isSmall = width < 600;
  return Text(
    title,
    textAlign: TextAlign.center,
    style: GoogleFonts.playfairDisplay(
      fontSize: isSmall ? 28 : 36,
      fontWeight: FontWeight.bold,
      color: Colors.white,
      letterSpacing: 0.5,
    ),
  );
}
