
import 'package:flutter/material.dart';
import 'package:hive_project/models/simple_model.dart';
import 'package:hive_project/services/db_helper.dart';

class HiveScreen extends StatefulWidget {
  const HiveScreen({super.key});

  @override
  State<HiveScreen> createState() => _HiveScreenState();
}

class _HiveScreenState extends State<HiveScreen> {
  final titleController = TextEditingController();
  final db = DbHelper();
  
  List<SimpleModel> list = [];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    load();
  }

  // load
  Future<void> load()async{
    List<SimpleModel> data = await db.read();
    setState(() {
      list = data;
    });
  }
  
  // add
  Future<void> add ()async{
     await db.add(SimpleModel(title: titleController.text));
     load();
  }

  // update
  Future<void> update(int index,SimpleModel note)async{
    await db.updateNote(index, note);
    load();
  }

  // delete
  Future<void> delete(int index)async{
    await db.deleteNote(index);
    load();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('HIve database'),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              TextFormField(
                controller: titleController,
                decoration: InputDecoration(
                  hintText: 'Enter title',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10)
                  )
                ),
              ),
              SizedBox(height: 10,),
              GestureDetector(
                onTap: (){
                  add();
                },
                child: Container(
                  width: double.infinity,
                  height: 40,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: Colors.orange
                  ),
                  child: Center(child: Text('Add')),
                ),
              ),
              SizedBox(height: 10,),
              Divider(),
              if (list.isEmpty) Text('No data found') else Expanded(
                    child: ListView.builder(
                      itemCount: list.length,
                        itemBuilder: (context,index){
                          return ListTile(
                            title: Text(list[index].title),
                            trailing: GestureDetector(
                              onTap: (){
                                delete(index);
                              },
                                child: Icon(Icons.delete_forever)),
                          );
                        }),
                  )
            ],


          ),
        ),
      ),
    );
  }
}
