import 'package:exam_app_elevate/features/result/data/models/attempt_answer_model.dart';
import 'package:exam_app_elevate/features/result/data/models/attempt_question_model.dart';
import 'package:hive_ce/hive.dart';

class AttemptQuestionAdapter extends TypeAdapter<AttemptQuestionModel> {
  @override
  final int typeId = 2;

  @override
  AttemptQuestionModel read(BinaryReader reader) {
    return AttemptQuestionModel(
      id: reader.readString(),
      text: reader.readString(),
      isMultiple: reader.readBool(),
      answers: reader.readList().cast<AttemptAnswerModel>(),
      correctKeys: reader.readStringList(),
      selectedKeys: reader.readStringList(),
    );
  }

  @override
  void write(BinaryWriter writer, AttemptQuestionModel obj) {
    writer.writeString(obj.id);
    writer.writeString(obj.text);
    writer.writeBool(obj.isMultiple);
    writer.writeList(obj.answers);
    writer.writeStringList(obj.correctKeys);
    writer.writeStringList(obj.selectedKeys);
  }
}