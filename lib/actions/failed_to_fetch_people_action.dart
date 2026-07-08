import 'package:flutter/material.dart';

import 'app_action.dart';

@immutable
class FailedToFetchPeopleAction extends AppAction {
  final Object error;

  const FailedToFetchPeopleAction({required this.error});
}
