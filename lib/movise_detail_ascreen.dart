import 'package:flutter/material.dart';
import 'package:moves_app/categorycapulse.dart';
import 'package:moves_app/moive_model.dart';
import 'package:moves_app/view_model.dart';

class Moviesdetailascreen extends StatelessWidget {
  const Moviesdetailascreen({super.key, required this.model});
  final MovieModel model;
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return Scaffold(
      body: Container(
        height: size.height,
        child: Stack(
          children: [
            Hero(
              tag: model.id,
              child: Image.network(
                "https://image.tmdb.org/t/p/w500/${model.backdropPath}",
                // height: 400,
                height: size.height * 0.4,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            Positioned(
              top: 40,
              left: 15,
              child: Container(
                padding: EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: vm.isDarkMode.value
                      ? Colors.black87
                      : const Color.fromARGB(255, 247, 244, 244),
                  borderRadius: BorderRadius.circular(70),
                ),
                child: IconButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: Icon(Icons.arrow_back_ios),
                ),
              ),
            ),
            Positioned(
              bottom: 0,
              height: size.height * 0.61,
              width: size.width,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 15, vertical: 20),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(30),
                    topRight: Radius.circular(30),
                  ),
                  color:vm.isDarkMode.value? Colors.grey.shade900:Colors.white,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      model.title,
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      children: [
                        Icon(Icons.star, color: Colors.amber),
                        const SizedBox(width: 4),
                        Text(model.voteAverage.toStringAsFixed(1)),
                        Spacer(),
                        Text(model.releaseDate),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Wrap(
                      spacing: 12,
                      children: [CategoryCapsule(), CategoryCapsule()],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      model.description,
                      style: TextStyle(fontWeight: FontWeight.w500),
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
