import 'package:carousel_slider/carousel_slider.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:animated_text_kit/animated_text_kit.dart';

class AdminHomePage extends StatelessWidget {
  const AdminHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.purple.shade400,  // Light gray background
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text(
          "Admin Dashboard",
          style: GoogleFonts.poppins(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: Colors.purple.shade400,  // Dark blue-gray
        elevation: 0,
        centerTitle: true,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            bottom: Radius.circular(20),
          ),
        ),
        actions: [
          _buildLogoutButton(context),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFF8F9FA), Color(0xFFE9ECEF)],  // Subtle light gray gradient
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          children: [
            _buildHeader(),
            Expanded(
              child: CarouselSlider(
                options: CarouselOptions(
                  height: MediaQuery.of(context).size.height * 0.9,
                  enlargeCenterPage: true,
                  autoPlay: true,
                  scrollDirection: Axis.vertical,
                  autoPlayInterval: const Duration(seconds: 3),
                  viewportFraction: 0.5,
                  enlargeStrategy: CenterPageEnlargeStrategy.height,
                ),
                items: _buildCarouselItems(context),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildLogoutButton(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 12),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: () => _handleLogout(context),
          child: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color:  Colors.white.withOpacity(0.2),  // Darker blue-gray
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.logout, color: Colors.white),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 30, 20, 40),
      child: Column(
        children: [
          Hero(
            tag: 'admin_icon',
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.purple.shade400,  // Dark blue-gray
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 10,
                    spreadRadius: 2,
                  ),
                ],
              ),
              child: const Icon(
                Icons.admin_panel_settings,
                size: 60,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(height: 20),
          AnimatedTextKit(
            animatedTexts: [
              TypewriterAnimatedText(
                'Welcome to Admin Dashboard',
                textStyle: GoogleFonts.poppins(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF2C3E50),  // Dark blue-gray
                ),
                speed: const Duration(milliseconds: 100),
              ),
            ],
            totalRepeatCount: 1,
          ),
          const SizedBox(height: 8),
          Text(
            "Manage your application settings",
            style: GoogleFonts.poppins(
              fontSize: 14,
              color: Color(0xFF34495E),  // Darker blue-gray
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildCarouselItems(BuildContext context) {
    final List<AdminMenuItem> menuItems = [
      AdminMenuItem(
        title: "AR Management",
        subtitle: "Manage augmented reality features",
        icon: Icons.view_in_ar_rounded,
        route: 'admin_edit_org_structure_page',
        gradient: const [Color(0xFF34495E), Color(0xFF2C3E50)],  // Dark blue-gray
      ),
      AdminMenuItem(
        title: "Facilities",
        subtitle: "Manage building facilities",
        icon: Icons.apartment_rounded,
        route: 'admin_edit_facilities_page',
        gradient: const [Color(0xFF2980B9), Color(0xFF3498DB)],  // Professional blue
      ),
      AdminMenuItem(
        title: "Lecturers",
        subtitle: "Manage academic staff",
        icon: Icons.school_rounded,
        route: 'admin_edit_lecturer_page',
        gradient: const [Color(0xFF27AE60), Color(0xFF2ECC71)],  // Calm green
      ),
      AdminMenuItem(
        title: "News & Events",
        subtitle: "Manage announcements",
        icon: Icons.event_note_rounded,
        route: 'admin_edit_news_and_event_page',
        gradient: const [Color(0xFF8E44AD), Color(0xFF9B59B6)],  // Subtle purple
      ),
    ];

    return menuItems.map((item) => _buildMenuItem(context, item)).toList();
  }

  Widget _buildMenuItem(BuildContext context, AdminMenuItem item) {
    return GestureDetector(
      onTap: item.onTap ?? () => Navigator.pushNamed(context, item.route),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: item.gradient,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: item.gradient[0].withOpacity(0.2),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Stack(
          children: [
            Positioned(
              right: -20,
              bottom: -20,
              child: Icon(
                item.icon,
                size: 100,
                color: Colors.white.withOpacity(0.1),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      item.icon,
                      color: Colors.white,
                      size: 24,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    item.title,
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    item.subtitle,
                    style: GoogleFonts.poppins(
                      fontSize: 13,
                      color: Colors.white.withOpacity(0.95),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _handleLogout(BuildContext context) async {
    final bool? shouldLogout = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: Text(
          "Logout Confirmation",
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.bold,
            color: const Color(0xFF2C3E50),  // Dark blue-gray
          ),
        ),
        content: Text(
          "Are you sure you want to logout?",
          style: GoogleFonts.poppins(
            color: const Color(0xFF34495E),  // Darker blue-gray
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(
              "Cancel",
              style: GoogleFonts.poppins(
                color: const Color(0xFF7F8C8D),  // Medium gray
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFE74C3C),  // Muted red
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: Text(
              "Logout",
              style: GoogleFonts.poppins(
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );

    if (shouldLogout ?? false) {
      await FirebaseAuth.instance.signOut();
      // ignore: use_build_context_synchronously
      Navigator.pushReplacementNamed(context, 'admin_login_page');
    }
  }
}

class AdminMenuItem {
  final String title;
  final String subtitle;
  final IconData icon;
  final String route;
  final List<Color> gradient;
  final VoidCallback? onTap;

  AdminMenuItem({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.route,
    required this.gradient,
    this.onTap,
  });
}