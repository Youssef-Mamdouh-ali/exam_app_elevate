import 'package:exam_app_elevate/features/result/data/models/local_exam_model.dart';
import 'package:exam_app_elevate/features/result/data/models/local_question_model.dart';
import 'package:hive_ce/hive.dart';

class LocalExamAdapter extends TypeAdapter<LocalExamModel> {
  @override
  final int typeId = 3;

  @override
  LocalExamModel read(BinaryReader reader) => LocalExamModel(
    examId: reader.readString(),
    examTitle: reader.readString(),
    subjectName: reader.readString(),
    durationMinutes: reader.readInt(),
    timeTakenMinutes: reader.readInt(),
    correctCount: reader.readInt(),
    wrongCount: reader.readInt(),
    finishedAt: DateTime.fromMillisecondsSinceEpoch(reader.readInt()),
    questions: reader.readList().cast<LocalQuestionModel>(),
  );

  @override
  void write(BinaryWriter writer, LocalExamModel obj) {
    writer.writeString(obj.examId);
    writer.writeString(obj.examTitle);
    writer.writeString(obj.subjectName);
    writer.writeInt(obj.durationMinutes);
    writer.writeInt(obj.timeTakenMinutes);
    writer.writeInt(obj.correctCount);
    writer.writeInt(obj.wrongCount);
    writer.writeInt(obj.finishedAt.millisecondsSinceEpoch);
    writer.writeList(obj.questions);
  }
}
