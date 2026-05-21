import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsi/models/book.dart';
import 'package:responsi/repository/book_repository.dart';

class BookDetailScreen extends StatefulWidget {
  final BookRepository characterRepository;

  const BookDetailScreen({
    super.key,
    required this.characterRepository,
  });

  @override
  State<BookDetailScreen> createState() => _CharacterDetailScreenState();
}

class _CharacterDetailScreenState extends State<BookDetailScreen> {
  
  Book? book;

  @override
  void initState() {
    super.initState();

    initialLoad();
  }

  Future<void> initialLoad() async {
    final idString =
    Get.parameters['id'];

    if (idString == null) {
      throw Exception('ID not found');
    }

    final int index =
        int.parse(idString);

    Book? result = await widget.characterRepository.getBooksByIndex(index);

    setState(() {
      book = result;
    });
  }


  @override
  Widget build(BuildContext context) {
    if(book == null) {
      return Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    } 

    return Scaffold(
      appBar: AppBar(
        leading: 
          IconButton(onPressed: (){
            Get.back();
          }, icon: Icon(Icons.arrow_back))
        ,
        title: Text(book!.title),
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),

          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,

            children: [

              /// IMAGE
              ClipRRect(
                borderRadius:
                    BorderRadius.circular(16),

                child: Image.network(
                  book!.cover,

                  width: double.infinity,
                  height: 350,

                  fit: BoxFit.cover,

                  loadingBuilder: (
                    context,
                    child,
                    loadingProgress,
                  ) {

                    if (loadingProgress == null) {
                      return child;
                    }

                    return SizedBox(
                      height: 350,

                      child: Center(
                        child:
                            CircularProgressIndicator(),
                      ),
                    );
                  },

                  errorBuilder: (
                    context,
                    error,
                    stackTrace,
                  ) {
                    return Container(
                      height: 350,
                      width: double.infinity,

                      alignment: Alignment.center,

                      child: Icon(
                        Icons.broken_image,
                        size: 48,
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 24),

              /// FULL NAME
              Text(
                book!.originalTitle,

                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 16),

              /// DETAIL CARD
              Card(
                elevation: 2,

                child: Padding(
                  padding: const EdgeInsets.all(16),

                  child: Column(
                    children: [

                      buildItem(
                        title: 'Original title',
                        value: book!.originalTitle,
                      ),

                      buildItem(
                        title: 'Release date',
                        value:
                            book!.releaseDate,
                      ),

                      buildItem(
                        title: 'Total pages',
                        value:
                            "${book!.pages}",
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 24),

              /// CHILDREN
              Text(
                book!.description,

                style: const TextStyle(
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildItem({
    required String title,
    required String value,
  }) {

    return Padding(
      padding: const EdgeInsets.only(bottom: 16),

      child: Row(
        crossAxisAlignment:
            CrossAxisAlignment.start,

        children: [

          SizedBox(
            width: 130,

            child: Text(
              title,

              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          Expanded(
            child: Text(value),
          ),
        ],
      ),
    );
  }
}