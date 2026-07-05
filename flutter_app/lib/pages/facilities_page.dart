import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:miitguide/pages/floor_details_page.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:ui';

// Custom Dialog Widget
class TopSlideDialog extends StatefulWidget {
  final bool hasAgreedToRules;
  final Function onAgree;

  TopSlideDialog({
    required this.hasAgreedToRules,
    required this.onAgree,
  });

  @override
  _TopSlideDialogState createState() => _TopSlideDialogState();
}

class _TopSlideDialogState extends State<TopSlideDialog> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );
    _animation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutQuart,
    );
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget _buildRuleSection(String title, String content, IconData icon) {
    return Container(
      margin: EdgeInsets.only(bottom: 24),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade100),
      ),
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  icon,
                  color: Colors.blue.shade700,
                  size: 20,
                ),
              ),
              SizedBox(width: 12),
              Expanded(
                child: Text(
                  title,
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.blue.shade900,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 12),
          Text(
            content,
            style: GoogleFonts.poppins(
              fontSize: 14,
              height: 1.6,
              color: Colors.grey.shade700,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return BackdropFilter(
          filter: ImageFilter.blur(
            sigmaX: 5 * _animation.value,
            sigmaY: 5 * _animation.value,
          ),
          child: Dialog(
            insetPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 24),
            backgroundColor: Colors.transparent,
            child: Transform.translate(
              offset: Offset(0, -400 * (1 - _animation.value)),
              child: Container(
                constraints: BoxConstraints(maxHeight: MediaQuery.of(context).size.height * 0.85),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 20,
                      offset: Offset(0, 10),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Header
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                      decoration: BoxDecoration(
                        color: Colors.blue.shade50,
                        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                      ),
                      child: Row(
                        children: [
                          Container(
                            padding: EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(
                              Icons.gavel_rounded,
                              color: Colors.blue.shade700,
                              size: 24,
                            ),
                          ),
                          SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Important Notice',
                                  style: GoogleFonts.poppins(
                                    fontSize: 22,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.blue.shade900,
                                    height: 1.2,
                                  ),
                                ),
                                Text(
                                  'Please read carefully',
                                  style: GoogleFonts.poppins(
                                    fontSize: 14,
                                    color: Colors.blue.shade700,
                                    height: 1.2,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Content
                    widget.hasAgreedToRules
                        ? Padding(
                            padding: EdgeInsets.all(24),
                            child: Column(
                              children: [
                                Icon(
                                  Icons.check_circle_outline,
                                  size: 48,
                                  color: Colors.green,
                                ),
                                SizedBox(height: 16),
                                Text(
                                  'You have already agreed to all rules and regulations.',
                                  textAlign: TextAlign.center,
                                  style: GoogleFonts.poppins(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.grey.shade800,
                                  ),
                                ),
                                SizedBox(height: 8),
                                Text(
                                  'Please ensure continued compliance with all stated guidelines.',
                                  textAlign: TextAlign.center,
                                  style: GoogleFonts.poppins(
                                    fontSize: 14,
                                    color: Colors.grey.shade600,
                                  ),
                                ),
                              ],
                            ),
                          )
                        : Flexible(
                            child: SingleChildScrollView(
                              padding: EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  _buildRuleSection(
                                    '1. Copyright Protection',
                                    'This layout and design is protected by intellectual property rights and copyright law.',
                                    Icons.copyright_rounded,
                                  ),
                                  _buildRuleSection(
                                    '2. Prohibited Actions',
                                    '• Unauthorized copying or reproduction\n• Modification of the design\n• Distribution without permission\n• Commercial use of the layout',
                                    Icons.block_rounded,
                                  ),
                                  _buildRuleSection(
                                    '3. Penalties for Violation',
                                    '• Academic disciplinary action\n• Suspension or expulsion\n• Legal prosecution\n• Monetary fines up to RM50,000\n• Permanent record on academic transcript',
                                    Icons.warning_rounded,
                                  ),
                                  _buildRuleSection(
                                    '4. Reporting',
                                    'Report unauthorized use to:\n• Department Head\n• Academic Affairs Office\n• IT Security Department',
                                    Icons.report_rounded,
                                  ),
                                  _buildRuleSection(
                                    '5. Additional Consequences',
                                    '• Immediate termination of system access\n• Revocation of student privileges\n• Notification to partner institutions\n• Publication of violation in university bulletin',
                                    Icons.gavel_rounded,
                                  ),
                                ],
                              ),
                            ),
                          ),
                    // Footer
                    Container(
                      padding: EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade50,
                        borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
                      ),
                      child: Column(
                        children: [
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: widget.hasAgreedToRules 
                                  ? Colors.grey.shade400 
                                  : Colors.blue.shade600,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              padding: EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                              elevation: 0,
                            ),
                            onPressed: () {
                              if (!widget.hasAgreedToRules) {
                                widget.onAgree();
                              }
                              Navigator.of(context).pop();
                            },
                            child: Text(
                              widget.hasAgreedToRules ? 'Close' : 'I Understand and Agree',
                              style: GoogleFonts.poppins(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          if (!widget.hasAgreedToRules) ...[
                            SizedBox(height: 12),
                            Text(
                              'By clicking, you agree to comply with all rules',
                              style: GoogleFonts.poppins(
                                fontSize: 12,
                                color: Colors.grey.shade600,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

// Main Facilities Page
class FacilitiesPage extends StatefulWidget {
  @override
  _FacilitiesPageState createState() => _FacilitiesPageState();
}

class _FacilitiesPageState extends State<FacilitiesPage> {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  bool _hasAgreedToRules = false;
  
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _showRulesDialog();
    });
  }

  void _showRulesDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) => TopSlideDialog(
        hasAgreedToRules: _hasAgreedToRules,
        onAgree: () {
          setState(() {
            _hasAgreedToRules = true;
          });
        },
      ),
    );
  }

  // Floor list with descriptions
  final List<String> floors = [
    "Ground Floor - Lobby, Reception, Campus Shop",
    "1st Floor - Student Activities & Recreation",
    "2nd Floor - Multipurpose Lecture Hall",
    "3rd Floor - Academic Affair (MIIT), Marketing, Student Recruitment & Admission (MeSra), Student Development & Campus Lifestyle (SDCL)",
    "4th Floor - Teknoputra Division Corporate Branding Strategic & Communication Division (CBSCD)",
    "5th Floor - Lab",
    "6th Floor - Lab",
    "7th Floor - Lab",
    "8th Floor - Lab",
    "9th Floor - Lab",
    "10th Floor - Lab",
    "11th Floor - Lab",
    "12th Floor - Lab",
    "13th Floor - Surau",
    "14th Floor - Library",
    "15th Floor - Library",
    "16th Floor - URSB & MIIT",
    "17th Floor - IT Department",
    "18th Floor - Lab",
    "19th Floor - Lab",
    "20th Floor - Lab",
    "21st Floor - Lab",
    "22nd Floor - Institute Of Post Graduate Studies Center For Research & Innovation",
    "23rd Floor - Unikl International Office (UIO) Center For Postgraduate Studies (CPS)",
    "24th Floor - Lab / Center For Instructional Technology & Curriculum (CITC)",
    "25th Floor - MIIT Office",
    "26th Floor - Industrial Linkages Division (ILD), Center For Advancement & Continuing Education (ACE), Center For Quality Assurance (CQA), Accreditation Of Prior Experiential Learning (APEL)",
    "27th Floor - Human Capital Division",
    "28th Floor - Group Finance Procurement Division",
    "29th Floor - Senate Meeting Room, Transit Office, Banquet Hall",
    "30th Floor - Infrastructure & Facilities Management Division (IFMD), Corporate Communication Department",
    "31st Floor - President Wing Secretarial & Legal Department"
  ];

  final Map<String, IconData> floorIcons = {
    "Ground Floor": Icons.house_outlined,
    "1st Floor": Icons.sports_basketball_outlined,
    "2nd Floor": Icons.school_outlined,
    "3rd Floor": Icons.people_outline,
    "4th Floor": Icons.campaign_outlined,
    "5th Floor": Icons.computer_outlined,
    "6th Floor": Icons.computer_outlined,
    "7th Floor": Icons.computer_outlined,
    "8th Floor": Icons.computer_outlined,
    "9th Floor": Icons.computer_outlined,
    "10th Floor": Icons.computer_outlined,
    "11th Floor": Icons.computer_outlined,
    "12th Floor": Icons.computer_outlined,
    "13th Floor": Icons.mosque_outlined,
    "14th Floor": Icons.library_books_outlined,
    "15th Floor": Icons.library_books_outlined,
    "16th Floor": Icons.business_outlined,
    "17th Floor": Icons.computer_outlined,
    "18th Floor": Icons.computer_outlined,
    "19th Floor": Icons.computer_outlined,
    "20th Floor": Icons.computer_outlined,
    "21st Floor": Icons.computer_outlined,
    "22nd Floor": Icons.science_outlined,
    "23rd Floor": Icons.school_outlined,
    "24th Floor": Icons.computer_outlined,
    "25th Floor": Icons.corporate_fare_outlined,
    "26th Floor": Icons.handshake_outlined,
    "27th Floor": Icons.groups_outlined,
    "28th Floor": Icons.account_balance_wallet_outlined,
    "29th Floor": Icons.meeting_room_outlined,
    "30th Floor": Icons.build_outlined,
    "31st Floor": Icons.account_balance_outlined,
  };

  IconData _getFloorIcon(String floorName) {
    for (var entry in floorIcons.entries) {
      if (floorName.startsWith(entry.key)) {
        return entry.value;
      }
    }
    return Icons.layers_outlined;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Building Directory",
          style: GoogleFonts.poppins(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            letterSpacing: 1,
          ),
        ),
        backgroundColor: Colors.grey.shade300,
        elevation: 4,
        centerTitle: true,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            bottom: Radius.circular(20),
          ),
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.grey.shade300, Colors.blue.shade100],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 24, 16, 16),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 24),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.9),
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.apartment_outlined,
                      size: 24,
                      color: Colors.grey.shade700,
                    ),
                    const SizedBox(width: 12),
                    Text(
                      "UNIKL MIIT Building",
                      style: GoogleFonts.poppins(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Colors.grey.shade800,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                itemCount: floors.length,
                itemBuilder: (context, index) => _buildFloorCard(
                  context,
                  floors[index],
                  index,
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showRulesDialog,
        child: Icon(Icons.rule),
        tooltip: 'Show Rules',
        backgroundColor: Colors.blue.shade600,
      ),
    );
  }

  Widget _buildFloorCard(BuildContext context, String floorName, int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.white,
            Colors.grey.shade50,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(15),
        child: InkWell(
          borderRadius: BorderRadius.circular(15),
          onTap: () => _navigateToFloorDetails(context, floorName),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.blue.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    _getFloorIcon(floorName),
                    color: Colors.blue.shade700,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        floorName.split(' - ')[0],
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.grey.shade800,
                        ),
                      ),
                      if (floorName.split(' - ').length > 1)
                        Text(
                          floorName.split(' - ')[1],
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            color: Colors.grey.shade600,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                    ],
                  ),
                ),
                Icon(
                  Icons.chevron_right_rounded,
                  color: Colors.grey.shade400,
                  size: 24,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _navigateToFloorDetails(BuildContext context, String floorName) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => FloorDetailsPage(floorName: floorName),
      ),
    );
  }
}