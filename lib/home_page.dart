import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  new({super.key});

  final List<({int nilai, DateTime tanggal})> riwayatTes = [
    (nilai: 140, tanggal: DateTime(2023, 1, 15)),
    (nilai: 140, tanggal: DateTime(2023, 1, 15)),
    (nilai: 140, tanggal: DateTime(2023, 1, 15)),
    (nilai: 140, tanggal: DateTime(2023, 1, 15)),
    (nilai: 140, tanggal: DateTime(2023, 1, 15)),
    (nilai: 140, tanggal: DateTime(2023, 1, 15)),
    (nilai: 140, tanggal: DateTime(2023, 1, 15)),
    (nilai: 140, tanggal: DateTime(2023, 1, 15)),
    (nilai: 140, tanggal: DateTime(2023, 1, 15)),
    (nilai: 140, tanggal: DateTime(2023, 1, 15)),
    (nilai: 140, tanggal: DateTime(2023, 1, 15)),
    (nilai: 140, tanggal: DateTime(2023, 1, 15)),
    (nilai: 140, tanggal: DateTime(2023, 1, 15)),
    (nilai: 140, tanggal: DateTime(2023, 1, 15)),
    (nilai: 140, tanggal: DateTime(2023, 1, 15)),
    (nilai: 140, tanggal: DateTime(2023, 1, 15)),
    (nilai: 140, tanggal: DateTime(2023, 1, 15)),
    (nilai: 140, tanggal: DateTime(2023, 1, 15)),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300],
      appBar: AppBar(
        backgroundColor: Colors.grey[400],
        title: CircleAvatar(child: Text('R')),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  'Welcome',
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
                  ),
                ),
                Text(
                  'I Gede Putu Artha Jaya W - 103082400036',
                  style: TextStyle(color: Colors.blueGrey),
                ),
              ],
            ),
          ),
        ],
      ),

      body: Center(
        child: Column(
          children: [
            heroCard(context),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  Text(
                    "Riwayat Tes",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),

            Expanded(
              child: ListView.builder(
                itemCount: riwayatTes.length,
                itemBuilder: (context, index) {
                  final item = riwayatTes[index];
                  return Container(
                    margin: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Text("Tanggal Tes:"),
                            Text(
                              "${item.tanggal.day}/${item.tanggal.month}/${item.tanggal.year}",
                            ),
                            SizedBox(width: 20),
                          ],
                        ),
                        Row(
                          children: [
                            Text("Nilai:"),
                            Text("${item.nilai}"),
                            SizedBox(width: 20),
                          ],
                        ),
                        Divider(
                          color: Colors.grey,
                          thickness: 1,
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget heroCard(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(20),
      width: MediaQuery.of(context).size.width * 0.8,
      height: 150,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.blue, Colors.indigo, Colors.purple, Colors.pink],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Text(
              "Status tes TOEFL Anda",
              style: TextStyle(color: Colors.white),
            ),
            Text(
              "LULUS",
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Column(
                  children: [
                    Text("Listening", style: TextStyle(color: Colors.white)),
                    Text(" 100", style: TextStyle(color: Colors.white)),
                  ],
                ),
                Column(
                  children: [
                    Text("Structure", style: TextStyle(color: Colors.white)),
                    Text(" 95", style: TextStyle(color: Colors.white)),
                  ],
                ),
                Column(
                  children: [
                    Text("Reading", style: TextStyle(color: Colors.white)),
                    Text(" 90", style: TextStyle(color: Colors.white)),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
