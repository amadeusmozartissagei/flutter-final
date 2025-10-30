import 'package:flutter/material.dart';
import 'package:book_library/models/book.dart';
import 'package:book_library/utils/book_data.dart';
import 'package:book_library/utils/constants.dart';
import 'package:book_library/widgets/book_card.dart';
import 'package:book_library/widgets/category_chip.dart';
import 'package:book_library/widgets/search_bar_widget.dart';
import 'package:book_library/pages/detail_page.dart';

/// Stateful Widget - Home page displaying book list with search and filter
class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController _searchController = TextEditingController();
  final Set<String> _favoriteBookIds = {};
  
  List<Book> _allBooks = [];
  List<Book> _filteredBooks = [];
  String _selectedCategory = 'All';
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _allBooks = BookData.getAllBooks();
    _filteredBooks = _allBooks;
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _filterBooks() {
    setState(() {
      _filteredBooks = _allBooks.where((book) {
        final matchesCategory = _selectedCategory == 'All' ||
            book.category == _selectedCategory;
        final matchesSearch = book.title
                .toLowerCase()
                .contains(_searchQuery.toLowerCase()) ||
            book.author.toLowerCase().contains(_searchQuery.toLowerCase());

        return matchesCategory && matchesSearch;
      }).toList();
    });
  }

  void _onCategorySelected(String category) {
    setState(() {
      _selectedCategory = category;
    });
    _filterBooks();
  }

  void _onSearchChanged(String query) {
    setState(() {
      _searchQuery = query;
    });
    _filterBooks();
  }

  void _onSearchClear() {
    _searchController.clear();
    _onSearchChanged('');
  }

  void _toggleFavorite(String bookId) {
    setState(() {
      if (_favoriteBookIds.contains(bookId)) {
        _favoriteBookIds.remove(bookId);
      } else {
        _favoriteBookIds.add(bookId);
      }
    });
  }

  void _navigateToDetail(Book book) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetailPage(book: book),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppConstants.backgroundColor,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            _buildAppBar(),
            _buildSearchBar(),
            _buildCategoryFilter(),
            _buildBookList(),
          ],
        ),
      ),
    );
  }

  Widget _buildAppBar() {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.spacingL),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Book Library',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: AppConstants.textPrimary,
                      ),
                    ),
                    const SizedBox(height: AppConstants.spacingXS),
                    Text(
                      '${_filteredBooks.length} books available',
                      style: const TextStyle(
                        fontSize: 14,
                        color: AppConstants.textSecondary,
                      ),
                    ),
                  ],
                ),
                _buildFavoriteButton(),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFavoriteButton() {
    return Container(
      decoration: BoxDecoration(
        color: AppConstants.primaryColor,
        borderRadius: BorderRadius.circular(AppConstants.radiusM),
      ),
      child: IconButton(
        icon: Badge(
          label: Text(_favoriteBookIds.length.toString()),
          isLabelVisible: _favoriteBookIds.isNotEmpty,
          child: const Icon(Icons.favorite, color: Colors.white),
        ),
        onPressed: () {
          _showFavoritesDialog();
        },
      ),
    );
  }

  void _showFavoritesDialog() {
    showDialog(
      context: context,
      builder: (context) {
        final favoriteBooks = _allBooks
            .where((book) => _favoriteBookIds.contains(book.id))
            .toList();

        return AlertDialog(
          title: const Text('Favorite Books'),
          content: favoriteBooks.isEmpty
              ? const Text('No favorite books yet.')
              : SizedBox(
                  width: double.maxFinite,
                  child: ListView.builder(
                    shrinkWrap: true,
                    itemCount: favoriteBooks.length,
                    itemBuilder: (context, index) {
                      final book = favoriteBooks[index];
                      return ListTile(
                        title: Text(book.title),
                        subtitle: Text(book.author),
                        trailing: IconButton(
                          icon: const Icon(Icons.remove_circle_outline),
                          onPressed: () {
                            setState(() {
                              _favoriteBookIds.remove(book.id);
                            });
                            Navigator.pop(context);
                            _showFavoritesDialog();
                          },
                        ),
                      );
                    },
                  ),
                ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Close'),
            ),
          ],
        );
      },
    );
  }

  Widget _buildSearchBar() {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppConstants.spacingL,
        ),
        child: SearchBarWidget(
          controller: _searchController,
          onChanged: _onSearchChanged,
          onClear: _onSearchClear,
        ),
      ),
    );
  }

  Widget _buildCategoryFilter() {
    final categories = BookData.getAllCategories();

    return SliverToBoxAdapter(
      child: Container(
        height: 50,
        margin: const EdgeInsets.symmetric(
          vertical: AppConstants.spacingM,
        ),
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(
            horizontal: AppConstants.spacingL,
          ),
          itemCount: categories.length,
          itemBuilder: (context, index) {
            final category = categories[index];
            return Padding(
              padding: const EdgeInsets.only(right: AppConstants.spacingS),
              child: CategoryChip(
                label: category,
                isSelected: _selectedCategory == category,
                onTap: () => _onCategorySelected(category),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildBookList() {
    if (_filteredBooks.isEmpty) {
      return SliverFillRemaining(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.search_off,
                size: 64,
                color: AppConstants.textSecondary.withOpacity(0.5),
              ),
              const SizedBox(height: AppConstants.spacingM),
              Text(
                'No books found',
                style: TextStyle(
                  fontSize: 18,
                  color: AppConstants.textSecondary.withOpacity(0.7),
                ),
              ),
            ],
          ),
        ),
      );
    }

    return SliverPadding(
      padding: const EdgeInsets.all(AppConstants.spacingL),
      sliver: SliverList(
        delegate: SliverChildBuilderDelegate(
          (context, index) {
            final book = _filteredBooks[index];
            return BookCard(
              book: book,
              onTap: () => _navigateToDetail(book),
              isFavorite: _favoriteBookIds.contains(book.id),
              onFavoriteToggle: () => _toggleFavorite(book.id),
            );
          },
          childCount: _filteredBooks.length,
        ),
      ),
    );
  }
}

