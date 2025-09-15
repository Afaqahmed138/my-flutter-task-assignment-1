import 'package:flutter/material.dart';

void main()
{
  runApp(MyApp());
}

class MyApp extends StatelessWidget
{
  @override
  Widget build(BuildContext context)
  {
    return MaterialApp(
      title: 'Bidding Page',
      debugShowCheckedModeBanner: false,
      home: MaximumBid(),
    );
  }
}

class MaximumBid extends StatefulWidget
{
  @override
  _MaximumBidState createState() => _MaximumBidState();
}

class _MaximumBidState extends State<MaximumBid>
{
  int currentBid = 100;   // starting bid

  void increaseBid()
  {
    setState(() {
      currentBid += 50;
    });
  }

  @override
  Widget build(BuildContext context)
  {
    return Scaffold(
      appBar: AppBar(
        title: Text("Bidding Page"),
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Current Maximum Bid: \$$currentBid",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: increaseBid,
              child: Text("Increase Bid by \$50"),
            ),
          ],
        ),
      ),
    );
  }
}
