void exercise1() async {
  Future<List<Map<String, String>>> fetchUser() {
    return Future.delayed(
      Duration(seconds: 2),
      () => [
        {'User': 'Pepe', 'Role': 'Mobile Developer'},
      ],
    );
  }

  print('Inicia el programa');
  final apiResult = await fetchUser();
  for (var user in apiResult) {
    print('${user['User']} | ${user['Role']}');
  }
  print('Finaliza el programa');
}

void exercise2() async {
  Future<String> getProfileUser() {
    return Future.delayed(
      Duration(seconds: 1),
      () => 'Username: Pepe, Email: pepe@hotmail.com',
    );
  }

  Future<String> getNotifications() {
    return Future.delayed(Duration(seconds: 3), () {
      return '5 notifications';
    });
  }

  Future<String> getMessages() {
    return Future.delayed(Duration(seconds: 2), () => '3 messages');
  }

  print('Loading dashboard...');
  final results = await Future.wait([
    getProfileUser(),
    getNotifications(),
    getMessages(),
  ]);
  for (String result in results) {
    print(result);
  }
  print('Finish');
}

void exercise3() async {
  Stream<int> counter() async* {
    for (int i = 1; i <= 5; i++) {
      await Future.delayed(Duration(seconds: 1));
      print('Produciendo: $i');
      await Future.delayed(Duration(seconds: 1));
      yield i;
    }
  }

  await for (int number in counter()) {
    print(number);
  }
  print('Finish');
}

void exercise4() async {
  Stream<int> getDownload() async* {
    for (int i = 0; i <= 100; i += 10) {
      await Future.delayed(Duration(seconds: 1));
      yield i;
    }
  }

  print('⬇️ Iniciando descarga...');
  await for (int progressNumber in getDownload()) {
    print('Preparando dato: $progressNumber%');
    print('Progreso: $progressNumber%');
  }
  print('✅ Descarga completada.');
}

void exercise5() async {
  Stream<int> getDownloadProgress() async* {
    const initialProgressNumber = 0;
    const finalProgressNumber = 100;

    for (
      int progressNumber = initialProgressNumber;
      progressNumber <= finalProgressNumber;
      progressNumber += 20
    ) {
      await Future.delayed(const Duration(seconds: 1));
      yield progressNumber;
    }
  }

  Future<void> getDownloadFile(String fileName) async {
    await for (int progressNumber in getDownloadProgress()) {
      print('$fileName: Progreso: $progressNumber%');
    }
  }

  print('Iniciando descargas...\n');
  await Future.wait([
    getDownloadFile('Archivo 1'),
    getDownloadFile('Archivo 2'),
    getDownloadFile('Archivo 3'),
  ]);
  print('\nDescargas finalizadas.');
}

void main() async {
  exercise1();
}
