Future<String> fetchNewUsername() async {
  throw Exception('Erro ao buscar username');
}

Future<String> changeUsername() async {
  try {
    return await fetchNewUsername();
  } catch (erro) {
    return erro.toString();
  }
}

Future<void> main() async {
  print(await changeUsername());
}
