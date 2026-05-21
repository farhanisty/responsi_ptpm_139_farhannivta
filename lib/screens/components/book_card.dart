import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:responsi/models/book.dart';

class BookCard extends StatelessWidget {
  final Book book;
  const BookCard({
    required this.book,
    super.key
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Get.toNamed("/book/${book.index}");
      },
      child: Card(
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Expanded(
          child: Row(
            children: [
              Image.network(
                book.cover,
                width: 50,
                loadingBuilder: (
                  context,
                  child,
                  loadingProgress,
                ) {
          
                  if (loadingProgress == null) {
                    return child;
                  }
          
                  return Center(
                    child: CircularProgressIndicator(),
                  );
                },
              ),
              SizedBox(width: 20),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      book.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      "Release date ${book.releaseDate}"
                    )
                  ],
                ),
              )
            ],
          ),
        )
      ),
    ),
    );
  }}