import 'package:flutter/material.dart';
import 'package:mvvm_life/view/book_view.dart';
import 'package:mvvm_life/viewmodels/book_viewmodel.dart';
import 'package:provider/provider.dart';


void main (){
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => BookViewModel()),
      ],
      child: MaterialApp(

        home: BookView(),
      ),
    );
  }
}