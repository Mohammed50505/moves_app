import 'package:flutter/material.dart';
import 'package:moves_app/categorycapulse.dart';
import 'package:moves_app/moive_model.dart';
import 'package:moves_app/movise_detail_ascreen.dart';
import 'package:moves_app/view_model.dart';

class crant extends StatefulWidget {
  const crant({super.key, required this.model});

  final MovieModel model;

  @override
  State<crant> createState() => _crantState();
}

class _crantState extends State<crant> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => Moviesdetailascreen(model: widget.model),
          ),
        );
      },

      child: Container(
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadiusGeometry.circular(12),
              child: Hero(
                tag: widget.model.id,
                child: Image.network(
                  "https://image.tmdb.org/t/p/w500/${widget.model.posterPath}",
                  width: 80,
                  height: 120,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(width: 5),
            Expanded(
              child: Container(
                // color: Colors.red,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 5,
                  children: [
                    Text(
                      widget.model.title,
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Row(
                      children: [
                        Icon(Icons.star, color: Colors.amber),
                        Text(widget.model.releaseDate),
                      ],
                    ),
                    const SizedBox(height: 3),
                    Wrap(
                      spacing: 5,
                      runSpacing: 10,
                      children: [
                        CategoryCapsule(),
                        CategoryCapsule(),
                        CategoryCapsule(),
                      ],
                    ),
                    Row(
                      children: [
                        Icon(Icons.schedule_outlined, color: Colors.teal),
                        Text(widget.model.releaseDate),
                        Spacer(),

                        ValueListenableBuilder(valueListenable: vm.favoriteMovies,
                         builder:(context, value, child) {
                            final isPresent = vm.favoriteMovies.value.contains(widget.model);
                           return   IconButton(
                          onPressed: () async {
                          if (isPresent){
                            vm.removeFormFavorite(widget.model);
                          }else{
                            vm.addToFavorite(widget.model);
                          }
                            widget.model.isSeck = !widget.model.isSeck;
                            setState(() {});
                          },
                          icon: widget.model.isSeck
                              ? Icon(Icons.favorite, color: Colors.red)
                              : Icon(Icons.favorite_border),
                          // icon:model Icon(Icons.favorite_border),
                        );
                         },)

                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
