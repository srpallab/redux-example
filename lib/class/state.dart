import 'package:flutter/material.dart';
import '../enums.dart';

@immutable
class AppState {
  final Iterable<String> items;
  final ItemFilter filter;

  const AppState({required this.items, required this.filter});

  Iterable<String> get filterdItems {
    switch (filter) {
      case ItemFilter.all:
        return items;
      case ItemFilter.longText:
        return items.where((e) => e.length >= 10);
      case ItemFilter.shortText:
        return items.where((e) => e.length <= 3);
    }
  }
}
