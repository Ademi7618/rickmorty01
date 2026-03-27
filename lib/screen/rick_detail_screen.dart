import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rickmorty01/cubit/rick_cubit.dart';
import 'package:rickmorty01/cubit/rick_state.dart';
import 'package:rickmorty01/data/model/rick_model.dart';
import 'package:rickmorty01/di/inject_module.dart';

class RickDetailScreen extends StatefulWidget {
  final int id;
  const RickDetailScreen({super.key, required this.id});

  @override
  State<StatefulWidget> createState() => _RickDetailScreenState();
}

class _RickDetailScreenState extends State<RickDetailScreen> {
  late RickCubit cubit;

  @override
  void initState() {
    super.initState();
    cubit = getIt<RickCubit>()..getCharacterDetail(widget.id);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<RickCubit, RickState>(
        bloc: cubit,
        builder: (context, state) {
          if (state is SuccessDetail) {
            final RickResults item = state.rickResults;
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    item.name,
                    style: const TextStyle(fontSize: 40),
                    textAlign: TextAlign.center,
                  ),
                  Image.network(item.image),
                  Text(
                    item.gender,
                    style: const TextStyle(fontSize: 40),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            );
          }
          return const Center(
            child: CircularProgressIndicator(),
          );
        },
      ),
    );
  }
}