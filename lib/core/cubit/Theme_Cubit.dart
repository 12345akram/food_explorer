import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_explorer/core/network/shared_preferences_singleton.dart';


class ThemeCubit extends Cubit<bool> {
  ThemeCubit() : super(false) {
    loadTheme();
  }

  void loadTheme() {
    final value = Prefs.getBool('isDark');
    emit(value);
  }

  void toggleTheme() async {
    final newValue = !state;
    await Prefs.setBool('isDark', newValue);
    emit(newValue);
  }
}
