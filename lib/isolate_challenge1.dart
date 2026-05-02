import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class IsolateChallenge1 extends StatefulWidget {
  const IsolateChallenge1({super.key});

  @override
  State<IsolateChallenge1> createState() => _IsolateChallenge1State();
}

class _IsolateChallenge1State extends State<IsolateChallenge1> {
  String _result = 'Press the button to calculate 30,000!';
  bool _isLoading = false;


  static BigInt _calculateFactorial(int n) {
    BigInt result = BigInt.one;
    for (int i = 1; i <= n; i++) {
      result *= BigInt.from(i);
    }
    return result;
  }

  void _startCalculation() async {
    setState(() {
      _isLoading = true;
      _result = 'Calculating... Please wait.';
    });


    final result = await compute(_calculateFactorial, 30000);
    

    final resultString = result.toString();
    final displayString = resultString.length > 100 
        ? '${resultString.substring(0, 50)}...\n\n(Total ${resultString.length} digits)' 
        : resultString;

    setState(() {
      _isLoading = false;
      _result = 'Result:\n$displayString';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Isolate Challenge 1'),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (_isLoading) const CircularProgressIndicator(),
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  _result, 
                  textAlign: TextAlign.center, 
                  style: const TextStyle(fontSize: 16),
                ),
              ),
              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: _isLoading ? null : _startCalculation,
                child: const Text('Calculate 30,000!'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
