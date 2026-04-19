import 'package:bloc_app/bloc/favourite_app/favourite_event.dart';
import 'package:bloc_app/bloc/favourite_app/favourite_state.dart';
import 'package:bloc_app/models/favourite_item_model.dart';
import 'package:bloc_app/repository/favourite_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FavouriteBloc extends Bloc<FavouriteEvent,FavouriteItemState>{
  List<FavouriteItemModel> favouriteList=[];
  List<FavouriteItemModel> tempFavouriteList=[];

  FavouriteRepository? favouriteRepository;

  FavouriteBloc(this.favouriteRepository):super(const FavouriteItemState()){
    on<FetchFavouriteList>(_fetchList);
    on<FavouriteItem>(_addfavouriteItem);
    on<SelectItem>(_selectItem);
    on<UnSelectItem>(_unSelectItem);
    on<DeleteItem>(_deleteItem);
  }

  void _fetchList(FetchFavouriteList event, Emitter emit)async{
    favouriteList= await favouriteRepository!.fetchItem();
    emit(state.copyWith(favoriteItemsList: List.from(favouriteList),listStatus: ListStatus.success));
  }

  void _addfavouriteItem(FavouriteItem event, Emitter emit)async{
    final index=favouriteList.indexWhere((item)=>item.id==event.item.id);
    if(event.item.isFavourite){
      if(tempFavouriteList.contains(favouriteList[index])){
        tempFavouriteList.removeWhere((item)=>item.id==event.item.id);
        tempFavouriteList.add(event.item);
      }
    }else{
if(tempFavouriteList.contains(favouriteList[index])){
        tempFavouriteList.removeWhere((item)=>item.id==event.item.id);
        tempFavouriteList.add(event.item);
      }    }
    
    favouriteList[index]=event.item;
    emit(state.copyWith(favoriteItemsList: List.from(favouriteList), tempFavoriteItemsList: List.from(tempFavouriteList)));
    
  }

  void _selectItem(SelectItem event, Emitter emit)async{
    tempFavouriteList.add(event.item);
    emit(state.copyWith(tempFavoriteItemsList: List.from(tempFavouriteList)));
  }

  void _unSelectItem(UnSelectItem event, Emitter emit)async{
    tempFavouriteList.removeWhere((item)=>item.id==event.item.id);
    emit(state.copyWith(tempFavoriteItemsList: List.from(tempFavouriteList)));
  }

  void _deleteItem(DeleteItem event, Emitter emit)async{
    favouriteList.removeWhere((item)=>tempFavouriteList.contains(item));
    tempFavouriteList.clear();
    emit(state.copyWith(favoriteItemsList: List.from(favouriteList), tempFavoriteItemsList: List.from(tempFavouriteList)));
  }
}