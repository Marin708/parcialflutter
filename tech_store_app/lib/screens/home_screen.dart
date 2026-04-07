import 'package:flutter/material.dart';
import '../models/product.dart';
import '../services/product_service.dart';
import '../widgets/product_card.dart';
import '../widgets/error_display.dart';
import 'product_detail_screen.dart';
import 'create_product_screen.dart';

/// Pantalla principal: muestra el catálogo de productos en un Grid.
/// El eliminar y agregar funcionan realmente en la sesión.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Servicio singleton compartido entre pantallas
  static final ProductService _service = ProductService();

  List<Product> _products = [];
  bool _isLoading = false;
  String? _errorMessage;

  // Categoría seleccionada para filtrar (null = todas)
  String? _filterCategory;

  @override
  void initState() {
    super.initState();
    _loadProducts();
  }

  // ── LÓGICA ──────────────────────────────────────────────────────────────

  Future<void> _loadProducts() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });
    try {
      final products = await _service.getProducts();
      setState(() {
        _products = products.toList();
        _isLoading = false;
      });
    } on ProductException catch (e) {
      setState(() {
        _errorMessage = e.message;
        _isLoading = false;
      });
    }
  }

  /// ✅ Elimina realmente el producto del servicio local y actualiza la UI.
  Future<void> _deleteProduct(Product product) async {
    final confirmed = await _showDeleteConfirmation(product.title);
    if (!confirmed) return;

    try {
      await _service.deleteProduct(product.id);
      setState(() => _products.removeWhere((p) => p.id == product.id));

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('«${product.title}» eliminado.'),
            backgroundColor: Colors.red.shade700,
            behavior: SnackBarBehavior.floating,
            action: SnackBarAction(
              label: 'OK',
              textColor: Colors.white,
              onPressed: () {},
            ),
          ),
        );
      }
    } on ProductException catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: ${e.message}'), behavior: SnackBarBehavior.floating),
        );
      }
    }
  }

  /// Muestra un diálogo de confirmación antes de eliminar.
  Future<bool> _showDeleteConfirmation(String title) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        icon: const Icon(Icons.delete_forever_rounded, color: Colors.red, size: 40),
        title: const Text('¿Eliminar producto?'),
        content: Text(
          '¿Estás seguro de que deseas eliminar\n«$title»?\n\nEsta acción no se puede deshacer.',
          textAlign: TextAlign.center,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: FilledButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );
    return result ?? false;
  }

  /// Navega al detalle del producto.
  void _goToDetail(Product product) async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ProductDetailScreen(
          product: product,
          service: _service,
        ),
      ),
    );
    // Recarga la lista al volver (puede haber ediciones)
    _loadProducts();
  }

  /// Navega a la pantalla de creación.
  void _goToCreate() async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => CreateProductScreen(service: _service),
      ),
    );
    // ✅ Recarga para mostrar el producto recién creado
    _loadProducts();
  }

  // ── FILTRO POR CATEGORÍA ─────────────────────────────────────────────────

  List<String> get _categories {
    final cats = _products.map((p) => p.category).toSet().toList()..sort();
    return cats;
  }

  List<Product> get _filteredProducts {
    if (_filterCategory == null) return _products;
    return _products.where((p) => p.category == _filterCategory).toList();
  }

  // ── UI ───────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.devices_rounded),
            SizedBox(width: 8),
            Text('Tech Store'),
          ],
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh_rounded),
            tooltip: 'Recargar',
            onPressed: _isLoading ? null : _loadProducts,
          ),
        ],
      ),

      body: Column(
        children: [
          // ── Chips de filtro por categoría ──────────────────────────────
          if (!_isLoading && _errorMessage == null && _products.isNotEmpty)
            _buildCategoryFilter(),

          // ── Contenido principal ────────────────────────────────────────
          Expanded(child: _buildBody()),
        ],
      ),

      floatingActionButton: FloatingActionButton.extended(
        onPressed: _goToCreate,
        icon: const Icon(Icons.add_rounded),
        label: const Text('Nuevo Producto'),
      ),
    );
  }

  /// Chips horizontales para filtrar por categoría.
  Widget _buildCategoryFilter() {
    return SizedBox(
      height: 50,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        children: [
          // Chip "Todos"
          Padding(
            padding: const EdgeInsets.only(right: 6),
            child: FilterChip(
              label: const Text('Todos'),
              selected: _filterCategory == null,
              onSelected: (_) => setState(() => _filterCategory = null),
            ),
          ),
          // Un chip por categoría
          ..._categories.map((cat) => Padding(
                padding: const EdgeInsets.only(right: 6),
                child: FilterChip(
                  label: Text(cat),
                  selected: _filterCategory == cat,
                  onSelected: (_) =>
                      setState(() => _filterCategory = _filterCategory == cat ? null : cat),
                ),
              )),
        ],
      ),
    );
  }

  Widget _buildBody() {
    if (_isLoading) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: 16),
            Text('Cargando productos...'),
          ],
        ),
      );
    }

    if (_errorMessage != null) {
      return ErrorDisplay(message: _errorMessage!, onRetry: _loadProducts);
    }

    if (_filteredProducts.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.inventory_2_outlined, size: 64, color: Colors.grey),
            const SizedBox(height: 16),
            Text(
              _filterCategory != null
                  ? 'No hay productos en "$_filterCategory".'
                  : 'No hay productos. ¡Agrega el primero!',
              style: const TextStyle(color: Colors.grey),
            ),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: _loadProducts,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: GridView.builder(
          itemCount: _filteredProducts.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 0.62,
          ),
          itemBuilder: (context, index) {
            final product = _filteredProducts[index];
            return ProductCard(
              product: product,
              onTap: () => _goToDetail(product),
              onDelete: () => _deleteProduct(product),
            );
          },
        ),
      ),
    );
  }
}
