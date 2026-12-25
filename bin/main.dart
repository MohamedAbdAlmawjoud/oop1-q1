import 'package:oop_assignment/bank_account.dart';
import 'package:oop_assignment/holiday.dart';
import 'package:oop_assignment/movie.dart';

void main() {
  print('--- BankAccount ---');
  final first = BankAccount('A001', 1000);
  final second = BankAccount.empty();

  print('First balance: ${first.balance}');
  print('Second balance: ${second.balance}');

  first.deposit(500);
  print('After deposit 500: ${first.balance}');

  print('Withdraw 300: ${first.withdraw(300)}, balance: ${first.balance}');
  print('Withdraw 5000: ${first.withdraw(5000)}, balance: ${first.balance}');

  print('\n--- Holiday ---');
  final independenceDay = Holiday('Independence Day', 4, 'July');
  final revolutionDay = Holiday('Revolution Day', 23, 'July');
  final christmas = Holiday('Christmas', 25, 'December');

  print('Same month (July, July): '
      '${Holiday.inSameMonth(independenceDay, revolutionDay)}');
  print('Same month (July, December): '
      '${Holiday.inSameMonth(independenceDay, christmas)}');

  final holidays = [independenceDay, revolutionDay, christmas];
  print('Average day: ${Holiday.avgDate(holidays).toStringAsFixed(2)}');

  print('\n--- Movie ---');
  final movies = [
    Movie('Casino Royale', 'Eon Productions', 'PG13'),
    Movie('Toy Story', 'Pixar'),
    Movie('Joker', 'Warner Bros', 'R'),
  ];

  for (final movie in Movie.getPG(movies)) {
    print('${movie.title} - ${movie.studio} - ${movie.rating}');
  }
}
