import 'package:equatable/equatable.dart';

abstract class LanguageEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoadLanguage extends LanguageEvent {}

class ChangeLanguage extends LanguageEvent {
  final String langCode;
  final bool save;
  ChangeLanguage(this.langCode, {this.save = true});

  @override
  List<Object?> get props => [langCode, save];
}