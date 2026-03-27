import 'package:rickmorty01/data/model/rick_model.dart';

sealed class RickState {}

final class RickInitial extends RickState {}

final class Loading extends RickState {}

final class Error extends RickState {
  final String error;

  Error(this.error);
}

final class Success extends RickState {
  final RickModel rickModel;

  Success(this.rickModel);
}

final class SuccessDetail extends RickState {
  final RickResults rickResults;

  SuccessDetail(this.rickResults);
}

final class LoadingMore extends RickState {
  final List<RickResults> oldData;
  LoadingMore(this.oldData);
}

final class SuccessWithPagination extends RickState {
  final List<RickResults> rickResults;
  final bool hasMore; 
  SuccessWithPagination(this.rickResults, {required this.hasMore});
}