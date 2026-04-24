abstract class SettingsState {}

class SettingsInitial extends SettingsState {}

class ChangeLocaleState extends SettingsState {
  final String langCode;
  ChangeLocaleState({required this.langCode});
}