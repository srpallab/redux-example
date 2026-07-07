import '../extensions.dart';
import '../actions/remove_item_action.dart';

Iterable<String> removeItemReducer(
  Iterable<String> previousItems,
  RemoveItemAction action,
) => previousItems - action.item;
