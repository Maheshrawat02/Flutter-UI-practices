// import 'package:flutter/material.dart';

// class FabExample extends StatelessWidget {
//   const FabExample({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(

//       appBar: AppBar(
//         title: const Text("Expense Tracker"),
//       ),

//       body: const Center(
//         child: Text(
//           "Your Transactions",
//           style: TextStyle(fontSize: 20),
//         ),
//       ),

//       floatingActionButton: FloatingActionButton(

//         onPressed: () {
//           debugPrint("Add Transaction");
//         },

//         backgroundColor: Colors.blue,

//         foregroundColor: Colors.white,

//         elevation: 6,

//         child: const Icon(Icons.add),

//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';

class FabExample extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        title: Text("Expenses Tracker"),
      ),

      body: Center(
        child: Text(
          "Your transactions",
          style: TextStyle(
            fontSize: 20
          ),
        )
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          debugPrint("press");
        },
        
        backgroundColor: Colors.blue,

        foregroundColor: Colors.white,

        elevation: 5,

        mouseCursor: WidgetStateMouseCursor.clickable,

        child: Icon(Icons.add),
      ),
    );
  }
}