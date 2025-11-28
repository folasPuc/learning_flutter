import 'package:favorite_places/provider/places_list_provider.dart';
import 'package:favorite_places/screens/add_places_screen.dart';
import 'package:favorite_places/widget/place_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class PlacesScreen extends ConsumerWidget {
  const PlacesScreen({super.key});

  void _addNewPlace(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (ctx) => AddPlacesScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final placesList = ref.watch(placesListProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text('Your Places'),
        actions: [
          IconButton(
            onPressed: () {
              _addNewPlace(context);
            },
            icon: Icon(Icons.add),
          ),
        ],
      ),

      body: Padding(
        padding: EdgeInsetsGeometry.all(8.0),
        child: PlaceList(
          placeList: placesList,
        ),
      ),
    );
  }
}
