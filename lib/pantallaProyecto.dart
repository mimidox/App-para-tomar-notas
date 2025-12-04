import 'package:flutter/material.dart';
import 'package:notas_electronica/nota.dart';

class PantallaProyecto extends StatefulWidget {
  const PantallaProyecto({super.key});

  @override
  State<PantallaProyecto> createState() => _PantallaProyectoState();
}

class _PantallaProyectoState extends State<PantallaProyecto> {

  TextEditingController nombreCtrl = TextEditingController();
  TextEditingController descripcionCtrl = TextEditingController();
  TextEditingController inicioCtrl = TextEditingController();
  TextEditingController finCtrl = TextEditingController();


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Color(0xFF007566),
        title: Text("Agrega un nuevo proyecto", style: TextStyle(color: Colors.white, fontSize: 25, fontWeight: FontWeight.bold),),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            bottom: Radius.circular(20)
          )
        ),
      ),

      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 50,),
          //--------------------------------------------NOMBRE DEL PROYECTO------------------------------------

          Text("Nombre del proyecto", style: TextStyle(color: Colors.yellow, fontWeight: FontWeight.bold, fontSize: 20),),
          SizedBox(
            width: 280,
            child: TextField(
              style: TextStyle(
                fontStyle: FontStyle.italic,
              ),
              decoration: InputDecoration(
                labelText: 'ingrese el nombre de su proyecto',
                floatingLabelBehavior: FloatingLabelBehavior.never,

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                filled: true,
                fillColor: Color.fromARGB(255, 255, 255, 255),

                labelStyle: TextStyle(
                  fontStyle: FontStyle.italic,
                ),
              ),
              controller: nombreCtrl,
            ),
          ),
          SizedBox(height: 40,),

          //--------------------------------------------DESCRIPCION DEL PROYECTO------------------------------------
         Text("Descripción del proyecto", style: TextStyle(color: Colors.yellow, fontWeight: FontWeight.bold, fontSize: 20),),
          SizedBox(
            width: 400,
            height: 160,
            child: TextField(
              style: TextStyle(
                fontStyle: FontStyle.italic,
              ),
              maxLines: null,      // ← permite crecer
              minLines: 10,
              decoration: InputDecoration(
                labelText: 'Descripción de su proyecto',
                floatingLabelBehavior: FloatingLabelBehavior.never,

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                filled: true,
                fillColor: Color.fromARGB(255, 255, 255, 255),

                labelStyle: TextStyle(
                  fontStyle: FontStyle.italic,
                ),
              ),
              controller: descripcionCtrl,
            ),
          ),
          SizedBox(height: 40,),

          //--------------------------------------------FECHA INICIO------------------------------------
          Text("Inicio del proyecto", style: TextStyle(color: Colors.yellow, fontWeight: FontWeight.bold, fontSize: 20),),
          SizedBox(
            width: 280,
            child: TextField(
              style: TextStyle(
                fontStyle: FontStyle.italic,
              ),
              decoration: InputDecoration(
                labelText: 'Fecha de inicio del proyecto',
                floatingLabelBehavior: FloatingLabelBehavior.never,

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                filled: true,
                fillColor: Color.fromARGB(255, 255, 255, 255),

                labelStyle: TextStyle(
                  fontStyle: FontStyle.italic,
                ),
              ),
              controller: inicioCtrl,
            ),
          ),
          SizedBox(height: 40,),

          //--------------------------------------------CONCLUSION DEL PROYECTO------------------------------------
          Text("Conclución del proyecto", style: TextStyle(color: Colors.yellow, fontWeight: FontWeight.bold, fontSize: 20),),
          SizedBox(
            width: 280,
            child: TextField(
              style: TextStyle(
                fontStyle: FontStyle.italic,
              ),
              decoration: InputDecoration(
                labelText: 'Fecha de conclución del proyecto',
                floatingLabelBehavior: FloatingLabelBehavior.never,

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                filled: true,
                fillColor: Color.fromARGB(255, 255, 255, 255),

                labelStyle: TextStyle(
                  fontStyle: FontStyle.italic,
                ),
              ),
              controller: finCtrl,
            ),
          ) 
        ],
      ),

      
          


      floatingActionButton: SizedBox(
        width: 65,
        height: 65,
        child: FloatingActionButton(
          onPressed: () {
            // Crear nota
            final nuevaNota = Nota(
              nombre: nombreCtrl.text,
              descripcion: descripcionCtrl.text,
              fechaInicio: inicioCtrl.text,
              fechaFin: finCtrl.text,
            );

            Navigator.pop(context, nuevaNota);
          },
          backgroundColor: Color.fromARGB(255, 72, 255, 218),
          shape: CircleBorder(),
          child: Icon(
            Icons.check,
            size: 50,
            color: Colors.yellow,
          ),
        ),
      ),


      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,

      // Barra inferior
      bottomNavigationBar: ClipRRect(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(20), //  Bordes redondeados arriba
        ),
        child: BottomAppBar(
          color: Colors.teal,
          shape: CircularNotchedRectangle(), //  Hueco para el FAB
          notchMargin: 8,
          child: SizedBox(height: 60),
        ),
      ),
    );
  }
}