import 'package:flutter/material.dart';
import 'package:good_will/Core/Constant/appcolor.dart';

// class NotificationCard extends StatelessWidget {
//   const NotificationCard({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Appcolor.IightBlue,
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         elevation: 0,
//         title: const Text(
//           'Notifications',
//           style: TextStyle(
//             color: Colors.black,
//             fontWeight: FontWeight.w600,
//             fontSize: 20,
//           ),
//         ),
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
//           onPressed: () {},
//         ),
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             const Text(
//               'Recent',
//               style: TextStyle(
//                 fontSize: 18,
//                 fontWeight: FontWeight.w600,
//                 color: Colors.black,
//               ),
//             ),
//             const SizedBox(height: 12),

//             AppointmentNotificationCard(
//               doctorName: "Dr. Rishi",
//               date: "Tomorrow",
//               time: "10:30 AM",
//               isNew: true,
//             ),

//             AppointmentNotificationCard(
//               doctorName: "Dr. Vaamana",
//               date: "Dec 28",
//               time: "2:00 PM",
//               isNew: false,
//             ),

//             const SizedBox(height: 20),

//             const Text(
//               'Previous Orders',
//               style: TextStyle(
//                 fontSize: 18,
//                 fontWeight: FontWeight.w600,
//                 color: Colors.black,
//               ),
//             ),
//             const SizedBox(height: 12),

//             PurchaseNotificationCard(
//               productName: "OBH Combi",

//               quantity: 2,
//               price: "\$9.99",
//               date: "2 hours ago",
//             ),

//             PurchaseNotificationCard(
//               productName: "Panadol",

//               quantity: 1,
//               price: "\$19.99",
//               date: "Yesterday",
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

class AppointmentNotificationCard extends StatelessWidget {
  final String doctorName;
  final String date;
  final String time;
  final bool isNew;
  const AppointmentNotificationCard({
    Key? key,
    required this.doctorName,
    required this.date,
    required this.time,
    required this.isNew,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: Appcolor.Grey),
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        // boxShadow: [
        //   BoxShadow(
        //     color: Colors.black.withOpacity(0.05),
        //     blurRadius: 10,
        //     offset: const Offset(0, 2),
        //   ),
        // ],
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              // color: Appcolor.IightBlue,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.calendar_today,
              color: Appcolor.Blue,
              size: 24,
            ),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Appointment',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.black,
                        ),
                      ),
                    ),
                    if (isNew) ...[
                      Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          color: Appcolor.Blue,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ],
                  ],
                ),

                const SizedBox(height: 4),

                Text(
                  doctorName,
                  style: const TextStyle(fontSize: 14, color: Appcolor.Grey),
                ),

                const SizedBox(height: 8),

                Row(
                  children: [
                    Icon(Icons.access_time, size: 14, color: Appcolor.Grey),
                    const SizedBox(width: 4),
                    Text(
                      '$date at $time',
                      style: const TextStyle(
                        fontSize: 12,
                        color: Appcolor.Grey,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // const Icon(Icons.arrow_forward_ios, size: 16, color: Appcolor.Grey),
        ],
      ),
    );
  }
}

class PurchaseNotificationCard extends StatelessWidget {
  final String productName;
  final int quantity;
  final String price;
  final String date;

  const PurchaseNotificationCard({
    Key? key,
    required this.productName,
    required this.quantity,
    required this.price,
    required this.date,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: Appcolor.IightBlue,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.shopping_bag_outlined,
              color: Appcolor.Blue,
              size: 24,
            ),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        productName,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 4),

                Row(
                  children: [
                    Text(
                      'Qty: $quantity',
                      style: const TextStyle(
                        fontSize: 12,
                        color: Appcolor.Grey,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      price,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Appcolor.Blue,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 4),

                Text(
                  date,
                  style: const TextStyle(fontSize: 11, color: Appcolor.Grey),
                ),
              ],
            ),
          ),

          const Icon(Icons.arrow_forward_ios, size: 16, color: Appcolor.Grey),
        ],
      ),
    );
  }
}
