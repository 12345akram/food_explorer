import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_explorer/core/network/get_it_service.dart';
import 'package:food_explorer/core/utils/helpers.dart';
import 'package:food_explorer/features/auth/data/repos/auth_repo_impl.dart';
import 'package:food_explorer/features/auth/ui/cubit/signup_cubit/signup_cubit.dart';
import 'package:food_explorer/features/auth/ui/views/widgets/signup_view_body.dart';

class SignupView extends StatelessWidget {
  const SignupView({super.key});
  static const String routName = 'signup_view';
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SignupCubit(getIt.get<AuthRepoImpl>()),
      child: Scaffold(
        appBar: AppBar(),
        body: BlocConsumer<SignupCubit, SignupState>(
          listener: (context, state) {
            if (state is SignupFaliure) {
              customSnackBar(
                context,
                content: state.errorMessage,
                color: Colors.red,
              );
            }
            if (state is SignupSuccess) {
              customSnackBar(
                context,
                content: 'user created successfuly',
                color: Colors.green,
              );
            }
          },
          builder: (context, state) {
            return SignupViewBody();
          },
        ),
      ),
    );
  }
}
