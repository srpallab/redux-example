import 'package:flutter/material.dart';

import 'app_action.dart';

@immutable
class LoadPersonImageAction extends AppAction {
  final String personId;
  const LoadPersonImageAction({required this.personId});
}
