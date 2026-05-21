import 'package:responsi/models/book.dart';

abstract interface class BookRepository {
  Future<List<Book>> getBooks();

  Future<Book?> getBooksByIndex(int index);
}