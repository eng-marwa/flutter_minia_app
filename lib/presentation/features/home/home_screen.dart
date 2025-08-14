import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_minia_app/data/data_source/remote_data_source/remote_data_source_impl.dart';
import 'package:flutter_minia_app/domain/repository/repository.dart';
import 'package:flutter_minia_app/domain/use_cases/get_categories_use_case.dart';
import 'package:flutter_minia_app/presentation/features/home/cubit/category_cubit.dart';
import 'package:flutter_minia_app/presentation/features/home/widgets/categories_view.dart';
import 'package:flutter_minia_app/presentation/features/home/widgets/home_app_bar.dart';
import 'package:flutter_minia_app/presentation/features/home/widgets/search_view.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<CategoryCubit>(
      create: (context) => CategoryCubit(
        GetCategoriesUseCase(RepositoryImpl(RemoteDataSourceImpl())),
      )..getCategories(),
      child: Scaffold(
        appBar: HomeAppBar(),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [SearchView(), SizedBox(height: 16), CategoriesView()],
            ),
          ),
        ),
      ),
    );
  }
}
