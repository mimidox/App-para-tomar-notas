import 'package:flutter/material.dart';
import 'package:notas_electronica/pantallaDetalle.dart';
import 'nota.dart';

List<Nota> listaNotas = [];

class PantallaInicio extends StatefulWidget {
  const PantallaInicio({super.key});

  @override
  State<PantallaInicio> createState() => _PantallaInicioState();
}

class _PantallaInicioState extends State<PantallaInicio> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      appBar: AppBar(
        backgroundColor: Color(0xFF007566),
        leading: Icon(Icons.edit, color: Colors.white),
        title: Text(
          "Notas",
          style: TextStyle(
            color: Colors.white,
            fontSize: 30,
            fontWeight: FontWeight.bold,
          ),
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            bottom: Radius.circular(20),
          ),
        ),
      ),

      body: listaNotas.isEmpty
          ? Center(
              child: Opacity(
                opacity: 0.3,
                child: Image.asset(
                  'assets/image/fondoo.png',
                  width: 350,
                  height: 350,
                ),
              ),
            )
          : ListView.builder(
              padding: EdgeInsets.all(20),
              itemCount: listaNotas.length,
              itemBuilder: (context, index) {
                final nota = listaNotas[index];

                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            PantallaDetalle(nota: listaNotas[index]),
                      ),
                    );
                  },
                  child: Container(
                    padding:
                        EdgeInsets.symmetric(vertical: 15, horizontal: 20),
                    margin: EdgeInsets.only(bottom: 15),
                    decoration: BoxDecoration(
                      color: nota.completado
                          ? Colors.yellow[700]
                          : Colors.teal[300],
                      borderRadius: BorderRadius.circular(40),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          nota.nombre.toUpperCase(),
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        Row(
                          children: [
                            IconButton(
                              icon: Icon(Icons.delete, color: Colors.white),
                              onPressed: () {
                                setState(() {
                                  listaNotas.removeAt(index);
                                });
                              },
                            ),
                            IconButton(
                              icon: Icon(Icons.check_circle,
                                  color: Colors.white),
                              onPressed: () {
                                setState(() {
                                  nota.completado = !nota.completado;
                                });
                              },
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),

      floatingActionButton: SizedBox(
        width: 65,
        height: 65,
        child: FloatingActionButton(
          onPressed: () async {
            final nota =
                await Navigator.pushNamed(context, '/pantallaProyecto');

            if (nota != null) {
              setState(() {
                listaNotas.add(nota as Nota);
              });
            }
          },
          backgroundColor: Color.fromARGB(255, 72, 255, 218),
          shape: CircleBorder(),
          child: Icon(
            Icons.add,
            size: 65,
            color: Colors.yellow,
          ),
        ),
      ),

      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,

      bottomNavigationBar: ClipRRect(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        child: BottomAppBar(
          color: Colors.teal,
          shape: CircularNotchedRectangle(),
          notchMargin: 8,
          child: SizedBox(height: 60),
        ),
      ),
    );
  }
}
