import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/auth_provider.dart';
import '../../providers/food_provider.dart';
import '../../utils/food_presenter.dart';
import '../../widgets/app_background.dart';
import '../../widgets/error_view.dart';
import '../../widgets/food_card.dart';
import '../../widgets/loading_indicator.dart';
import 'home_drawer.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _searchCtrl = TextEditingController();
  String _query = '';
  String _category = 'All';

  final _categories = const <String>[
    'All',
    'Snack',
    'Burger',
    'Pizza',
    'Drinks',
    'Dessert',
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<FoodProvider>().fetchFoods();
    });
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  Future<void> _refresh() async {
    await context.read<FoodProvider>().fetchFoods();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<FoodProvider>();
    final auth = context.watch<AuthProvider>();
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: Colors.transparent,
      drawer: HomeDrawer(user: auth.currentUser),

      appBar: AppBar(
        title: const Text(
          'SnackGo',
          style: TextStyle(fontWeight: FontWeight.w900),
        ),
        actions: [
          IconButton(
            tooltip: 'Cart',
            icon: const Icon(Icons.shopping_bag_outlined),
            onPressed: () => Navigator.pushNamed(context, '/cart'),
          ),
          const SizedBox(width: 6),
        ],
      ),

      body: AppBackground(
        child: Builder(
          builder: (_) {
            if (provider.isLoading) return const LoadingIndicator();
            if (provider.error != null) {
              return ErrorView(message: provider.error!, onRetry: _refresh);
            }

            final foods = provider.foods;

            // Apply search + category filter (display-based)
            final q = _query.trim().toLowerCase();
            final filtered = foods.where((f) {
              final name = FoodPresenter.displayTitle(f).toLowerCase();
              final cat = FoodPresenter.displayCategory(f);
              final catOk = (_category == 'All') || (cat == _category);
              final qOk =
                  q.isEmpty ||
                  name.contains(q) ||
                  cat.toLowerCase().contains(q);
              return catOk && qOk;
            }).toList();

            return RefreshIndicator(
              onRefresh: _refresh,
              child: CustomScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                slivers: [
                  // Promo banner
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.black87,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          children: [
                            const Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Free Delivery\nfor today 🍝',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w900,
                                      fontSize: 18,
                                      height: 1.1,
                                    ),
                                  ),
                                  SizedBox(height: 8),
                                  Text(
                                    'Order now and enjoy fast checkout',
                                    style: TextStyle(
                                      color: Colors.white70,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 12),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 10,
                              ),
                              decoration: BoxDecoration(
                                color: cs.primary,
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: const Text(
                                'Order Now',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  // Search
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                      child: TextField(
                        controller: _searchCtrl,
                        onChanged: (v) => setState(() => _query = v),
                        decoration: InputDecoration(
                          hintText: 'Search snacks, burgers, pizza...',
                          prefixIcon: const Icon(Icons.search_rounded),
                          suffixIcon: _query.isEmpty
                              ? null
                              : IconButton(
                                  tooltip: 'Clear',
                                  onPressed: () {
                                    _searchCtrl.clear();
                                    setState(() => _query = '');
                                  },
                                  icon: const Icon(Icons.close_rounded),
                                ),
                        ),
                      ),
                    ),
                  ),

                  // Categories row (chips)
                  SliverToBoxAdapter(
                    child: SizedBox(
                      height: 44,
                      child: ListView.separated(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        scrollDirection: Axis.horizontal,
                        itemCount: _categories.length,
                        separatorBuilder: (_, __) => const SizedBox(width: 10),
                        itemBuilder: (_, i) {
                          final c = _categories[i];
                          final selected = c == _category;
                          return ChoiceChip(
                            label: Text(
                              c,
                              style: const TextStyle(
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            selected: selected,
                            onSelected: (_) => setState(() => _category = c),
                          );
                        },
                      ),
                    ),
                  ),

                  // Section title
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
                      child: Row(
                        children: [
                          Text(
                            _query.isEmpty && _category == 'All'
                                ? 'Recommended for you'
                                : 'Results: ${filtered.length}',
                            style: const TextStyle(
                              fontWeight: FontWeight.w900,
                              fontSize: 16,
                            ),
                          ),
                          const Spacer(),
                          Text(
                            'See all',
                            style: TextStyle(
                              fontWeight: FontWeight.w800,
                              color: cs.primary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Grid: 2 cards per row (مع responsive)
                  SliverPadding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                    sliver: SliverLayoutBuilder(
                      builder: (context, constraints) {
                        final w = constraints.crossAxisExtent;

                        // default: 2 columns
                        // tablets/desktop: 3-4
                        final cols = w >= 1100
                            ? 4
                            : w >= 800
                            ? 3
                            : 2;

                        return SliverGrid(
                          delegate: SliverChildBuilderDelegate(
                            (context, i) => FoodCard(
                              food: filtered[i],
                              onTap: () => Navigator.pushNamed(
                                context,
                                '/details',
                                arguments: filtered[i],
                              ),
                            ),
                            childCount: filtered.length,
                          ),
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: cols,
                                mainAxisSpacing: 14,
                                crossAxisSpacing: 14,
                                childAspectRatio: 0.78,
                              ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
