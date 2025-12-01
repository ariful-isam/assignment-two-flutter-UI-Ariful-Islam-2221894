import 'package:flutter/material.dart';

class Report extends StatelessWidget {
  const Report({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 10,

        leading: Padding(
          padding: const EdgeInsets.only(left: 12),
          child: CircleAvatar(
            backgroundImage: AssetImage('assets/profile.png'),
          ),
        ),

        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Welcome back,",
              style: TextStyle(color: Colors.black54, fontSize: 14),
            ),
            Text(
              "Ariful ISlam",
              style: TextStyle(
                color: Colors.black,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),

        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Icon(
              Icons.notifications_on_outlined,
              color: Colors.black,
              size: 30,
            ),
          ),
        ],
      ),

      // -------------------- BODY STARTS FROM HERE --------------------
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Title
            Text(
              "Monthly Spending Report",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 20),

            // Total Expense Card
            Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 8,
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Total Expenses (Last 30 days)",
                    style: TextStyle(color: Colors.black54, fontSize: 14),
                  ),
                  SizedBox(height: 10),
                  Text(
                    "-\$1270.00",
                    style: TextStyle(
                      color: Colors.red,
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 5),
                  Row(
                    children: [
                      Icon(Icons.arrow_upward, color: Colors.red, size: 18),
                      SizedBox(width: 4),
                      Text(
                        "Up 12% from last month",
                        style: TextStyle(
                          color: Colors.red,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            SizedBox(height: 20),

            // Breakdown Card
            Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 8,
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Spending Breakdown",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 20),

                  // ITEM 1 -------------------
                  buildExpenseRow(
                    title: "Food & Drink",
                    amount: "\$450.00 (35%)",
                    percent: 0.35,
                    barColor: Colors.red,
                  ),

                  SizedBox(height: 16),

                  // ITEM 2 -------------------
                  buildExpenseRow(
                    title: "Shopping",
                    amount: "\$320.00 (25%)",
                    percent: 0.25,
                    barColor: Colors.blue,
                  ),

                  SizedBox(height: 16),

                  // ITEM 3 -------------------
                  buildExpenseRow(
                    title: "Housing",
                    amount: "\$280.00 (22%)",
                    percent: 0.22,
                    barColor: Colors.orange,
                  ),

                  SizedBox(height: 16),

                  // ITEM 4 -------------------
                  buildExpenseRow(
                    title: "Transport",
                    amount: "\$150.00 (12%)",
                    percent: 0.12,
                    barColor: Colors.green,
                  ),

                  SizedBox(height: 16),

                  // ITEM 5 -------------------
                  buildExpenseRow(
                    title: "Other",
                    amount: "\$70.00 (6%)",
                    percent: 0.06,
                    barColor: Colors.grey,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ------------------------ REUSABLE ROW WIDGET ------------------------
  Widget buildExpenseRow({
    required String title,
    required String amount,
    required double percent,
    required Color barColor,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Title + Amount
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(title,
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
            Text(amount,
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          ],
        ),

        SizedBox(height: 8),

        // Progress Bar
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: LinearProgressIndicator(
            minHeight: 10,
            value: percent,
            backgroundColor: Colors.grey[300],
            color: barColor,
          ),
        ),
      ],
    );
  }
}
