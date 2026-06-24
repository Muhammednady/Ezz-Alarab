  String detectLanguageLevelText(int value) {
    switch (value) {
      case 1:
        return 'Beginner';
      case 2:
        return 'Intermediate';
      case 3:
        return 'Advanced';
      case 4:
        return 'Fluent';
      case 5:
        return 'Native';
      default:
        return "Beginner";
    }
  }

  int detectLanguageLevel(String value) {
    switch (value) {
      case 'Beginner':
        return 1;
      case 'Intermediate':
        return 2;
      case 'Advanced':
        return 3;
      case 'Fluent':
        return 4;
      case 'Native':
        return 5;
      default:
        return 1;
    }
  }