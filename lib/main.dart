import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool darkMode = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      themeMode: darkMode ? ThemeMode.dark : ThemeMode.light,
      theme: ThemeData(
        brightness: Brightness.light,
        primarySwatch: Colors.deepPurple,
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        primarySwatch: Colors.deepPurple,
        useMaterial3: true,
      ),
      home: KalkulatorModern(
        darkMode: darkMode,
        toggleTheme: () {
          setState(() => darkMode = !darkMode);
        },
      ),
    );
  }
}

class KalkulatorModern extends StatefulWidget {
  final bool darkMode;
  final VoidCallback toggleTheme;

  const KalkulatorModern({
    super.key,
    required this.darkMode,
    required this.toggleTheme,
  });

  @override
  State<KalkulatorModern> createState() => _KalkulatorModernState();
}

class _KalkulatorModernState extends State<KalkulatorModern> {
  final TextEditingController angka1 = TextEditingController();
  final TextEditingController angka2 = TextEditingController();

  double? hasil;
  List<String> history = [];

  void hitung(String op) {
    double a = double.tryParse(angka1.text) ?? 0;
    double b = double.tryParse(angka2.text) ?? 0;
    double? h;

    if (op == "+") h = a + b;
    if (op == "-") h = a - b;
    if (op == "×") h = a * b;
    if (op == "÷") h = b == 0 ? null : a / b;

    setState(() {
      hasil = h;
      history.insert(0, "$a $op $b = ${h ?? 'Error'}");
    });
  }

  Widget tombol(String label) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 22),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      onPressed: () => hitung(label),
      child: Text(label, style: const TextStyle(fontSize: 20)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Kalkulator Modern"),
        actions: [
          IconButton(
            icon: Icon(widget.darkMode ? Icons.light_mode : Icons.dark_mode),
            onPressed: widget.toggleTheme,
          ),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            /// INPUT CARD
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    TextField(
                      controller: angka1,
                      decoration: const InputDecoration(
                        labelText: "Angka Pertama",
                        border: OutlineInputBorder(),
                      ),
                      keyboardType: TextInputType.number,
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: angka2,
                      decoration: const InputDecoration(
                        labelText: "Angka Kedua",
                        border: OutlineInputBorder(),
                      ),
                      keyboardType: TextInputType.number,
                    ),
                    const SizedBox(height: 20),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        tombol("+"),
                        tombol("-"),
                        tombol("×"),
                        tombol("÷"),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            /// HASIL DENGAN ANIMASI
            AnimatedOpacity(
              opacity: hasil == null ? 0.0 : 1.0,
              duration: const Duration(milliseconds: 400),
              child: AnimatedScale(
                scale: hasil == null ? 0.8 : 1.0,
                duration: const Duration(milliseconds: 300),
                child: Text(
                  hasil == null ? "Hasil: -" : "Hasil: $hasil",
                  style: const TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            /// HISTORY
            Expanded(
              child: Card(
                elevation: 3,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      const Text(
                        "History Perhitungan",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Divider(),
                      Expanded(
                        child: ListView.builder(
                          itemCount: history.length,
                          itemBuilder: (_, i) => ListTile(
                            leading: const Icon(Icons.history),
                            title: Text(history[i]),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
