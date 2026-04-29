import 'package:file_picker/file_picker.dart';
import 'package:csv/csv.dart';

void main() async {
  await FilePicker.platform.pickFiles();
  const CsvToListConverter().convert('a');
}
