@JS()
library;

import 'package:js/js.dart';

// @JS le dice a dart que este archivo va a usar funciones de JS globales, se usa con el nombre que este entre las comillas

// external le dice a dart que la implementacion esta fuera, en JS
@JS('saveMission')
external void saveMission(String id, String text);

@JS('getMissions')
external String getMissions();

@JS('deleteMission')
external void deleteMission(String id);

@JS('getMissionTimestamp')
external String getMissionTimestamp();

@JS('getBrowserInfo')
external String getBrowserInfo();

@JS('confirmDelete')
external bool confirmDelete(String missionText);

@JS('validateMission')
external String validateMission(String text);
