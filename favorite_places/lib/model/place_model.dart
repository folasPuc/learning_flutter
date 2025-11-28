import 'package:uuid/uuid.dart';
import 'dart:io';
final uuid = Uuid();

class PlaceModel {
  PlaceModel({required this.title, required this.image}) : id = uuid.v4();

  final String id;
  final String title;
  final File image;
}