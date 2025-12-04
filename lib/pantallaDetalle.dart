import 'package:flutter/material.dart';
import 'nota.dart';

class PantallaDetalle extends StatelessWidget {
  final Nota nota;

  const PantallaDetalle({super.key, required this.nota});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Color(0xFF007566),
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),

        // NOMBRE DEL PROYECTO
        title: Text(
          nota.nombre.toUpperCase(),
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),

        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
        ),

        
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // DESCRIPCIÓN
              Text(
                nota.descripcion,
                style: TextStyle(color: Colors.white, fontSize: 18, height: 1.5),
              ),

              SizedBox(height: 25),

              // FECHA DE INICIO
              RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: "Fecha de inicio: ",
                      style: TextStyle(
                        color: Colors.cyanAccent,
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                    TextSpan(
                      text: nota.fechaInicio,
                      style: TextStyle(color: Colors.white, fontSize: 18),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 20),

              // FECHA DE CONCLUSIÓN
              RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: "Fecha de conclusión: ",
                      style: TextStyle(
                        color: Colors.cyanAccent,
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                    TextSpan(
                      text: nota.fechaFin,
                      style: TextStyle(color: Colors.white, fontSize: 18),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
