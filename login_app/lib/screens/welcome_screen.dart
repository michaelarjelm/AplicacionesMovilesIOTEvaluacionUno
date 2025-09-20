import 'package:flutter/material.dart';

class WelcomeScreen extends StatelessWidget {
  final String email;
  
  const WelcomeScreen({Key? key, required this.email}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Bienvenida'),
        backgroundColor: Colors.green,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Logo INACAP
            Container(
              width: 120,
              height: 120,
              child: Image.network(
                'https://www.curriculumnacional.cl/614/articles-180958_imagen_portada.thumb_iNormal.jpg',
                width: 120,
                height: 120,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: 120,
                    height: 120,
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(Icons.assignment, color: Colors.white, size: 60),
                  );
                },
              ),
            ),
            SizedBox(height: 40),
            
            // Mensaje de bienvenida
            Text(
              'Bienvenido $email',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 20),
            
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Has ingresado correctamente a la aplicación ',
                  style: TextStyle(fontSize: 16),
                ),
                Text('🎉', style: TextStyle(fontSize: 16)),
              ],
            ),
            SizedBox(height: 40),
            
            // Botón para regresar
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),
              ),
              child: Text('Cerrar Sesión'),
            ),
          ],
        ),
      ),
    );
  }
}