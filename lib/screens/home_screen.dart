import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:smart_app/data/mock_movies.dart';
import 'package:smart_app/widgets/movie_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 48, vertical: 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children:[
              // TÍTULO
              Row(
                children:[
                  Icon(Icons.favorite, color: Colors.red, size: 32),
                  SizedBox(width: 12,),
                  Text(
                    'Mis Películas Favoritas',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.w300
                    ),
                  )
                ],
              ),
              // LISTADO DE PELÍCULAS
              Expanded(
                child: GridView.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 4,
                    mainAxisSpacing: 24,
                    crossAxisSpacing: 18,
                    childAspectRatio: 0.75
                  ),
                  itemCount: mockMovies.length,
                  itemBuilder: (context, index) {
                    final movie = mockMovies[index];
                    return FadeInUp(
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 10),
                        child: MovieCard(
                          movie: movie,
                          onSelect: () {
                            context.push('/detail', extra: movie);
                          },
                          autofocus: index == 0
                        ),
                      )
                    );
                  }
                )
              )

            ],
          )
        ),
      ),
    );
  }
}