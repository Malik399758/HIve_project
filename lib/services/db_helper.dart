
import 'package:hive/hive.dart';
import 'package:hive_project/models/simple_model.dart';

class DbHelper{

  // box name
  final String boxName = 'notesBox';
  static Box<SimpleModel>? _box;


  // open box
  Future<Box<SimpleModel>> openBox() async {
    if (_box == null || !_box!.isOpen) {
      _box = await Hive.openBox<SimpleModel>(boxName);
    }
    return _box!;
  }


  // add

 Future<void> add(SimpleModel simpleModel)async{
    final box = await openBox();
    await box.add(simpleModel);
 }

 // read

 Future<List<SimpleModel>> read()async{
    final box = await openBox();
    return box.values.toList();
 }


  Future<void> updateNote(int index, SimpleModel note) async {
    final box = await openBox();
    await box.putAt(index, note);
  }


  Future<void> deleteNote(int index) async {
    final box = await openBox();
    await box.deleteAt(index);
  }
}