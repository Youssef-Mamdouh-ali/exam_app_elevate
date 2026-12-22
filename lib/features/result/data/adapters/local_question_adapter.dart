import 'package:exam_app_elevate/features/result/data/models/local_answer_model.dart';
import 'package:exam_app_elevate/features/result/data/models/local_question_model.dart';
import 'package:hive_ce/hive.dart';

class LocalQuestionAdapter extends TypeAdapter<LocalQuestionModel> {
  @override
  final int typeId = 2;

  @override
  LocalQuestionModel read(BinaryReader reader) => LocalQuestionModel(
    id: reader.readString(),
    question: reader.readString(),
    answers: reader.readList().cast<LocalAnswerModel>(),
    type: reader.readString(),
    examDuration: reader.readInt(),
    correct: reader.readString(),
    selectedKeys: reader.readStringList(),
  );

  @override
  void write(BinaryWriter writer, LocalQuestionModel obj) {
    writer.writeString(obj.id);
    writer.writeString(obj.question);
    writer.writeList(obj.answers);
    writer.writeString(obj.type);
    writer.writeInt(obj.examDuration);
    writer.writeString(obj.correct);
    writer.writeStringList(obj.selectedKeys);
  }
}
