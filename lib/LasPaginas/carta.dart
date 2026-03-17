import 'package:flutter/material.dart';

class CartaPage extends StatelessWidget {
  const CartaPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        iconTheme: const IconThemeData(color: Colors.black),
        title: const Text("LA CARTA", style: TextStyle(color: Colors.black, fontWeight: FontWeight.w900, letterSpacing: 2)),
      ),
      drawer: _construirDrawer(context),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _imagenCircular('https://raw.githubusercontent.com/AmbarKislev/pannnnnn/refs/heads/main/artesanal-removebg-preview.png'),
            const SizedBox(height: 30),
            const Text("NUESTROS PANES", style: TextStyle(fontSize: 26, letterSpacing: 5, fontWeight: FontWeight.w300)),
            const Text("Masa madre y café de origen.", style: TextStyle(color: Colors.grey, fontStyle: FontStyle.italic)),
          ],
        ),
      ),
    );
  }

  // REPETIMOS EL DRAWER COMPLETO AQUÍ
  Widget _construirDrawer(BuildContext context) {
    return Drawer(
      child: Container(
        color: const Color(0xFF2D2D2D),
        child: Column(
          children: [
            const UserAccountsDrawerHeader(
              decoration: BoxDecoration(color: Color(0xFF1A1A1A)),
              accountName: Text("ENTRE MIGAS", style: TextStyle(color: Color(0xFFD4AF37), fontWeight: FontWeight.bold, fontSize: 18)),
              accountEmail: Text("Calle 45 #10-20\n300 123 4567\nhola@entremigas.com"),
              currentAccountPicture: CircleAvatar(backgroundImage: NetworkImage('https://raw.githubusercontent.com/AmbarKislev/pannnnnn/refs/heads/main/perfil-avatar-mujer-icono-redondo_24640-14042.avif')),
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
      decoration: BoxDecoration(shape: BoxShape.circle, boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 20, spreadRadius: 5)]),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(100),
        child: Image.network(url, width: 200, height: 200, fit: BoxFit.cover, errorBuilder: (c, e, s) => const Icon(Icons.restaurant_menu, size: 100)),
      ),
    );
  }
}