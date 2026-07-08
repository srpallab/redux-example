import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:redux/redux.dart';
import 'package:flutter_redux/flutter_redux.dart';

import 'actions/failed_to_fetch_people_action.dart';
import 'actions/load_people_action.dart';
import 'actions/successfully_fetched_people_action.dart';
import 'class/person.dart';
import 'class/person_state.dart';

// Reducer<Iterable<String>> itemsReducer = combineReducers<Iterable<String>>([
//   TypedReducer<Iterable<String>, AddItemAction>(addItemReducer).call,
//   TypedReducer<Iterable<String>, RemoveItemAction>(removeItemReducer).call,
// ]);

// ItemFilter itemFilterReducer(AppState oldState, AppAction actions) {
//   if (actions is ChangeFilterTypeAction) {
//     return actions.filter;
//   } else {
//     return oldState.filter;
//   }
// }

// AppState appStateReducer(AppState oldState, dynamic action) {
//   return AppState(
//     items: itemsReducer(oldState.items, action),
//     filter: itemFilterReducer(oldState, action),
//   );
// }

const apiUrl = "http://127.0.0.1:5500/api/people.json";

Future<Iterable<Person>> getPerson() => HttpClient()
    .getUrl(Uri.parse(apiUrl))
    .then((req) => req.close())
    .then((resp) => resp.transform(utf8.decoder).join())
    .then((str) => json.decode(str) as List<dynamic>)
    .then((list) => list.map((e) => Person.fromJson(e)));

PersonState reducer(PersonState oldState, action) {
  if (action is LoadPeopleAction) {
    return const PersonState(
      isLoading: true,
      fetchedPersons: null,
      error: null,
    );
  } else if (action is SuccessfullyFetchedPeopleAction) {
    return PersonState(
      isLoading: false,
      fetchedPersons: action.persons,
      error: null,
    );
  } else if (action is FailedToFetchPeopleAction) {
    return PersonState(
      isLoading: false,
      fetchedPersons: oldState.fetchedPersons,
      error: action.error,
    );
  }
  return oldState;
}

void loadPeopleMiddleware(
  Store<PersonState> store,
  action,
  NextDispatcher next,
) {
  if (action is LoadPeopleAction) {
    getPerson()
        .then((persons) {
          log(persons.toString());
          store.dispatch(SuccessfullyFetchedPeopleAction(persons: persons));
        })
        .catchError((e) {
          log(e);
          store.dispatch(FailedToFetchPeopleAction(error: e));
        });
  }
  next(action);
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    // final store = Store(
    //   appStateReducer,
    //   initialState: AppState(items: [], filter: ItemFilter.all),
    // );

    // final TextEditingController text = hooks.useTextEditingController();

    final store = Store(
      reducer,
      initialState: const PersonState.empty(),
      middleware: [loadPeopleMiddleware],
    );

    return Scaffold(
      appBar: AppBar(title: Text("Home Page")),

      body: StoreProvider(
        store: store,
        child: Column(
          children: [
            TextButton(
              onPressed: () {
                store.dispatch(LoadPeopleAction());
              },
              child: const Text('Load Persons'),
            ),

            StoreConnector<PersonState, bool>(
              converter: (store) => store.state.isLoading,
              builder: (context, isLoading) {
                if (isLoading) {
                  return const CircularProgressIndicator();
                } else {
                  return const SizedBox();
                }
              },
            ),

            StoreConnector<PersonState, Iterable<Person>?>(
              converter: (store) => store.state.fetchedPersons,
              builder: (context, people) {
                if (people == null) {
                  return const SizedBox();
                }
                return Expanded(
                  child: ListView.builder(
                    itemCount: people.length,
                    itemBuilder: (context, index) {
                      final person = people.elementAt(index);

                      log(person.toString());

                      return ListTile(
                        title: Text(person.name),
                        subtitle: Text('${person.age} years old'),
                      );
                    },
                  ),
                );
              },
            ),
          ],
        ),
      ),

      // body: StoreProvider(
      //   store: store,
      //   child: Column(
      //     children: [
      //       Row(
      //         children: [
      //           TextButton(
      //             onPressed: () {
      //               store.dispatch(ChangeFilterTypeAction(ItemFilter.all));
      //             },
      //             child: Text("ALL"),
      //           ),
      //           TextButton(
      //             onPressed: () {
      //               store.dispatch(
      //                 ChangeFilterTypeAction(ItemFilter.shortText),
      //               );
      //             },
      //             child: Text("Short Items"),
      //           ),
      //           TextButton(
      //             onPressed: () {
      //               store.dispatch(ChangeFilterTypeAction(ItemFilter.longText));
      //             },
      //             child: Text("Long Items"),
      //           ),
      //         ],
      //       ),
      //       TextField(controller: text),
      //       Row(
      //         children: [
      //           TextButton(
      //             onPressed: () {
      //               final value = text.text;
      //               store.dispatch(AddItemAction(value));
      //               text.clear();
      //             },
      //             child: Text("ADD"),
      //           ),
      //           TextButton(
      //             onPressed: () {
      //               final value = text.text;
      //               store.dispatch(RemoveItemAction(value));
      //               text.clear();
      //             },
      //             child: Text("REMOVE"),
      //           ),
      //         ],
      //       ),

      //       StoreConnector<AppState, Iterable<String>>(
      //         builder: (context, model) {
      //           return Expanded(
      //             child: ListView.builder(
      //               itemCount: model.length,
      //               itemBuilder: (context, index) {
      //                 final item = model.elementAt(index);
      //                 return ListTile(title: Text(item));
      //               },
      //             ),
      //           );
      //         },
      //         converter: (store) => store.state.filterdItems,
      //       ),
      //     ],
      //   ),
      // ),
    );
  }
}
