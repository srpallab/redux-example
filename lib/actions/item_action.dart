import 'package:flutter/material.dart';

import 'app_action.dart';

@immutable
abstract class ItemAction extends AppAction {
  final String item;
  const ItemAction(this.item);
}
