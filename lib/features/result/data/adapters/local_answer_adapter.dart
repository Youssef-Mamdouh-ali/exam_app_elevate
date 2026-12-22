import 'package:exam_app_elevate/features/result/data/models/local_answer_model.dart';
import 'package:hive_ce/hive.dart';

class LocalAnswerAdapter extends TypeAdapter<LocalAnswerModel> {
  @override
  final int typeId = 1;

  @override
  LocalAnswerModel read(BinaryReader reader) =>
      LocalAnswerModel(key: reader.readString(), answer: reader.readString());

  @override
  void write(BinaryWriter writer, LocalAnswerModel obj) {
    writer.writeString(obj.key);
    writer.writeString(obj.answer);
  }
}
