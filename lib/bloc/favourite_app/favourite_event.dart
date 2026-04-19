import 'package:bloc_app/models/favourite_item_model.dart';
import 'package:equatable/equatable.dart';

class FavouriteEvent extends Equatable{
  const FavouriteEvent();


  @override
  List<Object?> get props=>[];
}

class FetchFavouriteList extends FavouriteEvent{}
class FavouriteItem extends FavouriteEvent{
  final FavouriteItemModel item;
  const FavouriteItem(this.item);
}
class SelectItem extends FavouriteEvent{
  final FavouriteItemModel item;
  const SelectItem(this.item);
}

class UnSelectItem extends FavouriteEvent{
  final FavouriteItemModel item;
  const UnSelectItem(this.item);
}

class DeleteItem extends FavouriteEvent{}