import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:dartz/dartz.dart';
import 'package:rickmorty01/core/error/failure.dart';
import 'package:rickmorty01/cubit/rick_state.dart';
import 'package:rickmorty01/data/model/rick_model.dart';
import 'package:rickmorty01/domain/repos1/rick_repository%20.dart';

@Injectable()
class RickCubit extends Cubit<RickState> {
  final RickRepository repository;

  RickCubit(this.repository) : super(RickInitial());

  List<RickResults> allCharacters = []; 
  String? nextPage; 
  bool isLoadingMore = false;

  Future<void> getCharacters({bool loadMore = false}) async {
    if (loadMore) {
      if (nextPage == null || isLoadingMore) return; 
      isLoadingMore = true;
      emit(LoadingMore(allCharacters)); 
    } else {
      emit(Loading());
    }

    final Either<Failure, RickModel> either =
        await repository.getCharacters(url: loadMore ? nextPage : null);

    either.fold(
      (failure) {
        emit(Error(failure.message));
        isLoadingMore = false;
      },
      (response) {
        nextPage = response.info.next;
        if (loadMore) {
          allCharacters.addAll(response.results); 
        } else {
          allCharacters = response.results;
        }
        emit(SuccessWithPagination(allCharacters, hasMore: nextPage != null));
        isLoadingMore = false;
      },
    );
  }

  Future<void> getCharacterDetail(int id) async {
    emit(Loading());
    final Either<Failure, RickResults> either = await repository.getCharacterDetail(id);

    either.fold(
      (failure) => emit(Error(failure.message)),
      (response) => emit(SuccessDetail(response)),
    );
  }
}