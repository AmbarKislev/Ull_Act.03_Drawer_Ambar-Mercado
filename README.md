# Promp
Actúa como un Desarrollador Senior de Flutter y Experto en UI/UX. Genera el código completo para una aplicación de panadería artesanal llamada "Entre Migas". El código debe ser modular, elegante y seguir las siguientes especificaciones técnicas estrictas:

1. Arquitectura y Estructura de Archivos
Localización: Todo el código debe estar dentro de la carpeta lib/.

Archivo main.dart: Configura un MaterialApp que utilice rutas nombradas (initialRoute: '/') para navegar.

Carpeta LasPaginas/: Crea esta carpeta dentro de lib/ y genera 4 archivos independientes: inicio.dart, carta.dart, ofertas.dart y ubicacion.dart.

2. Diseño Visual (Estilo Minimalista Premium)
Paleta de Colores: Fondo de pantalla en Blanco Hueso (0xFFF5F5F5), acentos en Oro Viejo (0xFFD4AF37) para iconos y títulos, y un Menú Lateral (Drawer) en Negro Grafito (0xFF2D2D2D).

AppBar: Debe ser totalmente transparente (elevation: 0, backgroundColor: Colors.transparent) con el título en texto negro, negrita y espaciado de letras elegante.

3. Requisitos del Drawer (Menú Hamburguesa)
IMPORTANTE: El código del Drawer debe estar definido y completo dentro de cada uno de los 4 archivos de las páginas para asegurar que las opciones no desaparezcan al navegar.

Header: Un UserAccountsDrawerHeader con fondo negro. Debe incluir:

Nombre: "Entre Migas"

Dirección: "Calle 45 #10-20"

Teléfono: "300 123 4567"

Correo: "hola@entremigas.com"

Avatar: Imagen circular desde una URL de GitHub.

Opciones (ListTile): Debe tener 4 botones con iconos (home, restaurant_menu, loyalty, map) que utilicen Navigator.pushReplacementNamed para cambiar entre las rutas.

4. Diseño del Cuerpo (Body)
Imagen Central: En cada página, colocar una imagen de 200x200 px desde GitHub.

Formato de Imagen: La imagen debe ser perfectamente circular (usando ClipRRect o BoxShape.circle) y tener una sombra suave (BoxShadow) para dar profundidad.

Textos: Debajo de la imagen, un título grande en mayúsculas y un párrafo descriptivo con los siguientes temas:

Inicio: Bienvenida al aroma artesanal.

Carta: Detalle de panes de masa madre y cafés.

Ofertas: Combos especiales y descuentos del día.

Ubicación: Horarios y mapa de contacto.

5. Entrega de Código
Primero, entrega el código completo en un solo archivo para probar en DartPad.

Luego, entrega los códigos por separado indicando el nombre del archivo y su ubicación en la carpeta LasPaginas para Firebase Studio.

## Pantallas Web
![alt text](image-3.png)
![alt text](image.png)
![alt text](image-1.png)
![alt text](image-2.png)

## Pantallas Android
![alt tex](image-4.png)
![alt text](image-5.png)
![alt text](image-6.png)
![alt text](image-7.png)
![alt text](image-8.png)
