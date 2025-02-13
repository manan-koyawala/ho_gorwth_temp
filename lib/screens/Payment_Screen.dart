// import 'package:flutter/material.dart';

// class PaymentScreen extends StatefulWidget {
//   @override
//   _PaymentScreenState createState() => _PaymentScreenState();
// }

// class _PaymentScreenState extends State<PaymentScreen> {
//   final List<String> countries = ['India'];
//   final Map<String, List<String>> statesByCountry = {
//     'India': [
//       'Delhi',
//       'Maharashtra',
//       'Gujarat',
//       'Karnataka',
//       'Tamil Nadu',
//       'Uttar Pradesh'
//     ]
//   };

//   String? selectedCountry = 'India';
//   String? selectedState;

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context); // ✅ Centralized theme
//     final isDark = theme.brightness == Brightness.dark; // ✅ Detect dark mode
//     final textColor =
//         theme.textTheme.bodyLarge?.color ?? Colors.black; // ✅ Get text color

//     return Scaffold(
//       backgroundColor: theme.canvasColor,
//       appBar: AppBar(
//         backgroundColor: theme.canvasColor,
//         elevation: 0,
//         leading: IconButton(
//           icon: Icon(Icons.arrow_back, color: textColor),
//           onPressed: () {
//             Navigator.pop(context);
//           },
//         ),
//       ),
//       body: SafeArea(
//         child: Column(
//           children: [
//             Padding(
//               padding: const EdgeInsets.all(16.0),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Row(
//                     crossAxisAlignment: CrossAxisAlignment.center,
//                     children: [
//                       ClipRRect(
//                         borderRadius: BorderRadius.circular(8),
//                         child: Image.asset(
//                           'assets/icons/temp.jpg',
//                           width: 100,
//                           height: 100,
//                           fit: BoxFit.cover,
//                         ),
//                       ),
//                       const SizedBox(width: 12),
//                       Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text(
//                             'Test Recorded Courses',
//                             style: TextStyle(
//                               fontSize: 20,
//                               fontWeight: FontWeight.bold,
//                               color: textColor,
//                             ),
//                           ),
//                           const SizedBox(height: 4),
//                           Text(
//                             'by Ho Growth Instructor, Mukesh Kumar',
//                             style:
//                                 TextStyle(fontSize: 14, color: theme.hintColor),
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//             Expanded(
//               child: SingleChildScrollView(
//                 padding: const EdgeInsets.symmetric(horizontal: 16.0),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     _buildDropdown(
//                       'Country*',
//                       countries,
//                       selectedCountry,
//                       (newValue) {
//                         setState(() {
//                           selectedCountry = newValue;
//                           selectedState = null; // Reset state selection
//                         });
//                       },
//                       textColor,
//                     ),
//                     const SizedBox(height: 12),
//                     _buildDropdown(
//                       'State*',
//                       selectedCountry != null
//                           ? statesByCountry[selectedCountry!] ?? []
//                           : [],
//                       selectedState,
//                       (newValue) {
//                         setState(() {
//                           selectedState = newValue;
//                         });
//                       },
//                       textColor,
//                     ),
//                     const SizedBox(height: 20),
//                     Text(
//                       'Order Summary:',
//                       style: TextStyle(
//                           fontSize: 16,
//                           fontWeight: FontWeight.bold,
//                           color: textColor),
//                     ),
//                     const SizedBox(height: 8),
//                     _buildSummaryRow('Course Amount:', '₹1000.00', textColor),
//                     _buildSummaryRow('Discount:', '₹100.00', textColor),
//                     _buildSummaryRow('Subtotal:', '₹900.00', textColor,
//                         isBold: true),
//                     const Divider(),
//                     _buildSummaryRow('Total Payable:', '₹900.00', textColor,
//                         isBold: true),
//                     const SizedBox(height: 4),
//                     Text('*Includes Taxes',
//                         style: TextStyle(fontSize: 12, color: theme.hintColor)),
//                     const SizedBox(height: 20),
//                   ],
//                 ),
//               ),
//             ),
//             Padding(
//               padding: const EdgeInsets.all(16.0),
//               child: Column(
//                 children: [
//                   SizedBox(
//                     width: double.infinity,
//                     height: 50,
//                     child: ElevatedButton(
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: isDark
//                             ? Colors.amber
//                             : Colors
//                                 .yellow, // ✅ Change button color in dark mode
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(8),
//                         ),
//                       ),
//                       onPressed: () {},
//                       child: Text(
//                         'Proceed to Pay ₹900.00',
//                         style: const TextStyle(
//                             fontSize: 16,
//                             fontWeight: FontWeight.bold,
//                             color: Colors.black),
//                       ),
//                     ),
//                   ),
//                   const SizedBox(height: 10),
//                   Center(
//                     child: Text(
//                       'By proceeding you agree to our Terms, Privacy & Refund Policy',
//                       textAlign: TextAlign.center,
//                       style: TextStyle(fontSize: 12, color: theme.hintColor),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildDropdown(
//     String label,
//     List<String> items,
//     String? value,
//     ValueChanged<String?>? onChanged,
//     Color textColor,
//   ) {
//     final theme = Theme.of(context);
//     final isDark = theme.brightness == Brightness.dark;

//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//           label,
//           style: TextStyle(
//               fontSize: 16, fontWeight: FontWeight.bold, color: textColor),
//         ),
//         const SizedBox(height: 8),
//         DropdownButtonFormField<String>(
//           decoration: InputDecoration(
//             border: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(8),
//               borderSide: BorderSide(
//                 color: isDark
//                     ? Colors.grey
//                     : Colors.black, // ✅ Black in light mode
//               ),
//             ),
//             enabledBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(8),
//               borderSide: BorderSide(
//                 color: isDark
//                     ? Colors.grey
//                     : Colors.black, // ✅ Black in light mode
//               ),
//             ),
//             focusedBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(8),
//               borderSide: BorderSide(
//                 color: isDark
//                     ? Colors.amber
//                     : Colors.black, // ✅ Change focus color
//                 width: 2,
//               ),
//             ),
//           ),
//           value: value,
//           items: items.map((String item) {
//             return DropdownMenuItem(value: item, child: Text(item));
//           }).toList(),
//           onChanged: onChanged,
//         ),
//       ],
//     );
//   }

//   Widget _buildSummaryRow(String title, String value, Color textColor,
//       {bool isBold = false}) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 4),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Text(
//             title,
//             style: TextStyle(
//                 fontSize: 16,
//                 fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
//                 color: textColor),
//           ),
//           Text(
//             value,
//             style: TextStyle(
//                 fontSize: 16,
//                 fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
//                 color: textColor),
//           ),
//         ],
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';

// class PaymentScreen extends StatefulWidget {
//   @override
//   _PaymentScreenState createState() => _PaymentScreenState();
// }

// class _PaymentScreenState extends State<PaymentScreen> {
//   final List<String> countries = ['India'];
//   final Map<String, List<String>> statesByCountry = {
//     'India': [
//       'Delhi',
//       'Maharashtra',
//       'Gujarat',
//       'Karnataka',
//       'Tamil Nadu',
//       'Uttar Pradesh'
//     ]
//   };

//   String? selectedCountry = 'India';
//   String? selectedState;
//   Brightness? previousBrightness;

//   @override
//   void didChangeDependencies() {
//     super.didChangeDependencies();
//     final currentBrightness = MediaQuery.of(context).platformBrightness;

//     // Check if brightness has changed and update UI
//     if (previousBrightness != currentBrightness) {
//       setState(() {
//         previousBrightness = currentBrightness;
//       });
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     final isDark = theme.brightness == Brightness.dark;
//     final textColor = theme.textTheme.bodyLarge?.color ?? Colors.black;

//     return Scaffold(
//       backgroundColor: theme.canvasColor,
//       appBar: AppBar(
//         backgroundColor: theme.canvasColor,
//         elevation: 0,
//         leading: IconButton(
//           icon: Icon(Icons.arrow_back, color: textColor),
//           onPressed: () {
//             Navigator.pop(context);
//           },
//         ),
//       ),
//       body: SafeArea(
//         child: Column(
//           children: [
//             Padding(
//               padding: const EdgeInsets.all(16.0),
//               child: Row(
//                 crossAxisAlignment: CrossAxisAlignment.center,
//                 children: [
//                   ClipRRect(
//                     borderRadius: BorderRadius.circular(8),
//                     child: Image.asset(
//                       'assets/icons/temp.jpg',
//                       width: 100,
//                       height: 100,
//                       fit: BoxFit.cover,
//                     ),
//                   ),
//                   const SizedBox(width: 12),
//                   Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         'Test Recorded Courses',
//                         style: TextStyle(
//                           fontSize: 20,
//                           fontWeight: FontWeight.bold,
//                           color: textColor,
//                         ),
//                       ),
//                       const SizedBox(height: 4),
//                       Text(
//                         'by Ho Growth Instructor, Mukesh Kumar',
//                         style: TextStyle(fontSize: 14, color: theme.hintColor),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//             Expanded(
//               child: SingleChildScrollView(
//                 padding: const EdgeInsets.symmetric(horizontal: 16.0),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     _buildDropdown(
//                       'Country*',
//                       countries,
//                       selectedCountry,
//                       (newValue) {
//                         setState(() {
//                           selectedCountry = newValue;
//                           selectedState = null;
//                         });
//                       },
//                       textColor,
//                       isDark,
//                     ),
//                     const SizedBox(height: 12),
//                     _buildDropdown(
//                       'State*',
//                       selectedCountry != null
//                           ? statesByCountry[selectedCountry!] ?? []
//                           : [],
//                       selectedState,
//                       (newValue) {
//                         setState(() {
//                           selectedState = newValue;
//                         });
//                       },
//                       textColor,
//                       isDark,
//                     ),
//                     const SizedBox(height: 20),
//                     Text(
//                       'Order Summary:',
//                       style: TextStyle(
//                           fontSize: 16,
//                           fontWeight: FontWeight.bold,
//                           color: textColor),
//                     ),
//                     const SizedBox(height: 8),
//                     _buildSummaryRow('Course Amount:', '₹1000.00', textColor),
//                     _buildSummaryRow('Discount:', '₹100.00', textColor),
//                     _buildSummaryRow('Subtotal:', '₹900.00', textColor,
//                         isBold: true),
//                     const Divider(),
//                     _buildSummaryRow('Total Payable:', '₹900.00', textColor,
//                         isBold: true),
//                     const SizedBox(height: 4),
//                     Text('*Includes Taxes',
//                         style: TextStyle(fontSize: 12, color: theme.hintColor)),
//                     const SizedBox(height: 20),
//                   ],
//                 ),
//               ),
//             ),
//             Padding(
//               padding: const EdgeInsets.all(16.0),
//               child: Column(
//                 children: [
//                   SizedBox(
//                     width: double.infinity,
//                     height: 50,
//                     child: ElevatedButton(
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: isDark ? Colors.amber : Colors.yellow,
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(8),
//                           side: BorderSide(
//                             color: isDark ? Colors.transparent : Colors.black,
//                             width: 2,
//                           ),
//                         ),
//                       ),
//                       onPressed: () {},
//                       child: Text(
//                         'Proceed to Pay ₹900.00',
//                         style: const TextStyle(
//                             fontSize: 16,
//                             fontWeight: FontWeight.bold,
//                             color: Colors.black),
//                       ),
//                     ),
//                   ),
//                   const SizedBox(height: 10),
//                   Center(
//                     child: Text(
//                       'By proceeding you agree to our Terms, Privacy & Refund Policy',
//                       textAlign: TextAlign.center,
//                       style: TextStyle(fontSize: 12, color: theme.hintColor),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildDropdown(
//     String label,
//     List<String> items,
//     String? value,
//     ValueChanged<String?>? onChanged,
//     Color textColor,
//     bool isDark,
//   ) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//           label,
//           style: TextStyle(
//               fontSize: 16, fontWeight: FontWeight.bold, color: textColor),
//         ),
//         const SizedBox(height: 8),
//         DropdownButtonFormField<String>(
//           decoration: InputDecoration(
//             border: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(8),
//               borderSide: BorderSide(
//                 color: isDark
//                     ? Colors.transparent
//                     : Colors
//                         .black, // Black in light mode, transparent in dark mode
//               ),
//             ),
//             enabledBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(8),
//               borderSide: BorderSide(
//                 color: isDark
//                     ? Colors.transparent
//                     : Colors
//                         .black, // Black in light mode, transparent in dark mode
//               ),
//             ),
//             focusedBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(8),
//               borderSide: BorderSide(
//                 color: isDark
//                     ? Colors.transparent
//                     : Colors
//                         .black, // Black in light mode, transparent in dark mode
//                 width: 2,
//               ),
//             ),
//           ),
//           value: value,
//           items: items.map((String item) {
//             return DropdownMenuItem(value: item, child: Text(item));
//           }).toList(),
//           onChanged: onChanged,
//         ),
//       ],
//     );
//   }

//   Widget _buildSummaryRow(String title, String value, Color textColor,
//       {bool isBold = false}) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 4),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Text(
//             title,
//             style: TextStyle(
//                 fontSize: 16,
//                 fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
//                 color: textColor),
//           ),
//           Text(
//             value,
//             style: TextStyle(
//                 fontSize: 16,
//                 fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
//                 color: textColor),
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';

class PaymentScreen extends StatefulWidget {
  @override
  _PaymentScreenState createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  final List<String> countries = ['India'];
  final Map<String, List<String>> statesByCountry = {
    'India': [
      'Delhi',
      'Maharashtra',
      'Gujarat',
      'Karnataka',
      'Tamil Nadu',
      'Uttar Pradesh'
    ]
  };

  String? selectedCountry = 'India';
  String? selectedState;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final textColor = theme.textTheme.bodyLarge?.color ?? Colors.black;
    final primaryColor = theme.colorScheme.primary;

    return Scaffold(
      backgroundColor: theme.canvasColor,
      appBar: AppBar(
        backgroundColor: theme.canvasColor,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: textColor),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.asset(
                          'assets/icons/temp.jpg',
                          width: 100,
                          height: 100,
                          fit: BoxFit.cover,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Test Recorded Courses',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: textColor,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'by Ho Growth Instructor, Mukesh Kumar',
                            style:
                                TextStyle(fontSize: 14, color: theme.hintColor),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildDropdown(
                      'Country*',
                      countries,
                      selectedCountry,
                      (newValue) {
                        setState(() {
                          selectedCountry = newValue;
                          selectedState = null; // Reset state selection
                        });
                      },
                      textColor,
                    ),
                    const SizedBox(height: 12),
                    _buildDropdown(
                      'State*',
                      selectedCountry != null
                          ? statesByCountry[selectedCountry!] ?? []
                          : [],
                      selectedState,
                      (newValue) {
                        setState(() {
                          selectedState = newValue;
                        });
                      },
                      textColor,
                    ),
                    const SizedBox(height: 20),
                    Text(
                      'Order Summary:',
                      style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: textColor),
                    ),
                    const SizedBox(height: 8),
                    _buildSummaryRow('Course Amount:', '₹1000.00', textColor),
                    _buildSummaryRow('Discount:', '₹100.00', textColor),
                    _buildSummaryRow('Subtotal:', '₹900.00', textColor,
                        isBold: true),
                    const Divider(),
                    _buildSummaryRow('Total Payable:', '₹900.00', textColor,
                        isBold: true),
                    const SizedBox(height: 4),
                    Text('*Includes Taxes',
                        style: TextStyle(fontSize: 12, color: theme.hintColor)),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: isDark ? Colors.amber : Colors.yellow,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      onPressed: () {},
                      child: Text(
                        'Proceed to Pay ₹900.00',
                        style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.black),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Center(
                    child: Text(
                      'By proceeding you agree to our Terms, Privacy & Refund Policy',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 12, color: theme.hintColor),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDropdown(
    String label,
    List<String> items,
    String? value,
    ValueChanged<String?>? onChanged,
    Color textColor,
  ) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final borderColor =
        isDark ? Colors.white : Colors.black; // Set border color

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
              fontSize: 16, fontWeight: FontWeight.bold, color: textColor),
        ),
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(
          decoration: InputDecoration(
            border: OutlineInputBorder(
              borderSide: BorderSide(color: borderColor), // Set border color
            ),
            enabledBorder: OutlineInputBorder(
              borderSide:
                  BorderSide(color: borderColor), // Set enabled border color
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(
                  color: borderColor, width: 2), // Set focused border color
            ),
          ),
          value: value,
          items: items.map((String item) {
            return DropdownMenuItem(value: item, child: Text(item));
          }).toList(),
          onChanged: onChanged,
        ),
      ],
    );
  }

  Widget _buildSummaryRow(String title, String value, Color textColor,
      {bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(
                fontSize: 16,
                fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
                color: textColor),
          ),
          Text(
            value,
            style: TextStyle(
                fontSize: 16,
                fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
                color: textColor),
          ),
        ],
      ),
    );
  }
}
