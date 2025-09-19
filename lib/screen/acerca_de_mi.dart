import 'package:flutter/material.dart';
import 'package:flutter_hoja_de_vida_/screen/datosPersonales.dart';
import 'package:flutter_hoja_de_vida_/screen/estudios.dart';
import 'package:flutter_hoja_de_vida_/screen/home.dart';

class AcercaDeMi extends StatefulWidget {
  const AcercaDeMi({super.key});

  @override
  State<AcercaDeMi> createState() => _AcercaDeMiState();
}

class _AcercaDeMiState extends State<AcercaDeMi> {
  @override
  Widget build(BuildContext context) {
     return Scaffold(
      appBar: AppBar(
        title: const Text("Acerca de mí"),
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
      body: Center(
        child: Card(
          elevation: 8,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          margin: const EdgeInsets.all(20),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: const [
                CircleAvatar(
                  radius: 50,
                  backgroundImage: AssetImage("assets/imagen_perfil.png"), // 👈 coloca tu foto
                ),
                SizedBox(height: 20),
                Text(
                  "Miguel Mosquera",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 10),
                Text(
                  "Desarrollador de software con experiencia en Flutter, "
                  "Java y Python. Apasionado por la tecnología, la "
                  "educación y la creación de soluciones innovadoras. "
                  "Me gusta aprender constantemente y compartir conocimiento.",
                  style: TextStyle(fontSize: 16),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 15),
                Text(
                  "Correo: miguel@example.com",
                  style: TextStyle(fontSize: 14, fontStyle: FontStyle.italic),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}