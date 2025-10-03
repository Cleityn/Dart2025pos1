import 'dart:core';

void main() {
  DateTime now = DateTime.now();
  int currentYear = now.year;
  int currentMonth = now.month;
  int todayDay = now.day;

  DateTime firstDayOfMonth = DateTime(currentYear, currentMonth, 1);
  int paddingDays = firstDayOfMonth.weekday % 7;

  print('| D  | S  | T  | Q  | Q  | S  | S  |');

  int cellsPrinted = 0;
  String line = '';

  // Espaços em branco antes do primeiro dia
  for (int i = 0; i < paddingDays; i++) {
    line += '|    ';
    cellsPrinted++;
  }

  // Dias do mês até hoje
  for (int day = 1; day <= todayDay; day++) {
    line += '| ${day.toString().padLeft(2)} ';
    cellsPrinted++;

    if (cellsPrinted % 7 == 0) {
      line += '|';
      print(line);
      line = '';
    }
  }

  // Preencher o restante da última linha
  while (cellsPrinted % 7 != 0) {
    line += '|    ';
    cellsPrinted++;
  }

  if (line.isNotEmpty) {
    line += '|';
    print(line);
  }
}
