import 'package:flutter/material.dart';

import '../class/person.dart';
import 'app_action.dart';

@immutable
class SuccessfullyFetchedPeopleAction extends AppAction {
  final Iterable<Person> persons;

  const SuccessfullyFetchedPeopleAction({required this.persons});
}
