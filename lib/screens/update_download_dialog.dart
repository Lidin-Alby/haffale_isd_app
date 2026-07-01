// import 'dart:async';
// import 'dart:io';

// import 'package:dio/dio.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_app_installer/flutter_app_installer.dart';
// import 'package:isd_application/key.dart';
// import 'package:permission_handler/permission_handler.dart';

// class UpdateDownloadDialog extends StatefulWidget {
//   const UpdateDownloadDialog({super.key, required this.releaseData});
//   final dynamic releaseData;

//   @override
//   State<UpdateDownloadDialog> createState() => _UpdateDownloadDialogState();
// }

// class _UpdateDownloadDialogState extends State<UpdateDownloadDialog> {
//   dynamic releaseData;
//   final StreamController<double> _progressController =
//       StreamController<double>();
//   Stream<double> get progressStream => _progressController.stream;
//   bool downloading = false;
//   late final String path;
//   @override
//   void initState() {
//     releaseData = widget.releaseData;
//     super.initState();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return AlertDialog(
//       title: Text('Update Available'),
//       content: Text('A new version is available'),
//       actions: [
//         if (downloading)
//           StreamBuilder(
//             stream: progressStream,
//             builder: (context, snapshot) {
//               if (snapshot.hasData) {
//                 return Column(
//                   crossAxisAlignment: CrossAxisAlignment.end,
//                   children: [
//                     LinearProgressIndicator(
//                       value: snapshot.data,
//                       backgroundColor: Colors.grey,
//                     ),
//                     Text('${(snapshot.data! * 100).toStringAsFixed(1)}%'),
//                     if (snapshot.data == 1.0)
//                       TextButton(
//                         onPressed: () {
//                           final FlutterAppInstaller flutterAppInstaller =
//                               FlutterAppInstaller();
//                           flutterAppInstaller.installApk(filePath: path);
//                         },
//                         child: Text('Install'),
//                       ),
//                   ],
//                 );
//               }

//               return LinearProgressIndicator(
//                 // value: null,
//                 backgroundColor: Colors.grey,
//               );
//             },
//           ),
//         if (!downloading)
//           Row(
//             mainAxisAlignment: MainAxisAlignment.end,
//             spacing: 8,
//             children: [
//               OutlinedButton(
//                 onPressed: () => Navigator.pop(context),
//                 child: Text('Cancel'),
//               ),
//               FilledButton(
//                 onPressed: () async {
//                   if (Platform.isAndroid) {
//                     var status =
//                         await Permission.manageExternalStorage.request();

//                     if (!status.isGranted) {
//                       print("Permission denied to access storage.");
//                       return;
//                     }
//                   }
//                   setState(() {
//                     downloading = true;
//                   });
//                   String latestVersion = releaseData['tag_name'];

//                   Dio dio = Dio();
//                   path =
//                       '/storage/emulated/0/Download/Hafele-ISD-v$latestVersion.apk';
//                   final String assetUrl = releaseData['assets'][0]['url'];

//                   // Total size of the asset
//                   final int totalSize = releaseData['assets'][0]['size'];

//                   try {
//                     // Use dio.get() with stream response type
//                     var response = await dio.get(
//                       assetUrl,
//                       options: Options(
//                         headers: {
//                           'Authorization': 'token $GITHUB_TOKEN',
//                           'Accept': 'application/octet-stream',
//                         },
//                         responseType:
//                             ResponseType.stream, // Crucial for getting progress
//                       ),
//                     );

//                     // Listen to the stream and write to file
//                     File file = File(path);
//                     var sink = file.openWrite();
//                     num receivedBytes = 0;

//                     await for (var chunk in response.data.stream) {
//                       receivedBytes += chunk.length;
//                       sink.add(chunk);

//                       // Calculate and emit progress
//                       double progress = receivedBytes / totalSize;

//                       _progressController.add(progress);
//                     }

//                     await sink.close();
//                     print('Download successful!');
//                   } catch (e) {
//                     print('Download failed: $e');
//                   }
//                 },
//                 child: Text('Download'),
//               ),
//             ],
//           ),
//       ],
//     );
//   }
// }
