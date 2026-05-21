import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:responsi/models/book.dart';
import 'package:responsi/repository/book_repository.dart';
import 'package:responsi/screens/components/book_card.dart';
import 'package:responsi/services/auth_service.dart';

class BookScreen extends StatefulWidget {
  final BookRepository repository;

  const BookScreen({
    super.key,
    required this.repository
  });

  @override
  State<BookScreen> createState() => _CharacterScreenState();
}

class _CharacterScreenState extends State<BookScreen> {
  List<Book> books = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();

    loadCharacters();
  }

  Future<void> loadCharacters() async {

    final result =
        await widget.repository.getBooks();

    setState(() {
      books = result;
      isLoading = false;
    });
  }
  @override
  Widget build(BuildContext context) {
    if(isLoading) {
      return Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    } 

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Harry Potter Books Galery"
        ),
        actions: [
          IconButton(
            onPressed: () {
              Get.toNamed("/profile");
            }, 
            icon: Icon(Icons.person)
          ),
          IconButton(
            onPressed: () {
              AuthService.instance.logout();

              Get.offAllNamed("/login");
            }, 
            icon: Icon(Icons.logout)
          )
        ],
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.all(16),
        child: ElevatedButton(
          onPressed: () {
            Get.toNamed("/spell");
          }, 
          child: Text("Speels")),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: ListView.builder(
          itemCount: books.length,
          itemBuilder: (context, index) {
            return BookCard(book: books[index]);
          }
        ),
      )
    );
  }
}