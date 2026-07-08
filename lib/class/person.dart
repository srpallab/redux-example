import 'package:flutter/material.dart';

@immutable
class Person {
  final String name;
  final int age;

  const Person({required this.name, required this.age});

  Person.fromJson(Map<String, dynamic> json)
    : name = json['name'],
      age = json['age'];

  @override
  String toString() => 'Person ($name, $age yesrs old)';
}
