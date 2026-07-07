import 'package:flutter/material.dart';
import 'enums.dart';
import 'actions/app_action.dart';

@immutable
class ChangeFilterTypeAction extends AppAction {
  final ItemFilter filter;

  const ChangeFilterTypeAction(this.filter);
}
