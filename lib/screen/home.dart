import 'package:flutter/material.dart';
import 'package:flutter_hoja_de_vida_/screen/acerca_de_mi.dart';
import 'package:flutter_hoja_de_vida_/screen/datosPersonales.dart';
import 'package:flutter_hoja_de_vida_/screen/empleo.dart';
import 'package:flutter_hoja_de_vida_/screen/estudios.dart';

class Menuprincipal extends StatefulWidget {
  const Menuprincipal({super.key});

  @override
  State<Menuprincipal> createState() => _MenuprincipalState();
}

class _MenuprincipalState extends State<Menuprincipal> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Hoja de Vida"),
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
              onTap: () {
                Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const Datospersonales()));
                  },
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
              onTap: () => Navigator.pop(context),
            ),
          ],
        ),
      ),
      
      body:ListView(
        padding: const EdgeInsets.all(16),
        children: [
          SizedBox(height: 20,),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.account_circle, size: 40),
            title: const Text("Datos Personales"),
            onTap: () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const Datospersonales()));
            },
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.info, size: 40),
            title: const Text("Acerca de mí"),
            onTap: () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const AcercaDeMi()));
            },
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.school, size: 40),
            title: const Text("Estudios"),
            onTap: () {
              Navigator.push(
                  context, MaterialPageRoute(builder: (_) => const Estudios()));
            },
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.work, size: 40),
            title: const Text("Empleos"),
            onTap: () {
              Navigator.push(
                  context, MaterialPageRoute(builder: (_) => const Empleo()));
            },
          ),
          const Divider(),
        ],
      ),
    );
  }
}
