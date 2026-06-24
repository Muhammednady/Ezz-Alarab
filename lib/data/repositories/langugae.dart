import 'package:ezzalarab/data/models/langauge.dart';
import 'package:ezzalarab/data/providers/language.dart';
import 'package:rename/platform_file_editors/abs_platform_file_editor.dart';

class LangugeRepository {
  final LangugeProvider langugaeProvider;

  LangugeRepository({required this.langugaeProvider});

  Future<LanguageModel> changeLangugae({required String langCode}) async {
    try {
      final result = await langugaeProvider.changeLanguage(langCode);
      return LanguageModel.fromJson(result);
    } catch (e) {
      logger.e("=============LangugaeModel=====================");
      logger.e(e.toString());
      throw e;
    }
  }

}