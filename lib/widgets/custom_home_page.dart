import 'package:flutter/material.dart';
import 'package:news_app/models/article_model.dart';

class CustomHomePage extends StatelessWidget {
  final ArticleModel model;

  const new({super.key, required this.model});
  

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(50),
      onTap: () {
      },
      child: Card(
        elevation: 10,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
        child: Column(
          crossAxisAlignment: .start,
          children: [
            Image.network(model.imageUrl),
            Column(
              crossAxisAlignment: .start,
              children: [
                Text(model.title),
                Text(model.description, maxLines: 2,),

                Row(children: [
                  Icon(Icons.arrow_forward),
                  Text("Read Story")
                ],)
              ],
            )
          ],
        )
      ),
    );
  }
}