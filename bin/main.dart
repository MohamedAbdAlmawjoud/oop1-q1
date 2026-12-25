import '../lib/bank_account.dart';

void main() {
  final first = BankAccount('A001', 1000);
  final second = BankAccount.empty();

  print('First balance: ${first.balance}');
  print('Second balance: ${second.balance}');

  first.deposit(500);
  print('After deposit 500: ${first.balance}');

  print('Withdraw 300: ${first.withdraw(300)}, balance: ${first.balance}');
  print('Withdraw 5000: ${first.withdraw(5000)}, balance: ${first.balance}');
}
