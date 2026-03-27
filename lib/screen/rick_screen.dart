import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rickmorty01/cubit/rick_cubit.dart';
import 'package:rickmorty01/cubit/rick_state.dart';
import 'package:rickmorty01/data/model/rick_model.dart';
import 'package:rickmorty01/di/inject_module.dart';
import 'package:rickmorty01/screen/rick_detail_screen.dart';

class RickScreen extends StatefulWidget {
  const RickScreen({super.key});

  @override
  State<RickScreen> createState() => _RickScreenState();
}

class _RickScreenState extends State<RickScreen> {
  final cubit = getIt<RickCubit>();
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    cubit.getCharacters();

    _scrollController.addListener(() {
      if (_scrollController.position.pixels >=
          _scrollController.position.maxScrollExtent - 200) {
        cubit.getCharacters(loadMore: true);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Персонажи')),
      body: BlocBuilder<RickCubit, RickState>(
        bloc: cubit,
        builder: (context, state) {
          List<RickResults> list = [];
          bool isLoadingMore = false;

          if (state is SuccessWithPagination) {
            list = state.rickResults;
            isLoadingMore = state.hasMore;
          } else if (state is Success) {
            list = state.rickModel.results;
          } else if (state is Loading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is Error) {
            return Center(child: Text(state.error));
          }

          return ListView.separated(
            controller: _scrollController,
            padding: const EdgeInsets.all(12),
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemCount: list.length + (isLoadingMore ? 1 : 0),
            itemBuilder: (context, index) {
              if (index < list.length) {
                final item = list[index];
                return InkWell(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => RickDetailScreen(id: item.id),
                    ),
                  ),
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Image.network(
                            item.image,
                            width: 80,
                            height: 80,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) =>
                                const Icon(Icons.error),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Text(
                            item.name,
                            style: const TextStyle(
                                fontSize: 20, fontWeight: FontWeight.bold),
                          ),
                        ),
                        const Icon(Icons.arrow_forward_ios, size: 16),
                      ],
                    ),
                  ),
                );
              } else {
                return const SizedBox(
                  height: 50,
                  child: Center(child: CircularProgressIndicator()),
                );
              }
            },
          );
        },
      ),
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }
}