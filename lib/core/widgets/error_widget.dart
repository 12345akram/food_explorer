// import 'package:flutter/material.dart';

// class AppErrorWidget extends StatelessWidget {
//   final String errorMessage;
//   final VoidCallback onRetry;

//   const AppErrorWidget({
//     super.key,
//     required this.errorMessage,
//     required this.onRetry,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Center(
//       child: Padding(
//         padding: const EdgeInsets.all(24.0),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             const Icon(
//               Icons.error_outline_rounded,
//               color: Colors.redAccent,
//               size: 64,
//             ),
//             const SizedBox(height: 16),
//             Text(
//               errorMessage,
//               textAlign: TextAlign.center,
//               style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
//             ),
//             const SizedBox(height: 20),
//             ElevatedButton.icon(
//               onPressed: onRetry,
//               icon: const Icon(Icons.refresh),
//               label: const Text('إعادة المحاولة'),
//               style: ElevatedButton.styleFrom(
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(8),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }