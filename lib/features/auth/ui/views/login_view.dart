import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_explorer/core/network/get_it_service.dart';
import 'package:food_explorer/core/utils/helpers.dart';
import 'package:food_explorer/features/auth/data/repos/auth_repo_impl.dart';
import 'package:food_explorer/features/auth/ui/cubit/login_cubit/login_cubit.dart';
import 'package:food_explorer/features/auth/ui/views/widgets/login_view_body.dart';
import 'package:food_explorer/features/home/ui/home_screen.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});
  static const String routName = 'login_view';
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => LoginCubit(getIt.get<AuthRepoImpl>()),
      child: Scaffold(
        appBar: AppBar(),
        body: BlocConsumer<LoginCubit, LoginState>(
          listener: (context, state) {
            if (state is LoginFailure) {
              customSnackBar(
                context,
                content: state.errorMessage,
                color: Colors.red,
              );
            }
            if (state is LoginSuccess) {
              customSnackBar(
                context,
                content: 'user logged in successfuly',
                color: Color.fromARGB(255, 92, 173, 54),
              );
              Navigator.pushNamedAndRemoveUntil(
                context,
                HomeScreen.routName,
                (route) => false,
              );
            }
          },
          builder: (context, state) {
            return LoginViewBody();
          },
        ),
      ),
    );
  }
}
