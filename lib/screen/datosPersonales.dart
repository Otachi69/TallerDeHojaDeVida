import 'package:flutter/material.dart';
import 'package:flutter_hoja_de_vida_/screen/acerca_de_mi.dart';
import 'package:flutter_hoja_de_vida_/screen/estudios.dart';
import 'package:flutter_hoja_de_vida_/screen/home.dart';

class Datospersonales extends StatefulWidget {
  const Datospersonales({super.key});

  @override
  State<Datospersonales> createState() => _DatospersonalesState();
}

class _DatospersonalesState extends State<Datospersonales> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Datos Personales"),
        centerTitle: true,
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Center(
                child: Text(
                  "Menú de Opciones",
                  style: TextStyle(color: Colors.white, fontSize: 20),
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text("Inicio"),
              onTap: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const Menuprincipal())),
            ),
            ListTile(
              leading: const Icon(Icons.person),
              title: const Text("Panel de Usuario"),
              onTap: () {Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const Datospersonales()));},
            ),
            ListTile(
              leading: const Icon(Icons.info),
              title: const Text("Acerca de"),
              onTap: () {
                  Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const AcercaDeMi()));
              },
            ),
            ListTile(
              leading: Icon(Icons.school),
              title: const Text("Estudio"),
              onTap: () {
                Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const Estudios()));
              },
            ),
            ListTile(
              leading: const Icon(Icons.exit_to_app),
              title: const Text("Salir"),
              onTap: () {
                Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const Menuprincipal()));
              },
            ),
          ],
        ),
      ),
      
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: CircleAvatar(
                radius: 60,
                backgroundImage:  AssetImage('https://picsum.photos/330/200'),
              ),
            ),
            SizedBox(height: 40,),
            Center(
              child: Card(
                child: Column(
                    children: [
                        Text("Nombres: Miguel Angel", style: TextStyle(fontSize: 18)),
                        Text("Apellidos: Mosquera Mosquera", style: TextStyle(fontSize: 18)),
                        Text("Dirección: Calle 123 #45-67", style: TextStyle(fontSize: 18)),
                        Text("Teléfono: 3001234567", style: TextStyle(fontSize: 18)),
                        Text("Email: miguel@example.com", style: TextStyle(fontSize: 18)),
 
                    ],
                ), 
              ),
            ), 
          ],
        ),
      ),
    );
  }
}
