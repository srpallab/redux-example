import 'package:flutter/material.dart';

import 'person.dart';

@immutable
class PersonState {
  final bool isLoading;
  final Iterable<Person>? fetchedPersons;
  final Object? error;

  const PersonState({
    required this.isLoading,
    required this.fetchedPersons,
    required this.error,
  });

  const PersonState.empty()
    : isLoading = false,
      fetchedPersons = null,
      error = null;
}
