import 'package:flutter/material.dart';
import '../models/product.dart';
import '../services/product_service.dart';
import '../utils/price_utils.dart';
import '../widgets/star_rating.dart';
import 'edit_product_screen.dart';

/// Pantalla de detalle de un producto con opciones de editar y eliminar.
class ProductDetailScreen extends StatefulWidget {
  final Product product;
  final ProductService service;

  const ProductDetailScreen({
    super.key,
    required this.product,
    required this.service,
  });

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  late Product _product;

  @override
  void initState() {
    super.initState();
    _product = widget.product;
  }

  // ── ELIMINAR ─────────────────────────────────────────────────────────────

  Future<void> _delete() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        icon: const Icon(Icons.delete_forever_rounded, color: Colors.red, size: 44),
        title: const Text('¿Eliminar producto?'),
        content: Text(
          '¿Seguro que deseas eliminar\n«${_product.title}»?',
          textAlign: TextAlign.center,
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Cancelar')),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: FilledButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );

    if (confirmed != true) return;

    try {
      await widget.service.deleteProduct(_product.id);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('«${_product.title}» eliminado.'),
            backgroundColor: Colors.red.shade700,
            behavior: SnackBarBehavior.floating,
          ),
        );
        Navigator.pop(context); // Regresa al catálogo
      }
    } on ProductException catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: ${e.message}'),
              behavior: SnackBarBehavior.floating),
        );
      }
    }
  }

  // ── EDITAR ────────────────────────────────────────────────────────────────

  Future<void> _edit() async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => EditProductScreen(
          product: _product,
          service: widget.service,
        ),
      ),
    );
    // Recarga el producto actualizado
    try {
      final updated = await widget.service.getProductById(_product.id);
      setState(() => _product = updated);
    } catch (_) {
      // Si fue eliminado desde editar, volver al catálogo
      if (mounted) Navigator.pop(context);
    }
  }

  // ── UI ───────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detalle'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_rounded),
            tooltip: 'Editar',
            onPressed: _edit,
          ),
          IconButton(
            icon: const Icon(Icons.delete_rounded, color: Colors.red),
            tooltip: 'Eliminar',
            onPressed: _delete,
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Imagen ────────────────────────────────────────────────────
            Container(
              width: double.infinity,
              height: 240,
              color: theme.colorScheme.surfaceVariant.withOpacity(0.4),
              padding: const EdgeInsets.all(24),
              child: Image.network(
                _product.image,
                fit: BoxFit.contain,
                errorBuilder: (_, __, ___) => Icon(
                  Icons.devices_rounded,
                  size: 80,
                  color: theme.colorScheme.primary.withOpacity(0.4),
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Categoría badge
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.primaryContainer,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      _product.category.toUpperCase(),
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: theme.colorScheme.onPrimaryContainer,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.2,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Título
                  Text(_product.title,
                      style: theme.textTheme.headlineSmall
                          ?.copyWith(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),

                  // ID
                  Text('ID: #${_product.id}',
                      style: theme.textTheme.bodySmall
                          ?.copyWith(color: Colors.grey)),
                  const SizedBox(height: 12),

                  // Precio
                  Text(
                    '\$ ${formatCOP(_product.price)} COP',
                    style: theme.textTheme.headlineMedium?.copyWith(
                      color: theme.colorScheme.primary,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Rating
                  StarRating(
                      rating: _product.rating.rate,
                      count: _product.rating.count),
                  const SizedBox(height: 24),

                  // Descripción
                  Text('Descripción',
                      style: theme.textTheme.titleMedium
                          ?.copyWith(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text(_product.description,
                      style: theme.textTheme.bodyMedium
                          ?.copyWith(height: 1.6, color: Colors.grey.shade700)),
                  const SizedBox(height: 32),

                  // Botones de acción
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: _delete,
                          icon: const Icon(Icons.delete_rounded,
                              color: Colors.red),
                          label: const Text('Eliminar',
                              style: TextStyle(color: Colors.red)),
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: Colors.red),
                            padding: const EdgeInsets.symmetric(vertical: 14),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: FilledButton.icon(
                          onPressed: _edit,
                          icon: const Icon(Icons.edit_rounded),
                          label: const Text('Editar'),
                          style: FilledButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 14),
                          ),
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
    );
  }
}
