import 'package:flutter/material.dart';
import 'quote.dart';
import 'quoteCard.dart';

void main() {
  runApp(MaterialApp(
    home: QuotesList(),
  ));
}

class QuotesList extends StatefulWidget {
  const QuotesList({super.key});

  @override
  State<QuotesList> createState() => _QuotesListState();
}

class _QuotesListState extends State<QuotesList> {

  List<Quote> quotes = [
    Quote(author: "Walt Disney",text: "The best way to get started is to quit talking and begin doing."),
    Quote(author: "Will Rogers",text: "Don’t let yesterday take up too much of today."),
    Quote(author: "Vince Lombardi",text: "It’s not whether you get knocked down, it’s whether you get up."),
    Quote(author: "Steve Jobs",text: "If you are working on something exciting, it will keep you motivated."),
    Quote(author: "Bo Bennett",text: "Success is not in what you have, but who you are."),
    Quote(author: "C.S. Lewis",text: "Hardships often prepare ordinary people for an extraordinary destiny."),
    Quote(author: "Theodore Roosevelt",text: "Believe you can and you’re halfway there."),
    Quote(author: "William James",text: "Act as if what you do makes a difference. It does."),
    Quote(author: "Steve Jobs",text: "Your time is limited, so don’t waste it living someone else’s life."),
    Quote(author: "Theodore Roosevelt",text: "Do what you can, with what you have, where you are.")
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        title: Text(
          'Inspirational Quotes',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.redAccent,
        centerTitle: true,
      ),
      body: ListView(
        children: quotes.map((quote) => QuoteCard(
          quote: quote,
          delete: () {
              setState(() {
                quotes.remove(quote);
              });
          }
        )).toList(),
      )
    );
  }
}



