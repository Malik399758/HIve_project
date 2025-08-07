
import 'package:hive_flutter/hive_flutter.dart';
part 'simple_model.g.dart';

@HiveType(typeId : 0)
class SimpleModel extends HiveObject{
  @HiveField(0)
  String title;

  SimpleModel({required this.title});
}