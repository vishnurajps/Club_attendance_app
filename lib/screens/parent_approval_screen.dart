import 'package:flutter/material.dart';

class ParentApprovalScreen extends StatelessWidget {
  const ParentApprovalScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6B6B6),
      appBar: AppBar(
        title: const Text('Parent Approval'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.black,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: const [
          ApprovalCard(),
          ApprovalCard(),
        ],
      ),
    );
  }
}

class ApprovalCard extends StatelessWidget {
  const ApprovalCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 15),
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Activity Name: NSS Camp'),
            Text('Club Name: NSS'),
            Text('Start Date: 01-01-2026'),
            Text('End Date: 05-01-2026'),
            Text('Faculty Name: John'),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(onPressed: null, child: Text('Reject')),
                ElevatedButton(onPressed: null, child: Text('Approve')),
              ],
            )
          ],
        ),
      ),
    );
  }
}
