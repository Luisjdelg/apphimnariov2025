import 'package:apphimnario/data/dataBase.dart';
import 'package:apphimnario/myprovider/DBProvider.dart';
import 'package:apphimnario/myprovider/myprovider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:apphimnario/constants.dart';

import '../../model/programa-model.dart';

class MyPlanPage extends StatefulWidget {
  const MyPlanPage({Key? key}) : super(key: key);
  @override
  State<MyPlanPage> createState() => _MyPlanPageState();
}

class _MyPlanPageState extends State<MyPlanPage> {
  final DbManager dbManager = new DbManager();
  final myController = TextEditingController();

  @override
  void initState() {
    super.initState();
    Provider.of<MyProvider>(context, listen: false).getProgramData();
  }
  int selectedIndex = 0;
// crea un widget del tipo scaffol

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("programa dia del madre"),
        actions: [
          Container(
            padding: const EdgeInsets.symmetric(
                horizontal: kDefaultPaddin, vertical: kDefaultPaddin ),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                side: BorderSide(color: Colors.white),
              ),
              onPressed: () {
                showDialog<String>(
                  context: context,
                  builder: (BuildContext context) => AlertDialog(
                    title: const Text('Planificar Programa'),
                    content: TextFormField(
                      decoration: const InputDecoration(
                        border: UnderlineInputBorder(),
                        labelText: 'Ingrese el nombre del programa',
                      ),
                      controller: myController,

                    ),
                    actions: <Widget>[
                      TextButton(
                        onPressed: () => Navigator.pop(context, 'Cancel'),
                        child: const Text('Cancelar'),
                      ),
                      TextButton(
                        onPressed: ()
                        async {
                          print("clic en guardar");
                          Navigator.pop(context, 'OK');
                          await DBProvider.bd.newPrograma(ProgramaModel(
                            id_programa: 1,
                            name_programa: myController.text,
                          ));
                          Provider.of<MyProvider>(context, listen: false).getProgramData();
                          myController.text="";
                        },
                        child: const Text('Guardar'),
                      ),
                    ],
                  ),
                );
              },
              child: Text("Nuevo"),
            ),
          ),
        ],

      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Consumer<MyProvider>(
            builder: (context, value, child) {
              if (value.programaModel.isNotEmpty) { // si el value no viene vacio
                return Expanded(
                    child: ListView.builder(
                      //shrinkWrap: true,
                      itemCount: value.programaModel.length,
                      itemBuilder: (context, item) {
                        return Dismissible(
                            key: UniqueKey(),
                            background: Container(color: Colors.red),
                            onDismissed: (direction) {
                              DBProvider.bd.deleteProgram(value.programaModel[item].id_programa);
                            },
                            child: Card(
                              child: ListTile(
                                onTap: () {
                                },
                                leading: Icon(Icons.list_alt),
                                title: Text(value.programaModel[item].name_programa),
                                subtitle: Text(value.programaModel[item].id_programa.toString()),

                                trailing: Icon(Icons.arrow_forward_ios),
                              ),
                            )
                        );
                      },
                    ));
              }
              return const Center(
                child: CircularProgressIndicator(),
              );
            },
          ),
        ],
      ),
    );

  }

}



