import 'package:favorite_places/data/dummy_place.dart';
import 'package:favorite_places/model/place_model.dart';
import 'package:favorite_places/provider/places_list_provider.dart';
import 'package:favorite_places/screens/places_details_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

class PlaceList extends StatelessWidget {
  const PlaceList({
    super.key,
    required this.placeList,
  });

  final List<PlaceModel>placeList;

  @override
  Widget build(BuildContext context) {

    if (placeList.isEmpty) {
      return Center(
        child: Text(
          'No places added yet',
          style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                color: Theme.of(context).colorScheme.onBackground,
              ),
        ),
      );
    }

    return ListView.builder(
      itemCount: placeList.length,
      itemBuilder: (ctx, index) => ListTile(
        leading: CircleAvatar(
          radius: 26,
          backgroundImage: FileImage(placeList[index].image),
        ),
        title: Text(
          placeList[index].title,
          style: Theme.of(context).textTheme.titleMedium!.copyWith(
                color: Theme.of(context).colorScheme.onBackground,
              ),
        ),
        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (ctx) => PlacesDetailsScreen(place: placeList[index]),
            ),
          );
        },
      ),
    );
  }
}
