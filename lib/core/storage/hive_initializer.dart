import 'package:hive_ce_flutter/hive_ce_flutter.dart';

import '../../features/result/data/adapters/local_answer_adapter.dart';
import '../../features/result/data/adapters/local_exam_adapter.dart';
import '../../features/result/data/adapters/local_question_adapter.dart';
import '../../features/result/data/models/local_exam_model.dart';
import '../constants/app_strings/app_keys.dart';

Future<void> initHive() async {
  await Hive.initFlutter();
  _registerAdapters();
  await _openBoxes();
}

void _registerAdapters() {
  Hive.registerAdapter(LocalAnswerAdapter());
  Hive.registerAdapter(LocalQuestionAdapter());
  Hive.registerAdapter(LocalExamAdapter());
}

Future<void> _openBoxes() async {
  await Hive.openBox<LocalExamModel>(AppKeys.attemptsBox);
}
