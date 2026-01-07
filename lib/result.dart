import 'package:flutter/material.dart';

class Result extends StatelessWidget {
  final int resultScore;
  final Function resetHandler;

  const Result(this.resultScore, this.resetHandler, {Key? key})
      : super(key: key);

  String get resultPhrase {
    if (resultScore >= 41) return 'Luar Biasa!';
    if (resultScore >= 31) return 'Cukup Bagus!';
    if (resultScore >= 21) return 'Perlu Belajar Lagi!';
    if (resultScore >= 1) return 'Semangat Belajar!';
    return 'Nilai Kurang!';
  }

  // Menambahkan logika untuk memilih ikon berdasarkan skor
  IconData get resultIcon {
    if (resultScore >= 31) return Icons.emoji_events; // Piala
    return Icons.sentiment_dissatisfied; // Sedih
  }

  Color get resultColor {
    if (resultScore >= 31) return Colors.orangeAccent;
    return Colors.grey;
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          // Menampilkan Ikon Besar
          Icon(
            resultIcon,
            size: 100,
            color: resultColor,
          ),
          const SizedBox(height: 20),

          Text(
            resultPhrase,
            style: const TextStyle(
                fontSize: 28, fontWeight: FontWeight.bold, color: Colors.teal),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 10),

          // Menampilkan Skor dalam Card kecil
          Card(
            elevation: 0,
            color: Colors.teal.shade50,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 30),
              child: Text(
                'Skor: $resultScore',
                style: const TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                    color: Colors.teal),
                textAlign: TextAlign.center,
              ),
            ),
          ),
          const SizedBox(height: 40),

          // Tombol Restart yang lebih cantik
          OutlinedButton.icon(
            onPressed: () => resetHandler(),
            icon: const Icon(Icons.refresh),
            label: const Text('Ulangi Kuis'),
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
              side: const BorderSide(color: Colors.teal, width: 2),
              textStyle: const TextStyle(fontSize: 18),
            ),
          ),
        ],
      ),
    );
  }
}
