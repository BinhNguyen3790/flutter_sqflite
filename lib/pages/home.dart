import 'package:flutter/material.dart';
import 'package:flutter_sqflite/models/task.dart';
import 'package:flutter_sqflite/services/database.dart';

class Home extends StatefulWidget {
const Home({ Key? key }) : super(key: key);

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {

  final DatabaseService _databaseService = DatabaseService.instance;

  String? _task = null;

  @override
  Widget build(BuildContext context){
    return Scaffold(
      floatingActionButton: _addTaskButton(),
      body: _tasksList(),
    );
  }

  Widget _addTaskButton() {
    return FloatingActionButton(
      backgroundColor: Colors.black,
      foregroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
      onPressed: (){
        showDialog(
          context: context, 
          builder: (_) => AlertDialog(
            title: const Text("Add Task"),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  onChanged: (value) => setState(() {
                    _task = value;
                  }),
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    hintText: "Subscribe...",
                  ),
                ),
                MaterialButton(
                  color: Theme.of(context).colorScheme.primary,
                  onPressed: (){
                    if(_task == null || _task == "") return;
                    _databaseService.addTask(_task!);
                    setState(() {
                      _task = null;
                    });
                    Navigator.pop(context);
                  },
                  child: const Text(
                    "Done",
                    style: TextStyle(
                      color: Colors.white
                    ),
                  )
                )
              ],
            ),
          )
        );
      },
      child: const Icon(
        Icons.add,
      ),
    );
  }

  Widget _tasksList() {
    return FutureBuilder(
      future: _databaseService.getTasks(), 
      builder: (context, snapshot){
        return ListView.builder(
          itemCount: snapshot.data?.length ?? 0,
          itemBuilder: (context, index) {
            Task task = snapshot.data![index];
            return ListTile(
              onLongPress: () {
                _databaseService.deleteTask(
                  task.id,
                );
                setState(() {
                  
                });
              },
              title: Text(
                task.content
              ),
              trailing: Checkbox(value: task.status == 1, onChanged: (value){
                _databaseService.updateTaskStatus(task.id, value == true ? 1 :0);
                setState(() {
                  
                });
              }),
            );
          }
        );
      }
    );
  }
}