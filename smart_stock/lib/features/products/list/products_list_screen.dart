import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../data/models/product.dart';
import '../../../data/repositories/product_repository.dart';

final _queryProvider = StateProvider<String>((ref) => '');

final productsProvider = FutureProvider.autoDispose<List<Product>>((ref) async {
  final repo = ref.watch(productRepositoryProvider);
  final q = ref.watch(_queryProvider);
  return repo.list(query: q.isEmpty ? null : q);
});

class ProductsListScreen extends ConsumerWidget {
  const ProductsListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final products = ref.watch(productsProvider);

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('المنتجات'),
          actions: [
            IconButton(
              onPressed: () => context.go('/products/new'),
              icon: const Icon(Icons.add_rounded),
              tooltip: 'إضافة منتج',
            ),
          ],
        ),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(12),
              child: TextField(
                textDirection: TextDirection.rtl,
                decoration: const InputDecoration(
                  prefixIcon: Icon(Icons.search_rounded),
                  hintText: 'ابحث بالاسم، الكود، الباركود',
                ),
                onChanged: (v) => ref.read(_queryProvider.notifier).state = v,
              ),
            ),
            Expanded(
              child: products.when(
                data: (items) {
                  if (items.isEmpty) {
                    return const Center(child: Text('لا توجد منتجات'));
                  }
                  return ListView.separated(
                    itemCount: items.length,
                    separatorBuilder: (_, __) => const Divider(height: 1),
                    itemBuilder: (context, index) {
                      final p = items[index];
                      final leadingChar = (p.name.isNotEmpty ? p.name[0] : '?');
                      return ListTile(
                        leading: CircleAvatar(child: Text(leadingChar)),
                        title: Text(p.name),
                        subtitle: Text('SKU: ${p.sku} • ${p.price.toStringAsFixed(2)}'),
                        trailing: Text('المخزون: ${p.stock}'),
                        onTap: () => context.go('/products/${p.id}')
                      );
                    },
                  );
                },
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (e, st) => Padding(
                  padding: const EdgeInsets.all(16),
                  child: SingleChildScrollView(
                    child: Text('حدث خطأ: $e'),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
