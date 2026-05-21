import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:responsi/models/book.dart';
import 'package:responsi/repository/book_repository.dart';

class ApiBookRepository implements BookRepository {
  List<Book> books = [];
  bool isCalled = false;

  @override
  Future<Book?> getBooksByIndex(int index) async {
    if(!isCalled) {
      await getBooks();
    }

    if(index >= books.length) {
      return null;
    }

    return books[index];
  }

  @override
  Future<List<Book>> getBooks() async {
    final response = await http.get(
      Uri.parse("https://potterapi-fedeperin.vercel.app/en/books")
    );

    if(response.statusCode == 200) {
      final data = jsonDecode(response.body);

      books = data
        .map<Book>((json) => Book.fromJson(json)
      ).toList();

      return books;
    }

    return [];
  }

}