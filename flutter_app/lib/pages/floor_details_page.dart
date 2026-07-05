import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'dart:async';
import 'dart:ui';
import 'dart:io';


// Custom painter for watermark
class WatermarkPainter extends CustomPainter {
  final String text;
  final double opacity;

  WatermarkPainter({
    required this.text,
    required this.opacity,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.black.withOpacity(opacity)
      ..strokeWidth = 1.0
      ..style = PaintingStyle.fill;

    final textPainter = TextPainter(
      text: TextSpan(
        text: text,
        style: TextStyle(
          color: Colors.black.withOpacity(opacity),
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
      ),
      textDirection: TextDirection.ltr,
    );
    textPainter.layout();

    // Create diagonal pattern of watermarks
    for (double i = -size.width; i < size.width * 2; i += textPainter.width + 80) {
      for (double j = -size.height; j < size.height * 2; j += textPainter.height + 80) {
        canvas.save();
        canvas.translate(i, j);
        canvas.rotate(-0.5); // Rotate text slightly
        textPainter.paint(canvas, Offset.zero);
        canvas.restore();
      }
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}

// Screenshot Protection Mixin
mixin ScreenshotProtection<T extends StatefulWidget> on State<T> {
  Timer? _securityTimer;
  bool _isSecure = true;
   static const platform = MethodChannel('com.example.miitguide/screenshot');

  @override
  void initState() {
    super.initState();
    _initializeScreenshotProtection();
  }

  @override
  void dispose() {
    _securityTimer?.cancel();
    super.dispose();
  }

  Future<void> _initializeScreenshotProtection() async {
    if (Platform.isAndroid) {
      try {
        await platform.invokeMethod('setSecureScreen');
      } catch (e) {
        print('Error setting secure screen: $e');
      }
    }

    _enableSecureMode();
    _securityTimer = Timer.periodic(Duration(milliseconds: 100), (_) {
      _checkSecurity();
    });
  }

  void _enableSecureMode() {
    if (!mounted) return;
    setState(() => _isSecure = true);
  }

  void _checkSecurity() {
    if (!mounted) return;
    setState(() {
      _isSecure = true;
    });
  }

   Widget buildSecureContent(Widget child) {
    return Stack(
      children: [
        child, // Original content is now on top to handle gestures
        if (_isSecure)
          Positioned.fill(
            child: IgnorePointer( // Add this to allow touches to pass through
              child: Stack(
                children: [
                  BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 0.0, sigmaY: 0.0),
                    child: ShaderMask(
                      shaderCallback: (Rect bounds) {
                        return LinearGradient(
                          colors: [
                            Colors.transparent,
                            Colors.white.withOpacity(0.05), // Reduced opacity
                          ],
                          stops: const [0.0, 0.5],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ).createShader(bounds);
                      },
                      blendMode: BlendMode.screen,
                      child: Container(
                        color: Colors.black.withOpacity(0.01), // Reduced opacity
                      ),
                    ),
                  ),
                  CustomPaint(
                    painter: WatermarkPainter(
                      text: "",
                      opacity: 0.03, // Reduced opacity
                    ),
                    size: Size.infinite,
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

// Main Floor Details Page
class FloorDetailsPage extends StatefulWidget {
  final String floorName;

  FloorDetailsPage({required this.floorName});

  @override
  State<FloorDetailsPage> createState() => _FloorDetailsPageState();
}

class _FloorDetailsPageState extends State<FloorDetailsPage> 
    with SingleTickerProviderStateMixin, ScreenshotProtection {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  late AnimationController _animationController;
  late Animation<double> _animation;
  String? selectedPointId;
  String? layoutImageUrl;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: Duration(milliseconds: 300),
      vsync: this,
    );
    _animation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    );
    _loadLayoutData();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  Future<void> _loadLayoutData() async {
    try {
      final layoutDoc = await _firestore
          .collection('floor_layouts')
          .doc(widget.floorName)
          .get();

      if (layoutDoc.exists) {
        setState(() {
          layoutImageUrl = layoutDoc.data()?['layoutImageUrl'];
        });
      }
    } catch (e) {
      print('Error loading layout: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: Text(
          widget.floorName,
          style: GoogleFonts.poppins(
            fontSize: 18,
            fontWeight: FontWeight.bold,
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
        actions: [
          Tooltip(
            message: 'Screenshot Protected',
            child: Icon(Icons.security, color: Colors.white),
          ),
          SizedBox(width: 16),
        ],
      ),
      body: buildSecureContent(
        StreamBuilder<QuerySnapshot>(
          stream: _firestore
              .collection('floor_layouts')
              .doc(widget.floorName)
              .collection('points')
              .snapshots(),
          builder: (context, AsyncSnapshot<QuerySnapshot> pointsSnapshot) {
            if (!pointsSnapshot.hasData) {
              return _buildLoadingIndicator();
            }

            var points = pointsSnapshot.data!.docs;
            
            return Stack(
              children: [
                if (layoutImageUrl != null)
                  SingleChildScrollView(
                    child: Stack(
                      children: [
                        Image.network(
                          layoutImageUrl!,
                          width: double.infinity,
                          fit: BoxFit.contain,
                        ),
                        ...points.map((point) {
                          final data = point.data() as Map<String, dynamic>;
                          return Positioned(
                            left: data['x'].toDouble(),
                            top: data['y'].toDouble(),
                            child: GestureDetector(
                              onTap: () {
                                setState(() {
                                  selectedPointId = point.id;
                                });
                                _animationController.forward();
                              },
                              child: _buildPointLabel(
                                data['label'],
                                data['fontSize']?.toDouble() ?? 14,
                                data['isVertical'] ?? false,
                                Color(data['backgroundColor'] ?? Colors.white.value),
                                Color(data['textColor'] ?? Colors.black87.value),
                              ),
                            ),
                          );
                        }).toList(),
                      ],
                    ),
                  )
                else
                  _buildEmptyState('No layout available', Icons.image_not_supported),

                if (selectedPointId != null)
                  AnimatedBuilder(
                    animation: _animation,
                    builder: (context, child) {
                      return Positioned(
                        left: 0,
                        right: 0,
                        bottom: 0,
                        height: MediaQuery.of(context).size.height * 0.6 * _animation.value,
                        child: GestureDetector(
                          onVerticalDragEnd: (details) {
                            if (details.primaryVelocity! > 0) {
                              _animationController.reverse().then((_) {
                                setState(() {
                                  selectedPointId = null;
                                });
                              });
                            }
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.vertical(
                                top: Radius.circular(20),
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.1),
                                  blurRadius: 10,
                                  offset: Offset(0, -5),
                                ),
                              ],
                            ),
                            child: Column(
                              children: [
                                Container(
                                  width: 40,
                                  height: 4,
                                  margin: EdgeInsets.symmetric(vertical: 12),
                                  decoration: BoxDecoration(
                                    color: Colors.grey.shade300,
                                    borderRadius: BorderRadius.circular(2),
                                  ),
                                ),
                                Expanded(
                                  child: StreamBuilder<QuerySnapshot>(
                                    stream: _firestore
                                        .collection('floor_layouts')
                                        .doc(widget.floorName)
                                        .collection('points')
                                        .doc(selectedPointId)
                                        .collection('images')
                                        .snapshots(),
                                    builder: (context, imagesSnapshot) {
                                      if (!imagesSnapshot.hasData) {
                                        return _buildLoadingIndicator();
                                      }

                                      var images = imagesSnapshot.data!.docs;
                                      
                                      if (images.isEmpty) {
                                        return _buildEmptyState(
                                          'No images available',
                                          Icons.image_not_supported,
                                        );
                                      }

                                      return CarouselSlider.builder(
                                        itemCount: images.length,
                                        itemBuilder: (context, index, realIndex) {
                                          var imageData = images[index].data() as Map<String, dynamic>;
                                          return GestureDetector(
                                            onTap: () => _viewImage(context, imageData['imageUrl']),
                                            child: Container(
                                              margin: EdgeInsets.symmetric(horizontal: 8),
                                              decoration: BoxDecoration(
                                                borderRadius: BorderRadius.circular(20),
                                                boxShadow: [
                                                  BoxShadow(
                                                    color: Colors.black.withOpacity(0.1),
                                                    blurRadius: 10,
                                                    offset: Offset(0, 4),
                                                  ),
                                                ],
                                              ),
                                              child: ClipRRect(
                                                borderRadius: BorderRadius.circular(20),
                                                child: Stack(
                                                  fit: StackFit.expand,
                                                  children: [
                                                    Image.network(
                                                      imageData['imageUrl'],
                                                      fit: BoxFit.cover,
                                                    ),
                                                    Container(
                                                      decoration: BoxDecoration(
                                                        gradient: LinearGradient(
                                                          colors: [
                                                            Colors.transparent,
                                                            Colors.black.withOpacity(0.7),
                                                          ],
                                                          begin: Alignment.topCenter,
                                                          end: Alignment.bottomCenter,
                                                        ),
                                                      ),
                                                    ),
                                                    Positioned(
                                                      bottom: 20,
                                                      left: 20,
                                                      right: 20,
                                                      child: Text(
                                                        imageData['description'] ?? '',
                                                        style: GoogleFonts.poppins(
                                                          color: Colors.white,
                                                          fontSize: 16,
                                                          fontWeight: FontWeight.w600,
                                                        ),
                                                        textAlign: TextAlign.center,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          );
                                        },
                                        options: CarouselOptions(
                                          height: double.infinity,
                                          enlargeCenterPage: true,
                                          autoPlay: true,
                                          autoPlayInterval: Duration(seconds: 4),
                                          autoPlayAnimationDuration: Duration(milliseconds: 800),
                                          autoPlayCurve: Curves.easeInOutCubic,
                                          viewportFraction: 0.85,
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildPointLabel(
    String label,
    double fontSize,
    bool isVertical,
    Color backgroundColor,
    Color textColor,
  ) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: backgroundColor.withOpacity(0.9),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Colors.purple.shade200,
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: RotatedBox(
        quarterTurns: isVertical ? 1 : 0,
        child: Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: fontSize,
            fontWeight: FontWeight.w500,
            color: textColor,
          ),
        ),
      ),
    );
  }

  Widget _buildLoadingIndicator() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(
            color: Colors.purple.shade400,
          ),
          const SizedBox(height: 16),
          Text(
            'Loading...',
            style: GoogleFonts.poppins(
              fontSize: 16,
              color: Colors.grey.shade600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState(String message, IconData icon) {
    return Center(
     child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.purple.shade50,
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              size: 60,
              color: Colors.purple.shade300,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            message,
            style: GoogleFonts.poppins(
              fontSize: 18,
              fontWeight: FontWeight.w500,
              color: Colors.grey.shade700,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Check back later for updates',
            style: GoogleFonts.poppins(
              fontSize: 14,
              color: Colors.grey.shade500,
            ),
          ),
        ],
      ),
    );
  }

  void _viewImage(BuildContext context, String imageUrl) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) => GestureDetector(
        onTap: () => Navigator.pop(context),
        child: Container(
          color: Colors.black87,
          child: Center(
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 20),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.5),
                          blurRadius: 20,
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: Image.network(
                        imageUrl,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextButton.icon(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.close, color: Colors.white),
                    label: Text(
                      "Close",
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}