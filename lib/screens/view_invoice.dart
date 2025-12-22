import 'package:flutter/material.dart';

class ViewInvoice extends StatelessWidget {
  const ViewInvoice({super.key, required this.invoiceUrl});
  final String? invoiceUrl;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
      ),
      body:
          invoiceUrl == null
              ? Text(
                'No invoice available',
                style: TextStyle(color: Colors.white),
              )
              : Padding(
                padding: EdgeInsets.only(bottom: AppBar().preferredSize.height),
                child: Center(
                  child: InteractiveViewer(
                    child: Image.network(
                      invoiceUrl!,
                      loadingBuilder: (context, child, loadingProgress) {
                        if (loadingProgress == null) {
                          return child;
                        } else {
                          return Center(
                            child: CircularProgressIndicator(
                              color: Colors.white,
                              value:
                                  loadingProgress.cumulativeBytesLoaded /
                                  loadingProgress.expectedTotalBytes!,
                            ),
                          );
                        }
                      },
                      frameBuilder: (
                        context,
                        child,
                        frame,
                        wasSynchronouslyLoaded,
                      ) {
                        if (frame == null) {
                          return Center(
                            child: CircularProgressIndicator(
                              color: Colors.white,
                            ),
                          );
                        } else {
                          return child;
                        }
                      },
                    ),
                  ),
                ),
              ),
    );
  }
}
