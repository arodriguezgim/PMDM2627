import 'package:api_rest_2/model/personaje.dart';
import 'package:flutter/material.dart';

class DetailScreen extends StatelessWidget {

  final Personaje personaje;
   
  const DetailScreen({super.key, required this.personaje});
  
  @override
  Widget build(BuildContext context) {

    // Obtenemos el ancho y el alto de la pantalla del dispositivo.
    final size = MediaQuery.of(context).size;

    return Scaffold(
      appBar: AppBar(title: Text( personaje.name ?? 'Sin Nombre' ),),
      body: SizedBox(
        width: double.infinity,
        height: double.infinity,
        child: Column(
          children: [
            SizedBox(
              height: size.height *0.35,
              width: double.infinity,
              child: Hero(
                tag: personaje.id!,
                child: Image.network(
                  personaje.image!,
                  fit: .cover,),
              ),
            ),
            Container(
              padding: EdgeInsets.all(10),
              height: size.height * 0.14,
              width: double.infinity,
              child: Row(
                children: [
                  cardData('Status', personaje.status.toString() =="Status.ALIVE" ? "ALIVE" : "DEAD" ),
                  cardData('Specie', personaje.species.toString() ),
                  cardData('Origin', personaje.origin!.name.toString() ),
                ],
              ),
            )
          ],
        ),
      )
    );
  }

  Expanded cardData(String titulo, String caracteristica) {
    return Expanded(
                  child: Card(
                    child: Column(
                      crossAxisAlignment: .center,
                      mainAxisAlignment: .center,
                      mainAxisSize: .max,
                      children: [
                        Text(titulo),
                        Text( caracteristica, style: TextStyle(overflow: .ellipsis), )
                      ],
                    ),
                  ),
                );
  }
}