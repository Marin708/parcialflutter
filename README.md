# 🛒 Tech Store App

## 📌 Descripción del Proyecto

**Tech Store App** es una aplicación móvil desarrollada en **Flutter** que simula una tienda de productos tecnológicos. Permite gestionar un catálogo de productos de manera dinámica utilizando almacenamiento local en memoria durante la ejecución de la aplicación.

El proyecto está enfocado en demostrar la implementación de una arquitectura básica con separación por capas (modelos, servicios, pantallas y widgets), así como operaciones CRUD completas.

---

## ⚙️ Funcionalidades Principales

### 📦 Gestión de Productos (CRUD)

* **Crear productos:** Permite agregar nuevos productos al catálogo.
* **Leer productos:** Visualización de todos los productos en formato de grilla.
* **Actualizar productos:** Edición de información existente.
* **Eliminar productos:** Eliminación con confirmación previa.

---

### 🔎 Visualización y Navegación

* Pantalla principal con listado de productos.
* Navegación hacia:

  * Detalle de producto.
  * Pantalla de creación de producto.
* Recarga automática de datos al regresar a la pantalla principal.

---

### 🧠 Lógica de Negocio

* Uso de un servicio (`ProductService`) que simula una API con:

  * Retardos artificiales (simulación de red).
  * Manejo de excepciones personalizadas (`ProductException`).
* Identificadores autoincrementales para nuevos productos.

---

### 🗂️ Organización del Proyecto

El proyecto está estructurado en varias capas:

* **models/** → Define la estructura de datos (`Product`, `Rating`)
* **services/** → Lógica de negocio y manejo de datos
* **screens/** → Interfaces principales de usuario
* **widgets/** → Componentes reutilizables

---

### 🎨 Diseño y UI

* Uso de **Material 3**.
* Tema personalizado con `ColorScheme`.
* Componentes estilizados como:

  * Tarjetas (Card)
  * Botones (FilledButton)
  * Inputs con bordes redondeados
* Interfaz moderna y responsiva.

---

### 🏷️ Filtros por Categoría

* Permite filtrar productos por categorías dinámicamente:

  * Laptops
  * Smartphones
  * Auriculares
  * Tablets
  * Monitores
  * Periféricos
  * Almacenamiento

---

### ⚠️ Manejo de Errores

* Captura y visualización de errores mediante mensajes en pantalla.
* Uso de `SnackBar` para notificaciones al usuario.

---

## 🚀 Características Técnicas

* Lenguaje: **Dart**
* Framework: **Flutter**
* Arquitectura: Modular (separación por responsabilidades)
* Persistencia: Memoria local (no base de datos)

---

## 📌 Notas Importantes

* Los datos **no se almacenan de forma persistente** (se pierden al cerrar la app).
* Ideal como proyecto académico o base para aplicaciones más complejas.

---

## 👨‍💻 Autor

Proyecto desarrollado como práctica de gestión de productos y arquitectura en Flutter.
