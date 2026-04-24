enum DoubleType {
  one('Double 1'),
  two('Double 2'),
  three('Double 3'),
  four('Double 4'),
  five('Double 5'),
  six('Double 6'),
  seven('Double 7'),
  eight('Double 8'),
  nine('Double 9'),
  ten('Double 10'),
  eleven('Double 11'),
  twelve('Double 12'),
  thirteen('Double 13'),
  fourteen('Double 14'),
  fifteen('Double 15'),
  sixteen('Double 16'),
  seventeen('Double 17'),
  eighteen('Double 18'),
  nineteen('Double 19'),
  twenty('Double 20'),
  bullseye('Bullseye');

  final String name;

  const DoubleType(this.name);
}

extension DoubleTypeExtension on DoubleType {
  String get asString {
    if (this == DoubleType.bullseye) {
      return 'Bullseye';
    }
    final index = DoubleType.values.indexOf(this) + 1;
    return 'Double $index';
  }
}
