import 'package:flutter/material.dart';
import 'package:redux/redux.dart';
import 'package:flutter_redux/flutter_redux.dart';
import 'package:flutter_hooks/flutter_hooks.dart' as hooks;

import 'actions/add_item_action.dart';
import 'change_filter_type_action.dart';
import 'class/state.dart';
import 'actions/remove_item_action.dart';
import 'actions/app_action.dart';
import 'enums.dart';
import 'reducers/add_item_reducer.dart';
import 'reducers/remove_item_reducer.dart';

Reducer<Iterable<String>> itemsReducer = combineReducers<Iterable<String>>([
  TypedReducer<Iterable<String>, AddItemAction>(addItemReducer).call,
  TypedReducer<Iterable<String>, RemoveItemAction>(removeItemReducer).call,
]);

ItemFilter itemFilterReducer(AppState oldState, AppAction actions) {
  if (actions is ChangeFilterTypeAction) {
    return actions.filter;
  } else {
    return oldState.filter;
  }
}

AppState appStateReducer(AppState oldState, dynamic action) {
  return AppState(
    items: itemsReducer(oldState.items, action),
    filter: itemFilterReducer(oldState, action),
  );
}

class HomePage extends hooks.HookWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final store = Store(
      appStateReducer,
      initialState: AppState(items: [], filter: ItemFilter.all),
    );

    final TextEditingController text = hooks.useTextEditingController();

    return Scaffold(
      appBar: AppBar(title: Text("Home Page")),
      body: StoreProvider(
        store: store,
        child: Column(
          children: [
            Row(
              children: [
                TextButton(
                  onPressed: () {
                    store.dispatch(ChangeFilterTypeAction(ItemFilter.all));
                  },
                  child: Text("ALL"),
                ),
                TextButton(
                  onPressed: () {
                    store.dispatch(
                      ChangeFilterTypeAction(ItemFilter.shortText),
                    );
                  },
                  child: Text("Short Items"),
                ),
                TextButton(
                  onPressed: () {
                    store.dispatch(ChangeFilterTypeAction(ItemFilter.longText));
                  },
                  child: Text("Long Items"),
                ),
              ],
            ),
            TextField(controller: text),
            Row(
              children: [
                TextButton(
                  onPressed: () {
                    final value = text.text;
                    store.dispatch(AddItemAction(value));
                    text.clear();
                  },
                  child: Text("ADD"),
                ),
                TextButton(
                  onPressed: () {
                    final value = text.text;
                    store.dispatch(RemoveItemAction(value));
                    text.clear();
                  },
                  child: Text("REMOVE"),
                ),
              ],
            ),

            StoreConnector<AppState, Iterable<String>>(
              builder: (context, model) {
                return Expanded(
                  child: ListView.builder(
                    itemCount: model.length,
                    itemBuilder: (context, index) {
                      final item = model.elementAt(index);
                      return ListTile(title: Text(item));
                    },
                  ),
                );
              },
              converter: (store) => store.state.filterdItems,
            ),
          ],
        ),
      ),
    );
  }
}
