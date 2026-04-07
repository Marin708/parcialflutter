import '../models/product.dart';

/// Servicio de productos con almacenamiento LOCAL en memoria.
/// El agregar, editar y eliminar funcionan realmente durante la sesión.
class ProductService {
  // ── Contador autoincremental para IDs ─────────────────────────────────────
  int _nextId = 100;

  // ── Catálogo inicial de productos tecnológicos ────────────────────────────
  final List<Product> _products = [
    Product(
      id: 1,
      title: 'Laptop Dell XPS 15',
      price: 5499000,
      description:
          'Laptop de alto rendimiento con pantalla OLED 4K de 15.6", procesador Intel Core i7 de 13a gen, 16 GB RAM y 512 GB SSD NVMe. Ideal para programadores y diseñadores.',
      category: 'laptops',
      image: 'https://cdn-icons-png.flaticon.com/512/3474/3474360.png',
      rating: Rating(rate: 4.7, count: 312),
    ),
    Product(
      id: 2,
      title: 'MacBook Air M3',
      price: 4650000,
      description:
          'Ultradelgado con chip Apple M3, pantalla Liquid Retina 13", 8 GB RAM unificada y batería de hasta 18 horas. El portátil más silencioso y eficiente del mercado.',
      category: 'laptops',
      image: 'https://cdn-icons-png.flaticon.com/512/2/2235.png',
      rating: Rating(rate: 4.9, count: 528),
    ),
    Product(
      id: 3,
      title: 'Samsung Galaxy S24 Ultra',
      price: 5080000,
      description:
          'Smartphone insignia con pantalla Dynamic AMOLED 6.8", S Pen integrado, cámara de 200 MP y procesador Snapdragon 8 Gen 3. Máximo rendimiento en Android.',
      category: 'smartphones',
      image: 'https://cdn-icons-png.flaticon.com/512/545/545245.png',
      rating: Rating(rate: 4.8, count: 741),
    ),
    Product(
      id: 4,
      title: 'iPhone 15 Pro',
      price: 4230000,
      description:
          'Titanio, chip A17 Pro, cámara Pro de 48 MP con zoom óptico 5x y Dynamic Island. El smartphone más avanzado de Apple con conector USB-C.',
      category: 'smartphones',
      image: 'https://cdn-icons-png.flaticon.com/512/0/191.png',
      rating: Rating(rate: 4.8, count: 603),
    ),
    Product(
      id: 5,
      title: 'Sony WH-1000XM5',
      price: 1480000,
      description:
          'Auriculares over-ear inalámbricos con la mejor cancelación de ruido del mercado, 30 horas de batería, audio Hi-Res y conexión multipoint a dos dispositivos.',
      category: 'auriculares',
      image: 'https://cdn-icons-png.flaticon.com/512/3659/3659784.png',
      rating: Rating(rate: 4.6, count: 889),
    ),
    Product(
      id: 6,
      title: 'AirPods Pro 2da Gen',
      price: 1055000,
      description:
          'Auriculares in-ear con cancelación activa de ruido adaptativa, audio espacial personalizado con seguimiento de cabeza, chip H2 y estuche MagSafe.',
      category: 'auriculares',
      image: 'https://cdn-icons-png.flaticon.com/512/3940/3940923.png',
      rating: Rating(rate: 4.7, count: 1024),
    ),
    Product(
      id: 7,
      title: 'iPad Pro 12.9" M4',
      price: 4650000,
      description:
          'La tablet más potente con chip M4, pantalla Ultra Retina XDR OLED, soporte Apple Pencil Pro y compatibilidad con Magic Keyboard. Productividad sin límites.',
      category: 'tablets',
      image: 'https://cdn-icons-png.flaticon.com/512/2/2454.png',
      rating: Rating(rate: 4.8, count: 415),
    ),
    Product(
      id: 8,
      title: 'Samsung Galaxy Tab S9',
      price: 3380000,
      description:
          'Tablet Android premium con pantalla Dynamic AMOLED 11", S Pen incluido, IP68, procesador Snapdragon 8 Gen 2 y 12 GB RAM. La mejor alternativa Android.',
      category: 'tablets',
      image: 'https://cdn-icons-png.flaticon.com/512/2586/2586580.png',
      rating: Rating(rate: 4.6, count: 307),
    ),
    Product(
      id: 9,
      title: 'Monitor LG UltraWide 34"',
      price: 2115000,
      description:
          'Monitor curvo 34" WQHD 3440x1440, 144Hz, 1ms, panel IPS, compatible con FreeSync y G-Sync. Perfecto para gaming profesional y trabajo multitarea.',
      category: 'monitores',
      image: 'https://cdn-icons-png.flaticon.com/512/3659/3659897.png',
      rating: Rating(rate: 4.5, count: 253),
    ),
    Product(
      id: 10,
      title: 'Teclado Mecánico Keychron Q1',
      price: 715000,
      description:
          'Teclado mecánico TKL de aluminio CNC, switches Gateron G Pro, retroiluminación RGB por tecla, compatible con Windows y macOS. Construcción premium.',
      category: 'periféricos',
      image: 'https://cdn-icons-png.flaticon.com/512/3659/3659898.png',
      rating: Rating(rate: 4.7, count: 198),
    ),
    Product(
      id: 11,
      title: 'Ratón Logitech MX Master 3S',
      price: 423000,
      description:
          'Ratón ergonómico inalámbrico con rueda de desplazamiento MagSpeed, 8000 DPI, botones silenciosos y hasta 70 días de batería. El favorito de los profesionales.',
      category: 'periféricos',
      image: 'https://cdn-icons-png.flaticon.com/512/3659/3659786.png',
      rating: Rating(rate: 4.8, count: 562),
    ),
    Product(
      id: 12,
      title: 'SSD Samsung 990 Pro 2TB',
      price: 762000,
      description:
          'Unidad SSD NVMe M.2 PCIe 4.0 con velocidades de lectura hasta 7,450 MB/s y escritura 6,900 MB/s. Ideal para gaming de alto rendimiento y edición de video.',
      category: 'almacenamiento',
      image: 'https://cdn-icons-png.flaticon.com/512/2779/2779775.png',
      rating: Rating(rate: 4.7, count: 438),
    ),
  ];

  // ── OPERACIONES CRUD ───────────────────────────────────────────────────────

  /// Devuelve la lista completa de productos (copia defensiva).
  Future<List<Product>> getProducts() async {
    // Simula latencia de red
    await Future.delayed(const Duration(milliseconds: 600));
    return List.unmodifiable(_products);
  }

  /// Devuelve un producto por su ID.
  Future<Product> getProductById(int id) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _products.firstWhere(
      (p) => p.id == id,
      orElse: () => throw ProductException('Producto #$id no encontrado.'),
    );
  }

  /// Agrega un nuevo producto a la lista LOCAL y retorna el ID asignado.
  /// ✅ Funciona realmente: el producto aparece en la lista inmediatamente.
  Future<int> createProduct({
    required String title,
    required double price,
    required String description,
    required String category,
    String image = 'https://cdn-icons-png.flaticon.com/512/2779/2779775.png',
  }) async {
    await Future.delayed(const Duration(milliseconds: 500));

    final newId = _nextId++;
    final newProduct = Product(
      id: newId,
      title: title,
      price: price,
      description: description,
      category: category,
      image: _iconForCategory(category),
      rating: const Rating(rate: 0.0, count: 0),
    );

    _products.add(newProduct);
    return newId;
  }

  /// Actualiza un producto existente en la lista LOCAL.
  /// ✅ Los cambios se reflejan al volver a la lista.
  Future<Product> updateProduct({
    required int id,
    required String title,
    required double price,
    required String description,
    required String category,
  }) async {
    await Future.delayed(const Duration(milliseconds: 500));

    final index = _products.indexWhere((p) => p.id == id);
    if (index == -1) throw ProductException('Producto #$id no encontrado.');

    final updated = _products[index].copyWith(
      title: title,
      price: price,
      description: description,
      category: category,
      image: _iconForCategory(category),
    );
    _products[index] = updated;
    return updated;
  }

  /// Elimina un producto de la lista LOCAL por su ID.
  /// ✅ El producto desaparece de la pantalla principal.
  Future<void> deleteProduct(int id) async {
    await Future.delayed(const Duration(milliseconds: 400));

    final index = _products.indexWhere((p) => p.id == id);
    if (index == -1) throw ProductException('Producto #$id no encontrado.');
    _products.removeAt(index);
  }

  // ── UTILIDAD INTERNA ───────────────────────────────────────────────────────

  /// Retorna el icono adecuado según la categoría del producto.
  String _iconForCategory(String category) {
    switch (category.toLowerCase()) {
      case 'laptops':
        return 'https://cdn-icons-png.flaticon.com/512/3474/3474360.png';
      case 'smartphones':
        return 'https://cdn-icons-png.flaticon.com/512/545/545245.png';
      case 'auriculares':
        return 'https://cdn-icons-png.flaticon.com/512/3659/3659784.png';
      case 'tablets':
        return 'https://cdn-icons-png.flaticon.com/512/2/2454.png';
      case 'monitores':
        return 'https://cdn-icons-png.flaticon.com/512/3659/3659897.png';
      case 'periféricos':
        return 'https://cdn-icons-png.flaticon.com/512/3659/3659898.png';
      case 'almacenamiento':
        return 'https://cdn-icons-png.flaticon.com/512/2779/2779775.png';
      default:
        return 'https://cdn-icons-png.flaticon.com/512/2779/2779775.png';
    }
  }
}

// ── EXCEPCIÓN PERSONALIZADA ────────────────────────────────────────────────

/// Excepción para errores del servicio de productos.
class ProductException implements Exception {
  final String message;
  const ProductException(this.message);

  @override
  String toString() => 'ProductException: $message';
}
