import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Image Gallery Grid',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: const GalleryScreen(),
    );
  }
}

// ── Data Model ────────────────────────────────────────────────────────────────
class GalleryImage {
  final String url;
  final String title;
  final String category;

  const GalleryImage({
    required this.url,
    required this.title,
    required this.category,
  });
}

// ── Gallery Data ──────────────────────────────────────────────────────────────
const List<GalleryImage> galleryImages = [
  GalleryImage(
    url: 'https://picsum.photos/seed/mountains/400/300',
    title: 'Mountains',
    category: 'Nature',
  ),
  GalleryImage(
    url: 'https://picsum.photos/seed/ocean/400/300',
    title: 'Ocean',
    category: 'Nature',
  ),
  GalleryImage(
    url: 'https://picsum.photos/seed/forest/400/300',
    title: 'Forest',
    category: 'Nature',
  ),
  GalleryImage(
    url: 'https://picsum.photos/seed/city/400/300',
    title: 'City',
    category: 'Urban',
  ),
  GalleryImage(
    url: 'https://picsum.photos/seed/architecture/400/300',
    title: 'Architecture',
    category: 'Urban',
  ),
  GalleryImage(
    url: 'https://picsum.photos/seed/street/400/300',
    title: 'Street',
    category: 'Urban',
  ),
];

// ── Main Screen ───────────────────────────────────────────────────────────────
class GalleryScreen extends StatelessWidget {
  const GalleryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Split images into rows of 3
    final row1 = galleryImages.sublist(0, 3);
    final row2 = galleryImages.sublist(3, 6);

    return Scaffold(
      backgroundColor: const Color(0xFF0F1117),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0F1117),
        elevation: 0,
        title: const Text(
          'Gallery',
          style: TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.5,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Icon(Icons.tune_rounded, color: Colors.teal.shade300),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Section Header ──────────────────────────────────
            _SectionHeader(title: 'Nature', count: row1.length),
            const SizedBox(height: 12),

            // ── Row 1 ───────────────────────────────────────────
            Row(
              children: row1
                  .map((img) => Expanded(child: _ImageCard(image: img)))
                  .toList(),
            ),

            const SizedBox(height: 24),

            // ── Section Header ──────────────────────────────────
            _SectionHeader(title: 'Urban', count: row2.length),
            const SizedBox(height: 12),

            // ── Row 2 ───────────────────────────────────────────
            Row(
              children: row2
                  .map((img) => Expanded(child: _ImageCard(image: img)))
                  .toList(),
            ),

            const SizedBox(height: 24),

            // ── Featured / Large Card ───────────────────────────
            _SectionHeader(title: 'Featured', count: 1),
            const SizedBox(height: 12),
            _FeaturedCard(),
          ],
        ),
      ),
    );
  }
}

// ── Section Header Widget ─────────────────────────────────────────────────────
class _SectionHeader extends StatelessWidget {
  final String title;
  final int count;

  const _SectionHeader({required this.title, required this.count});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 4,
          height: 20,
          decoration: BoxDecoration(
            color: Colors.teal.shade300,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(width: 10),
        Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 17,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.3,
          ),
        ),
        const SizedBox(width: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
          decoration: BoxDecoration(
            color: Colors.teal.withOpacity(0.15),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            '$count photos',
            style: TextStyle(
              color: Colors.teal.shade300,
              fontSize: 11,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }
}

// ── Image Card Widget ─────────────────────────────────────────────────────────
class _ImageCard extends StatelessWidget {
  final GalleryImage image;

  const _ImageCard({required this.image});

  @override
  Widget build(BuildContext context) {
    return Container(
      // Padding around each image card
      padding: const EdgeInsets.all(5),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.4),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(14),
          child: Stack(
            children: [
              // ── Network Image ───────────────────────────────
              Image.network(
                image.url,
                height: 120,
                width: double.infinity,
                fit: BoxFit.cover,
                // Loading placeholder
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return Container(
                    height: 120,
                    color: const Color(0xFF1E2030),
                    child: Center(
                      child: CircularProgressIndicator(
                        value: loadingProgress.expectedTotalBytes != null
                            ? loadingProgress.cumulativeBytesLoaded /
                                  loadingProgress.expectedTotalBytes!
                            : null,
                        color: Colors.teal,
                        strokeWidth: 2,
                      ),
                    ),
                  );
                },
                // Error fallback
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    height: 120,
                    color: const Color(0xFF1E2030),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.broken_image_outlined,
                          color: Colors.grey.shade600,
                          size: 28,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'No image',
                          style: TextStyle(
                            color: Colors.grey.shade600,
                            fontSize: 10,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),

              // ── Gradient overlay + label ────────────────────
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                      colors: [
                        Colors.black.withOpacity(0.75),
                        Colors.transparent,
                      ],
                    ),
                  ),
                  child: Text(
                    image.title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.3,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Featured Card Widget ──────────────────────────────────────────────────────
class _FeaturedCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      // Padding around the featured image
      padding: const EdgeInsets.all(5),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: Colors.teal.withOpacity(0.25),
              blurRadius: 20,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(18),
          child: Stack(
            children: [
              // ── Full-width Network Image ──────────────────────
              Image.network(
                'https://picsum.photos/seed/landscape/800/350',
                height: 200,
                width: double.infinity,
                fit: BoxFit.cover,
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return Container(
                    height: 200,
                    color: const Color(0xFF1E2030),
                    child: const Center(
                      child: CircularProgressIndicator(
                        color: Colors.teal,
                        strokeWidth: 2,
                      ),
                    ),
                  );
                },
              ),

              // ── Overlay text ──────────────────────────────────
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                      colors: [
                        Colors.black.withOpacity(0.85),
                        Colors.transparent,
                      ],
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.teal.shade400,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Text(
                          'FEATURED',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 1.2,
                          ),
                        ),
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        'Landscape of the Week',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.3,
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
  }
}
