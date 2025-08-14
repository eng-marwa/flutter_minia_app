import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_minia_app/presentation/features/home/cubit/category_cubit.dart';
import 'package:flutter_minia_app/presentation/features/home/cubit/category_state.dart';
import 'package:flutter_minia_app/presentation/features/home/widgets/category_item_view.dart';
import 'package:flutter_minia_app/utils/extensions/context_extension.dart';

class CategoriesView extends StatelessWidget {
  const CategoriesView({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 100,
      child: BlocConsumer<CategoryCubit, CategoryState>(
        listenWhen: (previous, current) => current is Failure,
        listener: (context, state) {
          if (state is Failure) {
            context.showSnackBar(state.message);
          }
        },
        buildWhen: (previous, current) =>
            current is Loading || current is Success,
        builder: (context, state) {
          if (state is Loading) {
            return Center(child: CircularProgressIndicator());
          } else if (state is Success) {
            return ListView.builder(
              scrollDirection: Axis.horizontal,
              shrinkWrap: true,
              itemCount: state.categories.length,
              itemBuilder: (context, index) => CategoryItemView(category:state.categories[index]),
            );
          } else {
            return SizedBox();
          }
        },
      ),
    );
  }
}
