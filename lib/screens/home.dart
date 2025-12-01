import 'package:flutter/material.dart';

class Home extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      // ========= APPBAR =========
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
            Text("Welcome back,", style: TextStyle(color: Colors.black54)),
            Text("STUDENT NAME",
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black)),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Icon(Icons.notifications_on_outlined,
                color: Colors.black, size: 30),
          ),
        ],
      ),

      // ========= BODY =========
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(16),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // ---- BALANCE CARD ----
              Container(
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.purple,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Total Balance",
                        style: TextStyle(color: Colors.white, fontSize: 16)),

                    SizedBox(height: 6),

                    Text("\$8,945.32",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                        )),
                    SizedBox(height: 10),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Savings: \$5,500",
                            style:
                                TextStyle(color: Colors.white70, fontSize: 14)),
                        Text("Last 30 days: +\$300",
                            style:
                                TextStyle(color: Colors.white70, fontSize: 14)),
                      ],
                    ),
                  ],
                ),
              ),

              SizedBox(height: 20),

              // ---- ACTION BUTTONS ----
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  menuButton(Icons.compare_arrows, "Transfer"),
                  menuButton(Icons.receipt_long, "Pay Bills"),
                  menuButton(Icons.attach_money, "Invest"),
                ],
              ),

              SizedBox(height: 20),

              // ---- TRANSACTIONS TITLE ----
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Recent Transactions",
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  Text("View All",
                      style: TextStyle(
                          fontSize: 14,
                          color: Colors.purple,
                          fontWeight: FontWeight.bold)),
                ],
              ),

              SizedBox(height: 10),

              // ---- LIST OF TRANSACTIONS ----
              transactionTile(Icons.movie, "Netflix Subscription",
                  "Entertainment • Today", "-\$19.99", Colors.red),

              transactionTile(Icons.local_cafe, "Coffee Shop",
                  "Food & Drink • Today", "-\$4.50", Colors.red),

              transactionTile(Icons.attach_money, "Salary Deposit",
                  "Income • Yesterday", "+\$3500.00", Colors.green),

              transactionTile(Icons.store, "Grocery Store",
                  "Shopping • Yesterday", "-\$55.80", Colors.red),

              transactionTile(Icons.shopping_cart, "Amazon Purchase",
                  "Shopping • 2 days ago", "-\$120.45", Colors.red),
            ],
          ),
        ),
      ),
    );
  }

  // ========= ACTION BUTTON WIDGET =========
  Widget menuButton(icon, text) {
    return Container(
      width: 100,
      padding: EdgeInsets.symmetric(vertical: 15),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: Colors.white,
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        children: [
          Icon(icon, size: 30, color: Colors.black),
          SizedBox(height: 5),
          Text(text,
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
        ],
      ),
    );
  }

  // ========= TRANSACTION TILE WIDGET =========
  Widget transactionTile(icon, title, subtitle, amount, color) {
    return ListTile(
      leading: CircleAvatar(
        radius: 22,
        backgroundColor: Colors.grey.shade200,
        child: Icon(icon, color: Colors.black),
      ),
      title: Text(title,
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
      subtitle: Text(subtitle),
      trailing: Text(
        amount,
        style: TextStyle(
            color: color, fontSize: 16, fontWeight: FontWeight.bold),
      ),
    );
  }
}
