
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:favorite_places/model/place_model.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'dart:io';

class PlacesListNotifier extends StateNotifier<List<PlaceModel>>{
  PlacesListNotifier() : super(const []);

  void addItem(String title, File image) {
    final newPlace = PlaceModel(title: title, image: image);
    state = [newPlace, ...state];
  }

}

final placesListProvider = StateNotifierProvider<PlacesListNotifier, List<PlaceModel>>((ref) {
  return PlacesListNotifier();
});