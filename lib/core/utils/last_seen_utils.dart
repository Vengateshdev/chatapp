import 'dart:math';

String getRandomLastSeen() {
  final random = Random();

  final options = [
    'Active now',
    '10 mins ago',
    '20 mins ago',
    '30 mins ago',
  ];

  return options[random.nextInt(options.length)];
}
