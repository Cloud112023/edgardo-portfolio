import 'package:flutter/material.dart';
import 'widget/expense_ui.dart';

void main() {
  runApp(
    MaterialApp(
      theme: ThemeData().copyWith(
        scaffoldBackgroundColor: const Color.fromARGB(210, 27, 3, 133),
      ),
      home: ExpenseUI(),
    ),
  );
}
