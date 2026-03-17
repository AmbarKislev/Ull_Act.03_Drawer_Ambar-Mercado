import 'package:flutter/material.dart';

class InicioPage extends StatelessWidget {
  const InicioPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      extendBodyBehindAppBar: true, // Permite que el fondo suba detrás de la barra
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        iconTheme: const IconThemeData(color: Colors.black),
        title: const Text("ENTRE MIGAS", 
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w900, letterSpacing: 2)),
      ),
      drawer: _construirDrawer(context),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Imagen principal con sombra y borde circular
            _imagenCircular('https://raw.githubusercontent.com/AmbarKislev/pannnnnn/refs/heads/main/croissant.webp'),
            const SizedBox(height: 30),
            const Text("BIENVENIDOS", 
              style: TextStyle(fontSize: 26, letterSpacing: 5, fontWeight: FontWeight.w300)),
            const Text("El aroma que te hace volver.", 
              style: TextStyle(color: Colors.grey, fontStyle: FontStyle.italic)),
          ],
        ),
      ),
    );
  }

  Widget _construirDrawer(BuildContext context) {
    return Drawer(
      child: Container(
        color: const Color(0xFF2D2D2D),
        child: ListView( // CAMBIADO: ListView evita que el texto se corte
          padding: EdgeInsets.zero,
          children: [
            UserAccountsDrawerHeader(
              decoration: const BoxDecoration(color: Color(0xFF1A1A1A)),
              accountName: const Text("ENTRE MIGAS", 
                style: TextStyle(color: Color(0xFFD4AF37), fontWeight: FontWeight.bold, fontSize: 18)),
              accountEmail: const Text(
                "Calle 45 #10-20\n300 123 4567\nhola@entremigas.com",
                style: TextStyle(color: Colors.white70, height: 1.4), // Altura de línea para que se lea todo
              ),
              currentAccountPicture: const CircleAvatar(
                backgroundColor: Color(0xFFD4AF37),
                child: Padding(
                  padding: EdgeInsets.all(2), // Borde para la foto
                  child: CircleAvatar(
                    backgroundImage: NetworkImage('https://raw.githubusercontent.com/AmbarKislev/pannnnnn/refs/heads/main/perfil-avatar-mujer-icono-redondo_24640-14042.avif'),
                  ),
                ),
              ),
            ),
            _itemMenu(context, Icons.home_outlined, "INICIO", "/"),
            _itemMenu(context, Icons.restaurant_menu, "LA CARTA", "/carta"),
            _itemMenu(context, Icons.loyalty_outlined, "OFERTAS", "/ofertas"),
            _itemMenu(context, Icons.map_outlined, "UBICACIÓN", "/ubicacion"),
          ],
        ),
      ),
    );
  }

  Widget _itemMenu(BuildContext context, IconData icon, String label, String route) {
    return ListTile(
      leading: Icon(icon, color: const Color(0xFFD4AF37)),
      title: Text(label, style: const TextStyle(color: Colors.white70, letterSpacing: 2, fontSize: 12)),
      onTap: () => Navigator.pushReplacementNamed(context, route),
    );
  }

  Widget _imagenCircular(String url) {
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle, 
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 20, spreadRadius: 5)]
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(100),
        child: Image.network(
          url, 
          width: 200, 
          height: 200, 
          fit: BoxFit.cover,
          // Esto ayuda si la imagen de GitHub tarda en cargar
          errorBuilder: (context, error, stackTrace) => Container(
            width: 200, height: 200, color: Colors.grey[300],
            child: const Icon(Icons.bakery_dining, size: 80, color: Colors.grey),
          ),
        ),
      ),
    );
  }
}