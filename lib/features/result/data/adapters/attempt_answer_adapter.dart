import 'package:exam_app_elevate/features/result/data/models/attempt_answer_model.dart';
import 'package:hive_ce/hive.dart';

class AttemptAnswerAdapter extends TypeAdapter<AttemptAnswerModel> {
  @override
  final int typeId = 1;

  @override
  AttemptAnswerModel read(BinaryReader reader) {
    return AttemptAnswerModel(
      key: reader.readString(),
      text: reader.readString(),
    );
  }

  @override
  void write(BinaryWriter writer, AttemptAnswerModel obj) {
    writer.writeString(obj.key);
    writer.writeString(obj.text);
  }
}