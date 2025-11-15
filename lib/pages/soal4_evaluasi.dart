import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class Soal5EvaluasiPage extends StatefulWidget {
  const Soal5EvaluasiPage({super.key});

  @override
  State<Soal5EvaluasiPage> createState() => _Soal5EvaluasiPageState();
}

class _Soal5EvaluasiPageState extends State<Soal5EvaluasiPage> {
  int _selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: CustomScrollView(
        slivers: [
          // Modern App Bar
          SliverAppBar(
            expandedHeight: 180,
            floating: false,
            pinned: true,
            elevation: 0,
            backgroundColor: AppColors.primary,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      AppColors.primary,
                      AppColors.primary.withOpacity(0.8),
                    ],
                  ),
                ),
                child: Stack(
                  children: [
                    Positioned(
                      top: -50,
                      right: -50,
                      child: Container(
                        width: 200,
                        height: 200,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white.withOpacity(0.1),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 60, 20, 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.2),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: const Icon(
                                  Icons.assessment_rounded,
                                  color: Colors.white,
                                  size: 24,
                                ),
                              ),
                              const SizedBox(width: 12),
                              const Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Evaluasi UX',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 24,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    SizedBox(height: 2),
                                    Text(
                                      'Analisis Desain & Material Design',
                                      style: TextStyle(
                                        color: Colors.white70,
                                        fontSize: 14,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Tab Selector
          SliverToBoxAdapter(
            child: Container(
              margin: const EdgeInsets.fromLTRB(20, 20, 20, 0),
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Expanded(
                    child: _TabButton(
                      label: 'Nilai UX',
                      icon: Icons.stars_rounded,
                      isSelected: _selectedTab == 0,
                      onTap: () => setState(() => _selectedTab = 0),
                    ),
                  ),
                  Expanded(
                    child: _TabButton(
                      label: 'Improvement',
                      icon: Icons.trending_up_rounded,
                      isSelected: _selectedTab == 1,
                      onTap: () => setState(() => _selectedTab = 1),
                    ),
                  ),
                  Expanded(
                    child: _TabButton(
                      label: 'Material Design',
                      icon: Icons.palette_rounded,
                      isSelected: _selectedTab == 2,
                      onTap: () => setState(() => _selectedTab = 2),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Content
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: _buildTabContent(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabContent() {
    switch (_selectedTab) {
      case 0:
        return _UXValuesSection();
      case 1:
        return _ImprovementSection();
      case 2:
        return _MaterialDesignSection();
      default:
        return const SizedBox();
    }
  }
}

class _TabButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  const _TabButton({
    required this.label,
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          gradient: isSelected
              ? LinearGradient(
                  colors: [
                    AppColors.primary,
                    AppColors.primary.withOpacity(0.8),
                  ],
                )
              : null,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Icon(
              icon,
              color: isSelected ? Colors.white : Colors.grey[600],
              size: 20,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: isSelected ? Colors.white : Colors.grey[600],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _UXValuesSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final values = [
      {
        "title": "Konsistensi Layout",
        "description":
            "Grid 2 kolom dengan spacing seragam menciptakan ritme visual yang mudah diprediksi. Pengguna dapat dengan cepat memahami struktur konten.",
        "icon": Icons.grid_view_rounded,
        "color": const Color(0xFF2563EB),
        "score": "95%",
      },
      {
        "title": "Hierarki Visual",
        "description":
            "Icon utama → Nama produk → Harga. Urutan yang jelas memandu mata pengguna mengikuti alur informasi yang logis.",
        "icon": Icons.layers_rounded,
        "color": const Color(0xFF8B5CF6),
        "score": "92%",
      },
      {
        "title": "Warna & Kontras",
        "description":
            "Palet warna lembut dengan kontras yang cukup memastikan teks tetap mudah dibaca tanpa melelahkan mata pengguna.",
        "icon": Icons.palette_rounded,
        "color": const Color(0xFF10B981),
        "score": "90%",
      },
      {
        "title": "Interaksi Informatif",
        "description":
            "Setiap interaksi memberikan feedback yang jelas melalui SnackBar, ripple effect, dan animasi yang smooth.",
        "icon": Icons.touch_app_rounded,
        "color": const Color(0xFFF59E0B),
        "score": "88%",
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                const Color(0xFF2563EB).withOpacity(0.1),
                const Color(0xFF8B5CF6).withOpacity(0.1),
              ],
            ),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.emoji_events_rounded,
                  color: Color(0xFFF59E0B),
                  size: 24,
                ),
              ),
              const SizedBox(width: 16),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Nilai UX Terbaik',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Aspek yang membuat desain ini excellent',
                      style: TextStyle(
                        fontSize: 13,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        ...values.map(
          (value) => _ValueCard(
            title: value["title"] as String,
            description: value["description"] as String,
            icon: value["icon"] as IconData,
            color: value["color"] as Color,
            score: value["score"] as String,
          ),
        ),
      ],
    );
  }
}

class _ValueCard extends StatelessWidget {
  final String title;
  final String description;
  final IconData icon;
  final Color color;
  final String score;

  const _ValueCard({
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
    required this.score,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.1),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [color.withOpacity(0.2), color.withOpacity(0.1)],
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color, size: 24),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          title,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: color.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          score,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: color,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    description,
                    style: TextStyle(
                      fontSize: 13,
                      height: 1.5,
                      color: Colors.grey[700],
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
}

class _ImprovementSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final improvements = [
      {
        "title": "Spacing & Whitespace",
        "current": "Spacing sudah baik, namun bisa lebih lega",
        "suggestion":
            "Tambahkan 4-8px padding ekstra pada card untuk breathing room yang lebih baik. Ini akan membuat desain terasa lebih premium.",
        "priority": "Medium",
        "icon": Icons.space_bar_rounded,
        "color": const Color(0xFFF59E0B),
      },
      {
        "title": "Loading & Error States",
        "current": "Belum ada handling untuk loading dan error",
        "suggestion":
            "Implementasikan shimmer loading untuk skeleton screen dan error state dengan retry button. Ini meningkatkan perceived performance.",
        "priority": "High",
        "icon": Icons.refresh_rounded,
        "color": const Color(0xFFEF4444),
      },
      {
        "title": "Onboarding & Tooltips",
        "current": "Tidak ada guidance untuk user baru",
        "suggestion":
            "Tambahkan tooltip untuk first-time users dan micro-interactions yang memberikan feedback visual saat hover atau tap.",
        "priority": "Low",
        "icon": Icons.help_outline_rounded,
        "color": const Color(0xFF2563EB),
      },
      {
        "title": "Accessibility",
        "current": "Kontras warna sudah cukup baik",
        "suggestion":
            "Tambahkan semantic labels untuk screen readers, support untuk font scaling, dan pastikan semua interactive elements memiliki minimum tap target 44x44px.",
        "priority": "High",
        "icon": Icons.accessibility_rounded,
        "color": const Color(0xFF8B5CF6),
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                const Color(0xFF10B981).withOpacity(0.1),
                const Color(0xFF059669).withOpacity(0.1),
              ],
            ),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.trending_up_rounded,
                  color: Color(0xFF10B981),
                  size: 24,
                ),
              ),
              const SizedBox(width: 16),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Area Peningkatan',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Aspek yang bisa dioptimalkan lebih lanjut',
                      style: TextStyle(
                        fontSize: 13,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        ...improvements.map(
          (item) => _ImprovementCard(
            title: item["title"] as String,
            current: item["current"] as String,
            suggestion: item["suggestion"] as String,
            priority: item["priority"] as String,
            icon: item["icon"] as IconData,
            color: item["color"] as Color,
          ),
        ),
      ],
    );
  }
}

class _ImprovementCard extends StatelessWidget {
  final String title;
  final String current;
  final String suggestion;
  final String priority;
  final IconData icon;
  final Color color;

  const _ImprovementCard({
    required this.title,
    required this.current,
    required this.suggestion,
    required this.priority,
    required this.icon,
    required this.color,
  });

  Color get priorityColor {
    switch (priority) {
      case 'High':
        return const Color(0xFFEF4444);
      case 'Medium':
        return const Color(0xFFF59E0B);
      default:
        return const Color(0xFF10B981);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(icon, color: color, size: 20),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: priorityColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    priority,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color: priorityColor,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.grey[50],
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey[200]!),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.info_outline,
                        size: 14,
                        color: Colors.grey[600],
                      ),
                      const SizedBox(width: 6),
                      Text(
                        'Kondisi Saat Ini',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: Colors.grey[700],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    current,
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.grey[600],
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withOpacity(0.05),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: color.withOpacity(0.2)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.lightbulb_outline, size: 14, color: color),
                      const SizedBox(width: 6),
                      Text(
                        'Rekomendasi',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: color,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    suggestion,
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.grey[700],
                      height: 1.4,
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
}

class _MaterialDesignSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final principles = [
      {
        "title": "Elevation & Shadow",
        "description":
            "Menggunakan Card dengan elevation untuk menciptakan depth dan layer yang jelas. Shadow membantu membedakan konten dari background.",
        "examples": [
          "Card elevation 3-6 untuk konten utama",
          "Shadow blur radius 10-20px untuk soft effect",
          "Offset (0, 4-8) untuk natural shadow direction",
        ],
        "icon": Icons.layers_rounded,
        "color": const Color(0xFF2563EB),
      },
      {
        "title": "Color & Contrast",
        "description":
            "Implementasi color system yang konsisten dengan primary, accent, dan neutral colors. Kontras minimum 4.5:1 untuk readability.",
        "examples": [
          "Primary color untuk action buttons",
          "Accent color untuk highlights dan CTAs",
          "Neutral colors untuk text hierarchy",
        ],
        "icon": Icons.palette_rounded,
        "color": const Color(0xFF10B981),
      },
      {
        "title": "Typography Hierarchy",
        "description":
            "Menggunakan scale typography yang jelas dengan size, weight, dan color yang berbeda untuk setiap level informasi.",
        "examples": [
          "Heading: 18-24px, Bold (w700)",
          "Body: 13-16px, Regular/Medium (w400-w500)",
          "Caption: 11-12px, Regular (w400)",
        ],
        "icon": Icons.text_fields_rounded,
        "color": const Color(0xFF8B5CF6),
      },
      {
        "title": "Interactive Feedback",
        "description":
            "Setiap interaksi memberikan visual feedback yang jelas melalui ripple effect, state changes, dan animations.",
        "examples": [
          "InkWell ripple untuk tap feedback",
          "SnackBar untuk action confirmation",
          "Smooth animations dengan duration 200-400ms",
        ],
        "icon": Icons.touch_app_rounded,
        "color": const Color(0xFFF59E0B),
      },
      {
        "title": "Spacing & Alignment",
        "description":
            "Menggunakan 8pt grid system untuk consistency. Spacing yang konsisten menciptakan rhythm visual yang harmonis.",
        "examples": [
          "Padding: 8, 12, 16, 20, 24px",
          "Margin: 8, 12, 16px untuk spacing",
          "Border radius: 12, 16, 20px untuk modern look",
        ],
        "icon": Icons.grid_4x4_rounded,
        "color": const Color(0xFFEC4899),
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                const Color(0xFF8B5CF6).withOpacity(0.1),
                const Color(0xFFEC4899).withOpacity(0.1),
              ],
            ),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.design_services_rounded,
                  color: Color(0xFF8B5CF6),
                  size: 24,
                ),
              ),
              const SizedBox(width: 16),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Prinsip Material Design',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Implementasi guideline yang diterapkan',
                      style: TextStyle(
                        fontSize: 13,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        ...principles.map(
          (principle) => _PrincipleCard(
            title: principle["title"] as String,
            description: principle["description"] as String,
            examples: principle["examples"] as List<String>,
            icon: principle["icon"] as IconData,
            color: principle["color"] as Color,
          ),
        ),
      ],
    );
  }
}

class _PrincipleCard extends StatelessWidget {
  final String title;
  final String description;
  final List<String> examples;
  final IconData icon;
  final Color color;

  const _PrincipleCard({
    required this.title,
    required this.description,
    required this.examples,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.1),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [color.withOpacity(0.2), color.withOpacity(0.1)],
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(icon, color: color, size: 24),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              description,
              style: TextStyle(
                fontSize: 13,
                height: 1.5,
                color: Colors.grey[700],
              ),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: color.withOpacity(0.05),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.check_circle_rounded, size: 16, color: color),
                      const SizedBox(width: 8),
                      Text(
                        'Implementasi:',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                          color: color,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  ...examples.map(
                    (example) => Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            margin: const EdgeInsets.only(top: 6),
                            width: 6,
                            height: 6,
                            decoration: BoxDecoration(
                              color: color,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              example,
                              style: TextStyle(
                                fontSize: 13,
                                height: 1.4,
                                color: Colors.grey[700],
                              ),
                            ),
                          ),
                        ],
                      ),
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
}
