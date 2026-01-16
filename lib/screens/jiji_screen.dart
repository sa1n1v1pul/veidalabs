import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../controllers/jiji_controller.dart';

class JijiScreen extends StatefulWidget {
  const JijiScreen({super.key});

  @override
  State<JijiScreen> createState() => _JijiScreenState();
}

class _JijiScreenState extends State<JijiScreen> {
  final TextEditingController _textController = TextEditingController();
  late final JijiController controller;

  @override
  void initState() {
    super.initState();
    controller = Get.put(JijiController());
    _textController.text = 'Explain RAG';
    controller.updateQuery('Explain RAG');
    // Auto-load the response on init to match the design
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.sendQuery();
    });
    _textController.addListener(() {
      controller.updateQuery(_textController.text);
    });
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isTablet = screenWidth >= 600 && screenWidth < 1024;
    final isDesktop = screenWidth >= 1024;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: isDesktop ? 800 : (isTablet ? 600 : double.infinity),
            ),
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(
                horizontal: isDesktop ? 40 : (isTablet ? 32 : 20),
                vertical: isDesktop ? 40 : (isTablet ? 32 : 24),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Header Section
                  _buildHeader(),

                  SizedBox(height: isDesktop ? 40 : (isTablet ? 32 : 24)),

                  // AI Avatar
                  _buildAvatar(isDesktop, isTablet),

                  // Input Field
                  _buildInputField(controller, isDesktop, isTablet),

                  SizedBox(height: isDesktop ? 32 : (isTablet ? 24 : 20)),

                  // Jiji's Response
                  Obx(() => _buildResponse(controller, isDesktop, isTablet)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      children: [
        Text(
          'Jiji',
          style: GoogleFonts.poppins(
            fontSize: 48,
            fontWeight: FontWeight.bold,
            color: Colors.black,
            height: 1.2,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'Your AI Friend',
          style: GoogleFonts.poppins(
            fontSize: 16,
            fontWeight: FontWeight.normal,
            color: Colors.grey[600],
          ),
        ),
      ],
    );
  }

  Widget _buildAvatar(bool isDesktop, bool isTablet) {
    final size = isDesktop ? 200.0 : (isTablet ? 160.0 : 140.0);

    return Image.asset(
      'assets/images/ai.png',
      width: size,
      height: size,
      fit: BoxFit.contain,
      errorBuilder: (context, error, stackTrace) {
        // Fallback if image not found
        return Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Colors.blue[50]!, Colors.blue[100]!],
            ),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(Icons.face, size: size * 0.5, color: Colors.blue[300]),
        );
      },
    );
  }

  Widget _buildInputField(
    JijiController controller,
    bool isDesktop,
    bool isTablet,
  ) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: TextField(
        controller: _textController,
        readOnly: true,
        style: GoogleFonts.poppins(
          fontSize: isDesktop ? 16 : (isTablet ? 15 : 14),
          color: Colors.black87,
        ),
        decoration: InputDecoration(
          hintText: 'Ask me anything...',
          hintStyle: GoogleFonts.poppins(
            fontSize: isDesktop ? 16 : (isTablet ? 15 : 14),
            color: Colors.grey[500],
          ),
          prefixIcon: Icon(Icons.search_rounded, color: Colors.grey[600]),
          suffixIcon: Obx(
            () => controller.queryText.value.isNotEmpty
                ? IconButton(
                    icon: Transform.rotate(
                      angle: -0.75, // Slight rotation (about 17 degrees)
                      child: const Icon(
                        Icons.send_rounded,
                        color: Color(
                          0xFF17A2B8,
                        ), // Teal color same as Open button
                      ),
                    ),
                    onPressed: null, // Disabled functionality
                  )
                : const SizedBox.shrink(),
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          filled: true,
          fillColor: Colors.white,
          contentPadding: EdgeInsets.symmetric(
            horizontal: isDesktop ? 20 : 16,
            vertical: isDesktop ? 18 : 16,
          ),
        ),
      ),
    );
  }

  Widget _buildResponse(
    JijiController controller,
    bool isDesktop,
    bool isTablet,
  ) {
    if (controller.isLoading.value) {
      return Container(
        padding: EdgeInsets.all(isDesktop ? 32 : (isTablet ? 28 : 24)),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              blurRadius: 10,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: const Center(child: CircularProgressIndicator()),
      );
    }

    final response = controller.jijiResponse.value;
    if (response == null) {
      return const SizedBox.shrink();
    }

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(isDesktop ? 32 : (isTablet ? 28 : 24)),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title
          Text(
            response.title,
            style: GoogleFonts.poppins(
              fontSize: isDesktop ? 20 : (isTablet ? 18 : 16),
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),

          SizedBox(height: isDesktop ? 16 : 12),

          // Explanation
          _buildExplanationText(response.explanation, isDesktop, isTablet),

          if (response.features.isNotEmpty) ...[
            SizedBox(height: isDesktop ? 20 : 16),
            // Features List
            ...response.features.map(
              (feature) => Padding(
                padding: EdgeInsets.only(bottom: isDesktop ? 12 : 8),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '• ',
                      style: GoogleFonts.poppins(
                        fontSize: isDesktop ? 16 : (isTablet ? 15 : 14),
                        color: Colors.black87,
                      ),
                    ),
                    Expanded(
                      child: Text(
                        feature,
                        style: GoogleFonts.poppins(
                          fontSize: isDesktop ? 16 : (isTablet ? 15 : 14),
                          fontWeight: FontWeight.normal,
                          color: Colors.black87,
                          height: 1.5,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],

          if (response.resources.isNotEmpty) ...[
            SizedBox(height: isDesktop ? 24 : 20),
            // Resources
            ...response.resources.map(
              (resource) => Padding(
                padding: EdgeInsets.only(bottom: isDesktop ? 16 : 12),
                child: _buildResourceCard(resource, isDesktop, isTablet),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildResourceCard(
    ResourceItem resource,
    bool isDesktop,
    bool isTablet,
  ) {
    return Container(
      padding: EdgeInsets.all(isDesktop ? 14 : (isTablet ? 12 : 8)),

      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Row(
        children: [
          // Icon
          _buildResourceIcon(resource, isDesktop, isTablet),

          SizedBox(width: isDesktop ? 8 : 5),

          // Title and Subtitle
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  resource.title,
                  style: GoogleFonts.poppins(
                    fontSize: isDesktop ? 15 : (isTablet ? 14 : 13),
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  resource.subtitle,
                  style: GoogleFonts.poppins(
                    fontSize: isDesktop ? 13 : (isTablet ? 12 : 11),
                    fontWeight: FontWeight.normal,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),

          SizedBox(width: isDesktop ? 16 : 12),

          // Button
          ElevatedButton(
            onPressed: () {
              // Handle button press
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: resource.buttonColor,
              foregroundColor: Colors.white,
              padding: EdgeInsets.symmetric(
                horizontal: isDesktop ? 20 : (isTablet ? 18 : 16),
                vertical: isDesktop ? 12 : (isTablet ? 10 : 8),
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(6),
              ),
              elevation: 0,
            ),
            child: Text(
              resource.buttonText,
              style: GoogleFonts.poppins(
                fontSize: isDesktop ? 14 : (isTablet ? 13 : 12),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildResourceIcon(
    ResourceItem resource,
    bool isDesktop,
    bool isTablet,
  ) {
    final iconSize = isDesktop ? 52.0 : (isTablet ? 48.0 : 44.0);

    // Check if it's PowerPoint (icon is 'P') or YouTube (icon is '▶')
    if (resource.icon == 'P') {
      // PowerPoint: Use pp-logo.png image
      return Image.asset(
        'assets/images/pp-logo.png',
        width: iconSize,
        height: iconSize,
        fit: BoxFit.contain,
        errorBuilder: (context, error, stackTrace) {
          // Fallback if image not found
          return Container(
            width: iconSize,
            height: iconSize,
            decoration: BoxDecoration(
              color: Colors.red[600],
              borderRadius: BorderRadius.circular(6),
            ),
            child: Center(
              child: Text(
                'P',
                style: GoogleFonts.poppins(
                  fontSize: isDesktop ? 20 : (isTablet ? 18 : 16),
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          );
        },
      );
    } else if (resource.icon == '▶') {
      // YouTube: Use yt-logo.png image
      return Image.asset(
        'assets/images/yt-logo.png',
        width: iconSize,
        height: iconSize,
        fit: BoxFit.contain,
        errorBuilder: (context, error, stackTrace) {
          // Fallback if image not found
          return Container(
            width: iconSize,
            height: iconSize,
            decoration: BoxDecoration(
              color: Colors.red[600],
              borderRadius: BorderRadius.circular(6),
            ),
            child: Center(
              child: Icon(
                Icons.play_arrow,
                color: Colors.white,
                size: isDesktop ? 26 : (isTablet ? 24 : 22),
              ),
            ),
          );
        },
      );
    } else {
      // Fallback for other icons
      return Container(
        width: iconSize,
        height: iconSize,
        decoration: BoxDecoration(
          color: Colors.red[100],
          borderRadius: BorderRadius.circular(6),
        ),
        child: Center(
          child: Text(
            resource.icon,
            style: GoogleFonts.poppins(
              fontSize: isDesktop ? 18 : (isTablet ? 16 : 14),
              fontWeight: FontWeight.bold,
              color: Colors.red[700],
            ),
          ),
        ),
      );
    }
  }

  Widget _buildExplanationText(
    String explanation,
    bool isDesktop,
    bool isTablet,
  ) {
    final baseStyle = GoogleFonts.poppins(
      fontSize: isDesktop ? 14 : (isTablet ? 13 : 12),
      fontWeight: FontWeight.normal,
      color: Colors.black87,
      height: 1.5,
    );

    // Check if explanation contains "Retrieval-Augmented Generation (RAG)"
    if (explanation.contains('Retrieval-Augmented Generation (RAG)')) {
      final parts = explanation.split('Retrieval-Augmented Generation (RAG)');
      return RichText(
        text: TextSpan(
          style: baseStyle,
          children: [
            if (parts[0].isNotEmpty) TextSpan(text: parts[0]),
            TextSpan(
              text: 'Retrieval-Augmented Generation (RAG)',
              style: baseStyle.copyWith(fontWeight: FontWeight.bold),
            ),
            if (parts.length > 1 && parts[1].isNotEmpty)
              TextSpan(text: parts[1]),
          ],
        ),
      );
    } else {
      // If RAG text not found, return normal text
      return Text(explanation, style: baseStyle);
    }
  }
}
