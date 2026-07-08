import 'dart:typed_data';

import 'package:flutter/material.dart';

@immutable
class Person {
  final String id;
  final String name;
  final int age;
  final String imageIrl;
  final Uint8List? imageData;
  final bool isLoading;

  const Person({
    required this.name,
    required this.age,
    required this.id,
    required this.imageIrl,
    required this.isLoading,
    required this.imageData,
  });

  Person copyWith(bool? isLoading, Uint8List? imageData) => Person(
    id: id,
    name: name,
    age: age,
    imageIrl: imageIrl,
    isLoading: isLoading ?? this.isLoading,
    imageData: imageData ?? this.imageData,
  );

  Person.fromJson(Map<String, dynamic> json)
    : id = json['id'] as String,
      name = json['name'] as String,
      age = json['age'] as int,
      imageIrl = json['image_url'] as String,
      imageData = null,
      isLoading = false;

  @override
  String toString() => 'Person (id = $id, $name, $age yesrs old)';
}
