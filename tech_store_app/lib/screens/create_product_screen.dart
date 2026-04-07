import 'package:flutter/material.dart';
import '../services/product_service.dart';
import '../utils/price_utils.dart';

class CreateProductScreen extends StatefulWidget {
  final ProductService service;
  const CreateProductScreen({super.key, required this.service});

  @override
  State<CreateProductScreen> createState() => _CreateProductScreenState();
}

class _CreateProductScreenState extends State<CreateProductScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _priceController = TextEditingController();
  final _descriptionController = TextEditingController();

  final List<String> _categories = [
    'laptops','smartphones','auriculares','tablets',
    'monitores','periféricos','almacenamiento','otros',
  ];
  String _selectedCategory = 'laptops';
  bool _isSubmitting = false;

  @override
  void dispose() {
    _titleController.dispose();
    _priceController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _submitForm() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isSubmitting = true);
    try {
      final price = parseCOP(_priceController.text)!;
      final newId = await widget.service.createProduct(
        title: _titleController.text.trim(),
        price: price,
        description: _descriptionController.text.trim(),
        category: _selectedCategory,
      );
      if (mounted) _showSuccessDialog(newId);
    } on ProductException catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text('Error: ${e.message}'),
          backgroundColor: Theme.of(context).colorScheme.error,
          behavior: SnackBarBehavior.floating,
        ));
      }
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

  void _showSuccessDialog(int newId) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        icon: const Icon(Icons.check_circle_rounded, color: Colors.green, size: 52),
        title: const Text('¡Producto Agregado!'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('El producto fue agregado al catálogo.', textAlign: TextAlign.center),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                color: Theme.of(ctx).colorScheme.primaryContainer,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text('ID asignado: #$newId',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16,
                    color: Theme.of(ctx).colorScheme.onPrimaryContainer)),
            ),
          ],
        ),
        actions: [
          FilledButton.icon(
            onPressed: () { Navigator.pop(ctx); Navigator.pop(context); },
            icon: const Icon(Icons.arrow_back_rounded),
            label: const Text('Ir al catálogo'),
          ),
        ],
      ),
    );
  }

  IconData _iconForCategory(String cat) {
    switch (cat) {
      case 'laptops': return Icons.laptop_rounded;
      case 'smartphones': return Icons.smartphone_rounded;
      case 'auriculares': return Icons.headphones_rounded;
      case 'tablets': return Icons.tablet_rounded;
      case 'monitores': return Icons.monitor_rounded;
      case 'periféricos': return Icons.keyboard_rounded;
      case 'almacenamiento': return Icons.storage_rounded;
      default: return Icons.devices_other_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Agregar Producto'), centerTitle: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Card(
                color: theme.colorScheme.primaryContainer,
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Row(children: [
                    Icon(Icons.add_shopping_cart_rounded, color: theme.colorScheme.onPrimaryContainer),
                    const SizedBox(width: 10),
                    Expanded(child: Text('Completa el formulario para agregar un nuevo producto.',
                        style: TextStyle(color: theme.colorScheme.onPrimaryContainer))),
                  ]),
                ),
              ),
              const SizedBox(height: 24),
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(
                  labelText: 'Nombre del producto *',
                  hintText: 'Ej: Laptop Lenovo ThinkPad X1',
                  prefixIcon: Icon(Icons.devices_rounded),
                ),
                textCapitalization: TextCapitalization.sentences,
                validator: (v) {
                  if (v == null || v.trim().isEmpty) return 'El nombre es obligatorio.';
                  if (v.trim().length < 3) return 'Mínimo 3 caracteres.';
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _priceController,
                decoration: const InputDecoration(
                  labelText: 'Precio (COP) *',
                  hintText: 'Ej: 1.280.000',
                  prefixText: '\$ ',
                  prefixIcon: Icon(Icons.attach_money_rounded),
                  helperText: 'Usa puntos para separar miles: 1.280.000',
                ),
                keyboardType: TextInputType.number,
                validator: validateCOP,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _descriptionController,
                decoration: const InputDecoration(
                  labelText: 'Descripción *',
                  hintText: 'Especificaciones técnicas y características...',
                  prefixIcon: Icon(Icons.description_outlined),
                  alignLabelWithHint: true,
                ),
                maxLines: 4,
                textCapitalization: TextCapitalization.sentences,
                validator: (v) {
                  if (v == null || v.trim().isEmpty) return 'La descripción es obligatoria.';
                  if (v.trim().length < 10) return 'Mínimo 10 caracteres.';
                  return null;
                },
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                value: _selectedCategory,
                decoration: const InputDecoration(
                  labelText: 'Categoría *',
                  prefixIcon: Icon(Icons.category_rounded),
                ),
                items: _categories.map((c) => DropdownMenuItem(
                  value: c,
                  child: Row(children: [
                    Icon(_iconForCategory(c), size: 18),
                    const SizedBox(width: 8),
                    Text(c),
                  ]),
                )).toList(),
                onChanged: (v) { if (v != null) setState(() => _selectedCategory = v); },
              ),
              const SizedBox(height: 32),
              FilledButton.icon(
                onPressed: _isSubmitting ? null : _submitForm,
                icon: _isSubmitting
                    ? const SizedBox(width: 18, height: 18,
                        child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                    : const Icon(Icons.add_circle_rounded),
                label: Text(_isSubmitting ? 'Agregando...' : 'Agregar al Catálogo'),
                style: FilledButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
