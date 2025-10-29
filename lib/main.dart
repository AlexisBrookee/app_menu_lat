import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Material App',
      debugShowCheckedModeBanner: false,
      home: Home(),
    );
  }
}


class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}


class _HomeState extends State<Home> {
  
  String _mensajeMostrado =
      "¡Hola! Desliza desde la izquierda para ver el menú.";

  
  void _seleccionarOpcion(String mensaje) {
    setState(() {
      
      _mensajeMostrado = mensaje;
    });
    
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Mi App'),
        backgroundColor: Colors.blueAccent,
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(
                color: Colors.yellow,
                image: DecorationImage(
                  image: AssetImage('images/A-Cat.jpg'),
                  fit: BoxFit.cover,
                ),
              ),
              child: Text(
                "Opciones",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 25,
                ),
              ),
            ),
            
            ListTile(
              leading: Icon(Icons.home),
              title: Text('Inicio'),
              onTap: () {
                _seleccionarOpcion('Esto es Inicio');
              },
            ),
            ListTile(
              leading: Icon(Icons.book), 
              title: Text('Catalogos'),
              onTap: () {
                _seleccionarOpcion('Estos son los Catálogos');
              },
            ),
            ListTile(
              leading: Icon(
                  Icons.shopping_cart),
              title: Text('Compras'),
              onTap: () {
                _seleccionarOpcion('Aquí están tus Compras');
              },
            ),
            ListTile(
              leading: Icon(Icons.exit_to_app),
              title: Text('Salir'),
              onTap: () {
                _seleccionarOpcion('¡Has salido de la app!');
              },
            ),
          ],
        ),
      ),
      
      body: Center(
        child: Text(
          _mensajeMostrado,
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}

