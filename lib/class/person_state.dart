import 'package:flutter/material.dart';

import 'person.dart';

@immutable
class PersonState {
  final bool isLoading;
  final Iterable<Person>? fetchedPersons;
  final Object? error;

  Iterable<Person>? get sortedFetchedPersons =>
      fetchedPersons?.toList()
        ?..sort((p1, p2) => int.parse(p1.id).compareTo(int.parse(p2.id)));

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
