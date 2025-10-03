import 'dart:core';

void main() {
  int informado = 10;

  DateTime now = DateTime.now();

  int atual = now.month;

  print('Mês informado: $informado');
  print('Mês atual: $atual');

  if (atual > informado) {
    print('O mês atual ($atual) é posterior ao mês informado ($informado).');
  } else if (informado > atual) {
    print('O mês atual ($atual) é anterior ao mês informado ($informado).');
  } else {
    print('O mês atual ($atual) é o mesmo que o mês informado ($informado).');
  }
}
