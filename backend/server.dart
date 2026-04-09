import 'dart:convert';
import 'dart:io';
import 'package:shelf/shelf.dart';
import 'package:shelf/shelf_io.dart' as io;

final file = File('data.csv');

void main() async {

// Create CSV if not exists
if (!file.existsSync()) {
file.writeAsStringSync(
"jobRole,hours,risk,experience,environment,equipment,safety,hazard,premium\n"
);
}

final handler = Pipeline()
.addMiddleware(logRequests())
.addMiddleware(_cors)
.addHandler(_router);

await io.serve(handler, 'localhost', 8080);
print("Server running on http://localhost:8080");
}

// CORS Middleware
Middleware _cors = (innerHandler) {
return (request) async {


if (request.method == "OPTIONS") {
  return Response.ok('', headers: {
    'Access-Control-Allow-Origin': '*',
    'Access-Control-Allow-Headers': 'Content-Type',
    'Access-Control-Allow-Methods': 'GET,POST,OPTIONS'
  });
}

final res = await innerHandler(request);

return res.change(headers: {
  ...res.headers,
  'Access-Control-Allow-Origin': '*'
});


};
};

// ROUTER
Future<Response> _router(Request req) async {

// ================= PREDICT =================
if (req.url.path == "predict" && req.method == "POST") {


final data = jsonDecode(await req.readAsString());

// Safe parsing
String job = data['jobRole'] ?? "";
double h = (data['hours'] ?? 0).toDouble();
double r = (data['risk'] ?? 0).toDouble();
double e = (data['experience'] ?? 0).toDouble();
String env = data['environment'] ?? "";
String equip = data['equipment'] ?? "";
String safety = data['safety'] ?? "";

// Domain-based scoring
double envFactor = env == "Hazardous" ? 2 : env == "Outdoor" ? 1 : 0;

double equipFactor =
    (equip.contains("Heavy") || equip.contains("Chemical")) ? 2 : 1;

double safetyFactor =
    safety.contains("No") ? 2 : -1;

double score =
    (r * 0.5) + (h * 0.2) - (e * 0.2)
    + envFactor + equipFactor + safetyFactor;

// Classification
String hazard =
    score > 7 ? "High" :
    score > 4 ? "Medium" : "Low";

// Probability (normalized)
double normalized = (score / 10).clamp(0, 1);

Map<String, double> prob = {
  "High": normalized,
  "Medium": 1 - (normalized - 0.3).abs(),
  "Low": 1 - normalized
};

// Premium calculation
double premium = 500 + (score * 200);

// Save to CSV
file.writeAsStringSync(
  "$job,$h,$r,$e,$env,$equip,$safety,$hazard,$premium\n",
  mode: FileMode.append
);


return Response.ok(jsonEncode({
  "hazard": hazard,
  "premium": premium.toStringAsFixed(2),
  "prob": prob
}), headers: {'Content-Type': 'application/json'});


}

// ================= RECORDS =================
if (req.url.path == "records") {


final lines = file.readAsLinesSync().skip(1);

List data = [];

for (var l in lines) {
  var p = l.split(",");
  if (p.length >= 9) {
    data.add({
      "hazard": p[7],
      "premium": p[8]
    });
  }
}

return Response.ok(jsonEncode(data),
    headers: {'Content-Type': 'application/json'});

}

// ================= ANALYTICS =================
if (req.url.path == "analytics") {


final lines = file.readAsLinesSync().skip(1);

int high = 0, medium = 0, low = 0;

for (var line in lines) {
  if (line.contains("High")) high++;
  else if (line.contains("Medium")) medium++;
  else low++;
}

return Response.ok(jsonEncode({
  "high": high,
  "medium": medium,
  "low": low
}), headers: {'Content-Type': 'application/json'});


}

return Response.ok("API running");
}
