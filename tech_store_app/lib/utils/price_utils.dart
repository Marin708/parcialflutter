/// Utilidades para manejar precios en Pesos Colombianos (COP).

/// Convierte un double a formato COP con puntos de miles.
/// Ejemplo: 1280000.0 → "1.280.000"
String formatCOP(double price) {
  final int pesos = price.round();
  final String raw = pesos.toString();
  final StringBuffer buffer = StringBuffer();
  int count = 0;
  for (int i = raw.length - 1; i >= 0; i--) {
    if (count > 0 && count % 3 == 0) buffer.write('.');
    buffer.write(raw[i]);
    count++;
  }
  return buffer.toString().split('').reversed.join('');
}

/// Convierte un string en formato COP (con puntos de miles) a double.
/// Ejemplo: "1.280.000" → 1280000.0
/// Ejemplo: "1280000" → 1280000.0
double? parseCOP(String value) {
  // Elimina puntos de miles y espacios
  final clean = value.trim().replaceAll('.', '').replaceAll(' ', '');
  if (clean.isEmpty) return null;
  final parsed = double.tryParse(clean);
  if (parsed == null || parsed <= 0) return null;
  return parsed;
}

/// Valida que un string sea un precio COP válido.
String? validateCOP(String? value) {
  if (value == null || value.trim().isEmpty) return 'El precio es obligatorio.';
  final parsed = parseCOP(value);
  if (parsed == null) return 'Ingresa un precio válido. Ej: 1.280.000';
  return null;
}
