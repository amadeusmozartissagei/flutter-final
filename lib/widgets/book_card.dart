import 'package:flutter/material.dart';
import 'package:book_library/models/book.dart';
import 'package:book_library/utils/constants.dart';

/// Stateless Widget - Book card component for displaying book information
class BookCard extends StatelessWidget {
  final Book book;
  final VoidCallback onTap;
  final bool isFavorite;
  final VoidCallback onFavoriteToggle;

  const BookCard({
    Key? key,
    required this.book,
    required this.onTap,
    required this.isFavorite,
    required this.onFavoriteToggle,
  }) : super(key: key);

  Color _parseColor(String colorString) {
    // Parse hex color string to Color
    final hexColor = colorString.replaceAll('#', '');
    return Color(int.parse('FF$hexColor', radix: 16));
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: AppConstants.spacingM),
        decoration: BoxDecoration(
          color: AppConstants.cardColor,
          borderRadius: BorderRadius.circular(AppConstants.radiusL),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Book cover
            _buildBookCover(),
            
            // Book information
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(AppConstants.spacingM),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildHeader(context),
                    const SizedBox(height: AppConstants.spacingS),
                    _buildAuthor(),
                    const SizedBox(height: AppConstants.spacingS),
                    _buildDescription(),
                    const SizedBox(height: AppConstants.spacingM),
                    _buildFooter(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBookCover() {
    return Container(
      width: 100,
      height: 150,
      decoration: BoxDecoration(
        color: _parseColor(book.coverColor),
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(AppConstants.radiusL),
          bottomLeft: Radius.circular(AppConstants.radiusL),
        ),
      ),
      child: Center(
        child: Icon(
          Icons.menu_book,
          color: Colors.white.withOpacity(0.3),
          size: 48,
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Text(
            book.title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: AppConstants.textPrimary,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        IconButton(
          icon: Icon(
            isFavorite ? Icons.favorite : Icons.favorite_border,
            color: isFavorite ? Colors.red : AppConstants.textSecondary,
          ),
          onPressed: onFavoriteToggle,
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints(),
        ),
      ],
    );
  }

  Widget _buildAuthor() {
    return Text(
      'by ${book.author}',
      style: const TextStyle(
        fontSize: 14,
        color: AppConstants.textSecondary,
      ),
    );
  }

  Widget _buildDescription() {
    return Text(
      book.description,
      style: const TextStyle(
        fontSize: 13,
        color: AppConstants.textSecondary,
        height: 1.5,
      ),
      maxLines: 3,
      overflow: TextOverflow.ellipsis,
    );
  }

  Widget _buildFooter() {
    return Row(
      children: [
        _buildInfoChip(
          icon: Icons.star,
          label: book.rating.toString(),
          color: Colors.amber,
        ),
        const SizedBox(width: AppConstants.spacingS),
        _buildInfoChip(
          icon: Icons.book,
          label: '${book.pages} pages',
          color: AppConstants.primaryColor,
        ),
      ],
    );
  }

  Widget _buildInfoChip({
    required IconData icon,
    required String label,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppConstants.spacingS,
        vertical: AppConstants.spacingXS,
      ),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(AppConstants.radiusS),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: color),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: color,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

