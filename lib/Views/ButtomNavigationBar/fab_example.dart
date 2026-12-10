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


// import 'package:flutter/material.dart';

// class FabExample extends StatelessWidget {
//   const new({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(

//       appBar: AppBar(
//         title: Text("Expenses Tracker"),
//       ),

//       body: Center(
//         child: Text(
//           "Your transactions",
//           style: TextStyle(
//             fontSize: 20
//           ),
//         )
//       ),

//       floatingActionButton: FloatingActionButton.small(
//         onPressed: () {
//           debugPrint("press");
//         },
        
//         backgroundColor: Colors.blue,

//         foregroundColor: Colors.white,

//         elevation: 5,

//         mouseCursor: WidgetStateMouseCursor.clickable,

//         child: Icon(Icons.add),
//       ),

//       floatingActionButtonLocation: FloatingActionButtonLocation.miniEndFloat,
//     );
//   }
// }

import 'package:flutter/material.dart';

class FabExample extends StatefulWidget {
  const new({super.key});

  @override
  State<FabExample> createState() => _FabExampleState();
}

class _FabExampleState extends State<FabExample> {

  int selectedIndex = 0;

  final List<Widget> screens = [

    Center(child: Text("Home Screen")),

    Center(child: Text("Transaction Screen")),

    Center(child: Text("Visual Screen")),

    Center(child: Text("Profile Screen"))
  ];


  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        title: Text("Expenses Tracker"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),

      body: screens[selectedIndex],

      bottomNavigationBar: BottomNavigationBar(

        currentIndex: selectedIndex,

        backgroundColor: Colors.white,

        type: BottomNavigationBarType.fixed,

        elevation: 4,

        mouseCursor: SystemMouseCursors.click,

        selectedFontSize: 15,

        selectedItemColor: Colors.blue,

        unselectedFontSize: 12,

        unselectedItemColor: Colors.blueGrey,

        showUnselectedLabels: true,
        

        onTap: (index) {
          setState(() {
            selectedIndex = index;
            print("$selectedIndex");
          });
        },

        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.attach_money),
            label: "Transaction",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.pie_chart),
            label: "Analysis",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Profile"
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton.extended(

        onPressed: () {
          debugPrint("Add Transactions");
        },

        backgroundColor: Colors.blue,

        foregroundColor: Colors.white,

        mouseCursor: SystemMouseCursors.click,

        elevation: 3,

        tooltip: "Add Transactions",
        
        hoverColor: Colors.grey,  

        splashColor: Colors.blue,

        label: Icon(Icons.add),
      ),

      floatingActionButtonLocation: FloatingActionButtonLocation.miniEndFloat,
    );
  }
}