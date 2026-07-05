import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

class LecturerPage extends StatefulWidget {
  @override
  _LecturerPageState createState() => _LecturerPageState();
}

class _LecturerPageState extends State<LecturerPage> {
  final _searchController = TextEditingController();
  List<QueryDocumentSnapshot> _lecturers = [];
  List<QueryDocumentSnapshot> _filteredLecturers = [];
  String? _selectedCriteria;
  bool _isLoading = false;
  final List<String> _criteriaList = [
    'All',
    'Software',
    'Information System',
    'CyberSecurity',
    'Computer Engineering',
    'Networking',
    'Multimedia',
    'Animation',
  ];

  @override
  void initState() {
    super.initState();
    // Set default selection to 'All'
    _selectedCriteria = 'All';
    _loadLecturers();
  }

  Future<void> _loadLecturers() async {
    if (_selectedCriteria == null) return;

    setState(() {
      _isLoading = true;
    });

    try {
      if (_selectedCriteria == 'All') {
        List<QueryDocumentSnapshot> allLecturers = [];
        
        // Fetch lecturers from each criteria category
        for (String criteria in _criteriaList.where((c) => c != 'All')) {
          final QuerySnapshot snapshot = await FirebaseFirestore.instance
              .collection('lecturers')
              .doc(criteria)
              .collection('details')
              .get();
              
          allLecturers.addAll(snapshot.docs);
        }

        setState(() {
          _lecturers = allLecturers;
          _filteredLecturers = allLecturers;
        });
      } else {
        final QuerySnapshot snapshot = await FirebaseFirestore.instance
            .collection('lecturers')
            .doc(_selectedCriteria)
            .collection('details')
            .get();

        setState(() {
          _lecturers = snapshot.docs;
          _filteredLecturers = _lecturers;
        });
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Error loading lecturers: $e',
            style: GoogleFonts.poppins(),
          ),
        ),
      );
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  void _searchLecturers() {
    setState(() {
      _filteredLecturers = _lecturers
          .where((lecturer) => (lecturer['name'] as String)
              .toLowerCase()
              .contains(_searchController.text.toLowerCase()))
          .toList();
    });
  }

  Future<void> _launchEmail(String email) async {
    final Uri emailLaunchUri = Uri(
      scheme: 'mailto',
      path: email,
    );
    
    if (await canLaunchUrl(emailLaunchUri)) {
      await launchUrl(emailLaunchUri);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Could not launch email client',
            style: GoogleFonts.poppins(),
          ),
        ),
      );
    }
  }

  void _showLecturerDetails(QueryDocumentSnapshot lecturer) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Profile Image
                Center(
                  child: Container(
                    width: 120,
                    height: 120,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: Colors.grey.shade100,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 10,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: lecturer['imageUrl'] != null
                          ? Image.network(
                              lecturer['imageUrl'],
                              fit: BoxFit.cover,
                            )
                          : Icon(
                              Icons.person_outline,
                              size: 60,
                              color: Colors.grey.shade400,
                            ),
                    ),
                  ),
                ),
                const SizedBox(height: 24),

                // Name
                Center(
                  child: Text(
                    lecturer['name'],
                    style: GoogleFonts.poppins(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey.shade900,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: 8),

                // Position
                Center(
                  child: Text(
                    lecturer['position'],
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      color: Colors.grey.shade600,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: 24),

                // Role
                _buildDetailRow(
                  Icons.work_outline,
                  'Department',
                  lecturer['criteria'],
                ),
                const SizedBox(height: 16),


                // Email
                InkWell(
                  onTap: () => _launchEmail(lecturer['email']),
                  child: _buildDetailRow(
                    Icons.email_outlined,
                    'Email',
                    lecturer['email'],
                    isLink: true,
                  ),
                ),
                const SizedBox(height: 24),

                // Details
                Text(
                  'About',
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.grey.shade900,
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade50,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.grey.shade200),
                  ),
                  child: Text(
                    lecturer['details'] ?? 'No details available',
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: Colors.grey.shade700,
                      height: 1.5,
                    ),
                  ),
                ),
                const SizedBox(height: 24),

                // Close Button
                Center(
                  child: TextButton(
                    onPressed: () => Navigator.pop(context),
                    style: TextButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      backgroundColor: Colors.blue.shade50,
                    ),
                    child: Text(
                      'Close',
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        color: Colors.blue.shade700,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDetailRow(IconData icon, String label, String? value, {bool isLink = false}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.blue.shade50,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            icon,
            size: 20,
            color: Colors.blue.shade700,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  color: Colors.grey.shade600,
                ),
              ),
              Text(
                value ?? 'N/A',
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  color: isLink ? Colors.blue.shade700 : Colors.grey.shade900,
                  decoration: isLink ? TextDecoration.underline : null,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Academic Staff',
          style: GoogleFonts.poppins(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            letterSpacing: 1,
            color: Colors.white,
          ),
        ),
        backgroundColor: Colors.purple.shade400,
        elevation: 0,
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
            colors: [Colors.blue.shade50, Colors.white],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  // Role Filter
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 10,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: DropdownButtonFormField<String>(
                      isExpanded: true,
                      value: _selectedCriteria,
                      hint: Text(
                        'Select Academic Department',
                        style: GoogleFonts.poppins(),
                      ),
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                        prefixIcon: Icon(Icons.work_outline),
                      ),
                      items: _criteriaList.map((criteria) {
                        return DropdownMenuItem(
                          value: criteria,
                          child: Text(
                            criteria,
                            style: GoogleFonts.poppins(),
                            overflow: TextOverflow.ellipsis,
                          ),
                        );
                      }).toList(),
                      onChanged: (value) {
                        setState(() {
                          _selectedCriteria = value;
                        });
                        _loadLecturers();
                      },
                    ),
                  ),
                  const SizedBox(height: 16),
                  
                  // Search Bar
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 10,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: TextField(
                      controller: _searchController,
                      onChanged: (value) => _searchLecturers(),
                      style: GoogleFonts.poppins(),
                      decoration: InputDecoration(
                        hintText: 'Search by name...',
                        hintStyle: GoogleFonts.poppins(color: Colors.grey),
                        prefixIcon: Icon(Icons.search, color: Colors.blue.shade400),
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.all(16),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Lecturer List
            Expanded(
              child: _isLoading
                  ? Center(
                      child: CircularProgressIndicator(),
                    )
                  : _filteredLecturers.isEmpty
                      ? Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.person_search,
                                size: 64,
                                color: Colors.grey.shade400,
                              ),
                              const SizedBox(height: 16),
                              Text(
                                'No lecturers found',
                                style: GoogleFonts.poppins(
                                  fontSize: 18,
                                  color: Colors.grey.shade600,
                                ),
                              ),
                            ],
                          ),
                        )
                      : ListView.builder(
                          padding: const EdgeInsets.all(16),
                          itemCount: _filteredLecturers.length,
                          itemBuilder: (context, index) {
                            var lecturer = _filteredLecturers[index];
                            return Container(
                              margin: const EdgeInsets.only(bottom: 16),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(20),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.05),
                                    blurRadius: 10,
                                    offset: const Offset(0, 5),
                                  ),
                                ],
                              ),
                              child: Material(
                                color: Colors.transparent,
                                child: InkWell(
                                  borderRadius: BorderRadius.circular(20),
                                  onTap: () => _showLecturerDetails(lecturer),
                                  child: Padding(
                                   padding: const EdgeInsets.all(16),
                                    child: Row(
                                      children: [
                                        GestureDetector(
                                          onTap: () => _showLecturerDetails(lecturer),
                                          child: Container(
                                            width: 80,
                                            height: 80,
                                            decoration: BoxDecoration(
                                              borderRadius: BorderRadius.circular(15),
                                              color: Colors.grey.shade100,
                                            ),
                                            child: ClipRRect(
                                              borderRadius: BorderRadius.circular(15),
                                              child: lecturer['imageUrl'] != null
                                                  ? Image.network(
                                                      lecturer['imageUrl'],
                                                      fit: BoxFit.cover,
                                                    )
                                                  : Icon(
                                                      Icons.person_outline,
                                                      size: 40,
                                                      color: Colors.grey.shade400,
                                                    ),
                                            ),
                                          ),
                                        ),
                                        const SizedBox(width: 16),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                lecturer['name'],
                                                style: GoogleFonts.poppins(
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.w600,
                                                  color: Colors.grey.shade900,
                                                ),
                                              ),
                                              const SizedBox(height: 4),
                                              Text(
                                                lecturer['position'],
                                                style: GoogleFonts.poppins(
                                                  fontSize: 14,
                                                  color: Colors.grey.shade600,
                                                ),
                                              ),
                                              const SizedBox(height: 8),
                                              InkWell(
                                                onTap: () => _launchEmail(lecturer['email']),
                                                child: Row(
                                                  children: [
                                                    Icon(
                                                      Icons.email_outlined,
                                                      size: 16,
                                                      color: Colors.blue.shade400,
                                                    ),
                                                    const SizedBox(width: 4),
                                                    Expanded(
                                                      child: Text(
                                                        lecturer['email'] ?? 'N/A',
                                                        style: GoogleFonts.poppins(
                                                          fontSize: 12,
                                                          color: Colors.blue.shade400,
                                                          decoration: TextDecoration.underline,
                                                        ),
                                                        maxLines: 1,
                                                        overflow: TextOverflow.ellipsis,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        Icon(
                                          Icons.chevron_right,
                                          color: Colors.grey.shade400,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
            ),
          ],
        ),
      ),
    );
  }
}