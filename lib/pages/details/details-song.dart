import 'package:apphimnario/model/detalle-model.dart';
import 'package:apphimnario/model/programa-model.dart';
import 'package:apphimnario/myprovider/DBProvider.dart';
import 'package:apphimnario/myprovider/myprovider.dart';
import 'package:apphimnario/pages/details/components/description.dart';
import 'package:apphimnario/pages/details/components/title.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_share/flutter_share.dart';
import 'package:apphimnario/constants.dart';
import 'package:provider/provider.dart';
import '../../model/song-model.dart';
import 'components/description.dart';
import 'components/title.dart';

class DetailsSong extends StatelessWidget {
  final SongModel song;
   DetailsSong(
      {Key? key, required this.song})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: buildAppBar(context),
        body: SingleChildScrollView(
          child: Column(
            children: <Widget>[
              Container(
                child: Column(
                  children: <Widget>[
                    TitleSong(song: song,),
                    DescriptionSong(song: song),
                  ],
                ),
              ),

            ],
          ),
        )
    );
  }
  final offset = ViewportOffset.zero();

  Future<void> share(TitleSong,  DescriptionSong, ) async {
    await FlutterShare.share(
        title: TitleSong,
        text: TitleSong+"\n \n"+ DescriptionSong+ "/""\n \n Descarga la aplicación: ",
        linkUrl: 'https://tidecs.com/',
        chooserTitle: 'Himnario Kichuwa');
  }
  AppBar buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: Theme.of(context).primaryColor,
      elevation: 0,
      leading: IconButton(
        icon: const Icon(
          Icons.arrow_back,
        ),
        onPressed: () => Navigator.pop(context),
      ),
      actions: <Widget>[
        /*
        IconButton(
          icon: const Icon(Icons.favorite_border),
          onPressed: () {
            showDialog<String>(
              context: context,
              builder: (BuildContext context) => AlertDialog(
                title: const Text('Planificar Programa'),
                content: SingleChildScrollView(
/*
FutureBuilder<List<ProgramaModel>>(
                    future: DBProvider.bd.getAllProgram(),
                builder: (BuildContext context,AsyncSnapshot<List<ProgramaModel>> snapshot) {
                  if (snapshot.hasData) {
                    List<ProgramaModel> modelList = snapshot.data!;
                    return ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: modelList.length,
                      itemBuilder: (context, index) => GestureDetector(
                        onTap: () {
                        },
                        child: Text(
                          modelList[index].name_programa,
                        ),
                      ),
                    );
                  }
                  return const Center(
                    child: CircularProgressIndicator(color: Colors.white,),
                  );
                },
              ),

 */
                child: ListBody(
                  children: const <Widget>[
                    Text('This is a demo alert dialog.'),
                    Text('Would you like to approve of this message?'),
                    Text('This is a demo alert dialog.'),


                    Text('Would you like to approve of this message?'),
                    Text('Would you like to approve of this message?'),
                    Text('Would you like to approve of this message?'),
                    Text('Would you like to approve of this message?'),
                    Text('Would you like to approve of this message?'),
                    Text('Would you like to approve of this message?'),
                    Text('Would you like to approve of this message?'),
                    Text('Would you like to approve of this message?'),
                    Text('Would you like to approve of this message?'),
                    Text('Would you like to approve of this message?'),
                    Text('Would you like to approve of this message?'),
                    Text('Would you like to approve of this message?'),
                    Text('Would you like to approve of this message?'),
                    Text('Would you like to approve of this message?'),
                    Text('Would you like to approve of this message?'),
                    Text('Would you like to approve of this message?'),
                    Text('Would you like to approve of this message?'),
                  ],
                ),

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
                      await DBProvider.bd.newDetalle(DetalleModel(
                          id_detalle: 0, id_programa: 1, id_song: song.idSong));
                      Provider.of<MyProvider>(context, listen: false).getProgramData();
                    },
                    child: const Text('Guardar'),
                  ),
                ],
              ),
            );
          },
        ),
        */
        IconButton(
            icon: const Icon(Icons.share),
            onPressed: () {
               share(song.titleSong, song.descriptionSong);
            }
        ),
        SizedBox(width: kDefaultPaddin / 2)
      ],
    );
  }
}
