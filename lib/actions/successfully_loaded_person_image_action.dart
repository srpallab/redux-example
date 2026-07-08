import 'dart:typed_data';

import 'package:flutter/material.dart';

import 'app_action.dart';

@immutable
class SuccessfullyLoadedPersonImageAction extends AppAction {
  final String personId;
  final Uint8List imageData;

  const SuccessfullyLoadedPersonImageAction({
    required this.personId,
    required this.imageData,
  });
}
