import 'package:flutter/material.dart';
import 'package:news_app/providers/article_provider.dart';
import 'package:news_app/widgets/custom_search.dart';
import 'package:provider/provider.dart';

class SearchPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Search"), centerTitle: true),
      body: Column(
        mainAxisAlignment: .center,
        children: [
          SearchBar(
            leading: Icon(Icons.search),
            hintText: "Search",
            onChanged: (value) {
              if (value.isNotEmpty) {
                context.read<ArticleProvider>().getBySearchProvider(value);
              }
            },
          ),
          Expanded(
            child: Consumer<ArticleProvider>(
              builder: (context, value, child) {
                final articles = value.search?.articles;

                if (articles == null) {
                  return Center(child: CircularProgressIndicator());
                } else if (articles.isEmpty) {
                  return Text("None Data");
                }

                return ListView.builder(
                  shrinkWrap: true,
                  itemCount: articles.length,
                  itemBuilder: (context, index) {
                    return CustomSearch(model: articles[index]);
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
