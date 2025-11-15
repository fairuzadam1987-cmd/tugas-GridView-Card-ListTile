import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class Soal1GridPage extends StatefulWidget {
  const Soal1GridPage({super.key});

  @override
  State<Soal1GridPage> createState() => _Soal1GridPageState();
}

class _Soal1GridPageState extends State<Soal1GridPage> {
  String _selectedCategory = 'Semua';

  final List<Map<String, String>> products = [
    {
      "name": "Wireless Mouse",
      "price": "Rp 150.000",
      "originalPrice": "Rp 200.000",
      "image":
          "https://images.unsplash.com/photo-1527864550417-7fd91fc51a46?w=300",
      "rating": "4.8",
      "sold": "250",
      "discount": "25%",
    },
    {
      "name": "Mechanical Keyboard",
      "price": "Rp 550.000",
      "originalPrice": "Rp 750.000",
      "image":
          "https://images.unsplash.com/photo-1587829741301-dc798b83add3?w=300",
      "rating": "4.9",
      "sold": "180",
      "discount": "27%",
    },
    {
      "name": "Noise-cancel Headset",
      "price": "Rp 850.000",
      "originalPrice": "Rp 1.200.000",
      "image":
          "https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=300",
      "rating": "4.7",
      "sold": "320",
      "discount": "29%",
    },
    {
      "name": "Portable Speaker",
      "price": "Rp 420.000",
      "originalPrice": "Rp 600.000",
      "image":
          "https://images.unsplash.com/photo-1608043152269-423dbba4e7e1?w=300",
      "rating": "4.6",
      "sold": "156",
      "discount": "30%",
    },
    {
      "name": "Smartwatch X",
      "price": "Rp 1.250.000",
      "originalPrice": "Rp 1.800.000",
      "image":
          "https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=300",
      "rating": "4.9",
      "sold": "420",
      "discount": "31%",
    },
    {
      "name": "Powerbank 20.000mAh",
      "price": "Rp 300.000",
      "originalPrice": "Rp 450.000",
      "image":
          "https://images.unsplash.com/photo-1609091839311-d5365f9ff1c5?w=300",
      "rating": "4.5",
      "sold": "280",
      "discount": "33%",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: CustomScrollView(
        slivers: [
          _buildAppBar(),
          _buildCategoryChips(),
          _buildHeaderInfo(),
          _buildProductGrid(),
        ],
      ),
    );
  }

  // ================= APP BAR =================

  SliverAppBar _buildAppBar() {
    return SliverAppBar(
      expandedHeight: 120,
      floating: true,
      pinned: true,
      elevation: 0,
      backgroundColor: AppColors.primary,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: Colors.white),
        onPressed: () => Navigator.pop(context),
      ),
      flexibleSpace: FlexibleSpaceBar(
        background: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [AppColors.primary, AppColors.primary.withOpacity(0.8)],
            ),
          ),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(56, 16, 16, 0),
              child: Row(
                children: [
                  const Expanded(
                    child: Text(
                      'Produk Unggulan',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(
                      Icons.shopping_cart_outlined,
                      color: Colors.white,
                    ),
                    onPressed: () {},
                  ),
                  IconButton(
                    icon: const Icon(Icons.share_outlined, color: Colors.white),
                    onPressed: () {},
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(60),
        child: Container(
          color: AppColors.primary,
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Cari produk...',
                hintStyle: TextStyle(color: Colors.grey[400], fontSize: 14),
                prefixIcon: Icon(Icons.search, color: Colors.grey[400]),
                suffixIcon: Container(
                  margin: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(
                    Icons.tune,
                    color: AppColors.primary,
                    size: 20,
                  ),
                ),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(vertical: 12),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ================= CATEGORY CHIPS =================

  SliverToBoxAdapter _buildCategoryChips() {
    return SliverToBoxAdapter(
      child: Container(
        margin: const EdgeInsets.fromLTRB(16, 16, 16, 0),
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              _CategoryChip(
                label: 'Semua',
                isSelected: _selectedCategory == 'Semua',
                onTap: () => setState(() => _selectedCategory = 'Semua'),
              ),
              const SizedBox(width: 8),
              _CategoryChip(
                label: 'Terlaris',
                icon: Icons.local_fire_department,
                isSelected: _selectedCategory == 'Terlaris',
                onTap: () => setState(() => _selectedCategory = 'Terlaris'),
              ),
              const SizedBox(width: 8),
              _CategoryChip(
                label: 'Termurah',
                icon: Icons.attach_money,
                isSelected: _selectedCategory == 'Termurah',
                onTap: () => setState(() => _selectedCategory = 'Termurah'),
              ),
              const SizedBox(width: 8),
              _CategoryChip(
                label: 'Rating Tinggi',
                icon: Icons.star,
                isSelected: _selectedCategory == 'Rating Tinggi',
                onTap: () =>
                    setState(() => _selectedCategory = 'Rating Tinggi'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ================= HEADER INFO =================

  SliverToBoxAdapter _buildHeaderInfo() {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
        child: Row(
          children: [
            Text(
              '${products.length} Produk',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Colors.grey[700],
              ),
            ),
            const Spacer(),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey[300]!),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  Icon(Icons.sort, size: 16, color: Colors.grey[600]),
                  const SizedBox(width: 4),
                  Text(
                    'Urutkan',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[700],
                      fontWeight: FontWeight.w500,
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

  // ================= GRID PRODUK =================

  SliverPadding _buildProductGrid() {
    return SliverPadding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
      sliver: SliverGrid(
        gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 260, // lebar maksimum kartu
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio:
              0.7, // proporsi lebar : tinggi → tidak ada ruang kosong
        ),
        delegate: SliverChildBuilderDelegate((context, index) {
          final p = products[index];
          return ProductCard(
            name: p["name"]!,
            price: p["price"]!,
            originalPrice: p["originalPrice"]!,
            imageUrl: p["image"]!,
            rating: p["rating"]!,
            sold: p["sold"]!,
            discount: p["discount"]!,
            isNew: index < 2,
          );
        }, childCount: products.length),
      ),
    );
  }
}

// =============== CATEGORY CHIP ===============

class _CategoryChip extends StatelessWidget {
  final String label;
  final IconData? icon;
  final bool isSelected;
  final VoidCallback onTap;

  const _CategoryChip({
    required this.label,
    this.icon,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: isSelected ? AppColors.primary : Colors.grey[300]!,
            width: 1.5,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: AppColors.primary.withOpacity(0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ]
              : null,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(
                icon,
                size: 16,
                color: isSelected ? Colors.white : Colors.grey[600],
              ),
              const SizedBox(width: 6),
            ],
            Text(
              label,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: isSelected ? Colors.white : Colors.grey[700],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// =============== PRODUCT CARD ===============

class ProductCard extends StatefulWidget {
  final String name;
  final String price;
  final String originalPrice;
  final String imageUrl;
  final String rating;
  final String sold;
  final String discount;
  final bool isNew;

  const ProductCard({
    super.key,
    required this.name,
    required this.price,
    required this.originalPrice,
    required this.imageUrl,
    required this.rating,
    required this.sold,
    required this.discount,
    required this.isNew,
  });

  @override
  State<ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard> {
  bool _favorite = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Membuka detail ${widget.name}'),
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            backgroundColor: AppColors.primary,
            duration: const Duration(seconds: 2),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey[200]!, width: 1),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min, // tinggi kartu mengikuti isi
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // GAMBAR
            Stack(
              children: [
                Container(
                  height: 140,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.grey[50],
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(12),
                      topRight: Radius.circular(12),
                    ),
                  ),
                  child: ClipRRect(
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(12),
                      topRight: Radius.circular(12),
                    ),
                    child: Image.network(
                      widget.imageUrl,
                      fit: BoxFit.cover,
                      width: double.infinity,
                      height: double.infinity,
                      loadingBuilder: (context, child, loadingProgress) {
                        if (loadingProgress == null) return child;
                        return Center(
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: AppColors.primary,
                          ),
                        );
                      },
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          color: Colors.grey[100],
                          child: Icon(
                            Icons.image_not_supported_outlined,
                            size: 40,
                            color: Colors.grey[400],
                          ),
                        );
                      },
                    ),
                  ),
                ),

                // DISKON + FAVORITE
                Positioned(
                  top: 8,
                  left: 8,
                  right: 8,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFEF4444),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          widget.discount,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: () => setState(() => _favorite = !_favorite),
                        child: Container(
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.1),
                                blurRadius: 4,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Icon(
                            _favorite ? Icons.favorite : Icons.favorite_border,
                            size: 18,
                            color: _favorite
                                ? const Color(0xFFEF4444)
                                : Colors.grey[400],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // NEW BADGE
                if (widget.isNew)
                  Positioned(
                    bottom: 8,
                    left: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.accent,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: const Text(
                        'NEW',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 9,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                  ),
              ],
            ),

            // TEKS
            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Nama
                  Text(
                    widget.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                      height: 1.3,
                    ),
                  ),
                  const SizedBox(height: 4),

                  // Rating & terjual
                  Row(
                    children: [
                      const Icon(
                        Icons.star,
                        size: 12,
                        color: Color(0xFFF59E0B),
                      ),
                      const SizedBox(width: 2),
                      Text(
                        widget.rating,
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: Colors.grey[700],
                        ),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        '•',
                        style: TextStyle(fontSize: 11, color: Colors.grey[500]),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        '${widget.sold} terjual',
                        style: TextStyle(fontSize: 11, color: Colors.grey[600]),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),

                  // Harga
                  Text(
                    widget.originalPrice,
                    style: TextStyle(
                      fontSize: 10,
                      color: Colors.grey[500],
                      decoration: TextDecoration.lineThrough,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    widget.price,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primary,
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
