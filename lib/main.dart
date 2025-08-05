import 'package:flutter/material.dart';
import 'package:flutter_nfc_kit/flutter_nfc_kit.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: NfcHomePage(),
    );
  }
}

class NfcHomePage extends StatefulWidget {
  @override
  _NfcHomePageState createState() => _NfcHomePageState();
}

class _NfcHomePageState extends State<NfcHomePage> {
  String _message = '';

  void _startNFCWriting(dynamic NDEFRecord) async {
    const String urlToWrite = "https://www.google.com";

    try {
      // Start NFC session and wait for tag discovery
      NFCTag tag = await FlutterNfcKit.poll();

      // Check if the tag supports writing
      if (tag.ndefWritable == true) {
        // Write URL to the NFC tag
        await FlutterNfcKit.writeNDEFRecords([
          NDEFRecord.uri(urlToWrite), // Create a URI record for the URL
        ]);

        setState(() {
          _message = 'Successfully wrote the URL to the NFC tag!';
        });
      } else {
        setState(() {
          _message = 'The scanned NFC tag is not writable.';
        });
      }
    } catch (e) {
      setState(() {
        _message = 'Error writing to NFC tag: $e';
      });
    } finally {
      // Stop NFC session
      await FlutterNfcKit.finish();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('NFC Writer')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: ()=> _startNFCWriting('NDEFRecord'),
              child: Text('Scan NFC and Write URL'),
            ),
            SizedBox(height: 20),
            Text(_message, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}
