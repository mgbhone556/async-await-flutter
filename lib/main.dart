// 1. Function marked as 'async' and returns a 'Future'
Future<Map<String, dynamic>> fetchUserData() async {
  print("📡 Connecting to server...");

  // 2. Simulate a 3-second delay (the "Network Wait")
  await Future.delayed(Duration(seconds: 3));

  // 3. Return the "Data" after the wait is over
  return {"id": 101, "username": "mgbhone556", "status": "Online"};
}

void main() async {
  print("🚀 App Started.");

  print("🔄 Fetching user info, please wait...");

  // 4. We MUST 'await' the result, otherwise 'user' would just be a 'Future' object
  Map<String, dynamic> user = await fetchUserData();

  // 5. This line won't run until the 3 seconds are up!
  print("✅ Data Received!");
  print("Welcome back, ${user['username']} (ID: ${user['id']})");

  print("🏁 App Task Finished.");
}
