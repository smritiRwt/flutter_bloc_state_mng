import 'package:bloc_app/models/favourite_item_model.dart';
import 'package:equatable/equatable.dart';

enum ListStatus {loading, success, failure }

class FavouriteItemState extends Equatable{

  //state variables
  final List<FavouriteItemModel> favoriteItemsList;

  final List<FavouriteItemModel> tempFavoriteItemsList;
  final ListStatus listStatus;

  //constructor
  const FavouriteItemState({ this.favoriteItemsList=const [],
  this.tempFavoriteItemsList=const [],
  this.listStatus=ListStatus.loading
  }
  );

  //copy with method
  FavouriteItemState copyWith({List<FavouriteItemModel>? favoriteItemsList, List<FavouriteItemModel>? tempFavoriteItemsList, ListStatus? listStatus}){
    return FavouriteItemState(
      favoriteItemsList: favoriteItemsList ?? this.favoriteItemsList,
      tempFavoriteItemsList: tempFavoriteItemsList ?? this.tempFavoriteItemsList,
      listStatus: listStatus ?? this.listStatus
    );
  }

//props
  @override
  List<Object?> get props=>[favoriteItemsList, tempFavoriteItemsList, listStatus];
}