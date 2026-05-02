import 'dart:isolate';
import 'dart:math';

void main() async {
  print('Starting Isolate Challenge 2...');
  
  // 1. Create a ReceivePort for the main isolate to receive messages
  final receivePort = ReceivePort();
  
  // 2. Spawn the background isolate
  print('Spawning worker isolate...');
  await Isolate.spawn(workerIsolate, receivePort.sendPort);

  int sum = 0;
  SendPort? workerSendPort;

  // 3. Listen for messages from the worker isolate
  await for (final message in receivePort) {
    if (message is SendPort) {
      // The worker isolate sends its SendPort first
      workerSendPort = message;
      print('Main isolate connected to worker isolate.');
    } else if (message is int) {
      // 4. Continuously sum the received numbers
      sum += message;
      print('Received random number: $message | Current sum: $sum');
      
      // 5. Check if sum exceeds 100
      if (sum > 100) {
        print('Sum exceeded 100 ($sum). Sending stop command to worker...');
        workerSendPort?.send('stop');
        
        // Close the main isolate's receive port
        receivePort.close();
        break;
      }
    }
  }
  
  print('Main isolate finished successfully.');
}

// The background worker isolate
void workerIsolate(SendPort mainSendPort) {
  // 1. Create a ReceivePort for the worker to receive messages
  final receivePort = ReceivePort();
  
  // 2. Send the worker's SendPort to the main isolate
  mainSendPort.send(receivePort.sendPort);

  final random = Random();
  bool isRunning = true;

  // 3. Listen for commands from the main isolate
  receivePort.listen((message) {
    if (message == 'stop') {
      print('Worker isolate received stop command. Exiting gracefully...');
      isRunning = false;
      receivePort.close();
      Isolate.exit(); // Exit gracefully
    }
  });

  // 4. Send random numbers every second
  void startSendingNumbers() async {
    while (isRunning) {
      await Future.delayed(const Duration(seconds: 1));
      if (!isRunning) break;
      
      final num = random.nextInt(20) + 1; // Random number between 1 and 20
      mainSendPort.send(num);
    }
  }
  
  startSendingNumbers();
}
