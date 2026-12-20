import 'package:exam_app_elevate/features/result/data/models/attempt_question_model.dart';
import 'package:exam_app_elevate/features/result/data/models/exam_attempt_model.dart';
import 'package:hive_ce/hive.dart';

class ExamAttemptAdapter extends TypeAdapter<ExamAttemptModel> {
  @override
  final int typeId = 3;

  @override
  ExamAttemptModel read(BinaryReader reader) {
    return ExamAttemptModel(
      id: reader.readString(),
      examId: reader.readString(),
      examTitle: reader.readString(),
      subjectName: reader.readString(),
      durationMinutes: reader.readInt(),
      timeTakenMinutes: reader.readInt(),
      correctCount: reader.readInt(),
      wrongCount: reader.readInt(),
      finishedAt: DateTime.fromMillisecondsSinceEpoch(reader.readInt()),
      questions: reader.readList().cast<AttemptQuestionModel>(),
    );
  }

  @override
  void write(BinaryWriter writer, ExamAttemptModel obj) {
    writer.writeString(obj.id);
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