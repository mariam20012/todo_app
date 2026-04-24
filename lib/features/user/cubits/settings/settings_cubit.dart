import 'dart:ui';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:todo_app/features/user/cubits/settings/settings_states.dart';

import '../../../../core/cache/cache_helper.dart';
import '../../../../core/cache/cache_keys.dart';

class SettingsCubit extends Cubit<SettingsState> {
  SettingsCubit() : super(SettingsInitial());

  static SettingsCubit get(context) => BlocProvider.of(context);


  String currentLang = CacheHelper.getValue(CacheKeys.lang) ?? 'en';

  void changeLanguage(String langCode) {
    currentLang = langCode;
    Get.updateLocale(Locale(langCode));
    CacheHelper.setValue( CacheKeys.lang, langCode);
    emit(ChangeLocaleState(langCode: langCode));
  }
}