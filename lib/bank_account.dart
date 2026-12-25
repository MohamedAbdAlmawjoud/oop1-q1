class BankAccount {
  String accountID;
  double balance;

  BankAccount(this.accountID, this.balance);

  BankAccount.empty()
      : accountID = '',
        balance = 0;

  bool withdraw(double amount) {
    if (amount <= 0 || amount > balance) {
      return false;
    }
    balance -= amount;
    return true;
  }

  void deposit(double amount) {
    if (amount > 0) {
      balance += amount;
    }
  }
}
