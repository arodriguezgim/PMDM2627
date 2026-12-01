import 'package:api_rest_2/providers/rickmorty_provider.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
   
  const HomeScreen({super.key});
  
  @override
  Widget build(BuildContext context) {

    final rickAndMortyProvider = RickMortyProvider();
    
    
    return Scaffold(
      appBar: AppBar(
        title: Text('Rick & Morty'),
        centerTitle: true,),
      body: FutureBuilder(
        future: rickAndMortyProvider.obtenerPersonajes(),
        builder: (context, snapshot) {
          if ( snapshot.hasError) {
            return Center(child: Text('Se ha producido un error'));
          }
          else if ( snapshot.connectionState == ConnectionState.waiting ) {
            return Center(child: CircularProgressIndicator.adaptive());
          } else {
            // Tengo una lista con datos
            
            final _controller = ScrollController();
            final _personajes = rickAndMortyProvider.personajes;

            return GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                ), 
              itemCount: _personajes.length,
              controller: _controller,
              itemBuilder: (context, index) {
                final personaje = _personajes[index];
                return GestureDetector(
                  onTap: () {
                    context.go('detalle', extra: personaje);
                  },
                  child: Card(
                    child: Column(
                      children: [
                        Expanded(child: Image.network(personaje.image, fit: .cover,)),
                        Text( personaje.name, style: TextStyle(fontSize: 16, overflow: .ellipsis),)
                      ],
                    )
                  ),
                );
              },
            );
          }
        },)
    );
  }
}