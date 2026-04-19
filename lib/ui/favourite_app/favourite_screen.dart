import 'package:bloc_app/bloc/favourite_app/favourite_bloc.dart';
import 'package:bloc_app/bloc/favourite_app/favourite_event.dart';
import 'package:bloc_app/bloc/favourite_app/favourite_state.dart';
import 'package:bloc_app/models/favourite_item_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FavouriteScreen extends StatefulWidget {
  const FavouriteScreen({super.key});

  @override
  State<FavouriteScreen> createState() => _FavouriteScreenState();
}

class _FavouriteScreenState extends State<FavouriteScreen> {

@override
  void initState() {
    super.initState();
    context.read<FavouriteBloc>().add(FetchFavouriteList());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Favourite App bar'),
        actions: [
          IconButton(onPressed: (){
            context.read<FavouriteBloc>().add(DeleteItem());
          }, icon: const Icon(Icons.delete))
        ],
      ),
      body: BlocBuilder<FavouriteBloc, FavouriteItemState>(
        builder: (context, state) {
          if (state.listStatus == ListStatus.loading) {
            return const Center(child: CircularProgressIndicator(
              color: Colors.white,
            ));
          }

          if (state.listStatus == ListStatus.failure) {
            return const Center(child: Text('Failure loading favourites'));
          }

          if (state.favoriteItemsList.isEmpty) {
            return const Center(child: Text('No favourites yet'));
          }

          return ListView.builder(
            itemCount: state.favoriteItemsList.length,
            itemBuilder: (context, index) {
              final item = state.favoriteItemsList[index];
              return ListTile(
                leading: Checkbox(value: 
                state.tempFavoriteItemsList.contains(item)?true:false, onChanged: (value){
                  if(value==true){
                    context.read<FavouriteBloc>().add(SelectItem(item));
                  }else{
                    context.read<FavouriteBloc>().add(UnSelectItem(item));
                  }
                }),
                title: Text(
                  item.value,
                  style: const TextStyle(color: Colors.white),
                ),
                trailing: IconButton(
                  icon:  Icon(item.isFavourite ? Icons.favorite : Icons.favorite_border,
                   color: item.isFavourite ? Colors.red : null),
                  onPressed: () { 
                    FavouriteItemModel favouriteItemModel=FavouriteItemModel(
                      id: item.id, value: item.value,
                      isFavourite: item.isFavourite?false:true,
                      isDeleting: item.isDeleting?false:true
                      );
                     // Handle delete action here
                    context.read<FavouriteBloc>().add(FavouriteItem(favouriteItemModel));
                  },
                )
              );
            },
          );
        },
      )
    );
  }
}