Future<String> fetchRole() async {
  return 'testerIan';
}

Future<int> fetchLoginAmount() async {
  return 57;
}

Future<String> reportUserRole() async {
  var role = await fetchRole();

  return 'User role: $role';
}

Future<String> reportLogins() async {
  var logins = await fetchLoginAmount();

  return 'Total number of logins: $logins';
}

Future<void> main() async {
  print(await reportUserRole());

  print(await reportLogins());
}
