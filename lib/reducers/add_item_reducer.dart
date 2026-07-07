import '../actions/add_item_action.dart';
import '../extensions.dart';

Iterable<String> addItemReducer(
  Iterable<String> previousItems,
  AddItemAction action,
) => previousItems + action.item;
