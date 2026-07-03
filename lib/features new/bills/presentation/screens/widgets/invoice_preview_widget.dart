import 'package:flutter/material.dart';
import 'package:isd_application/core/constants/my_font.dart';
import 'package:isd_application/features%20new/bills/presentation/screens/invoice_full_screen.dart';

class InvoicePreviewWidget extends StatelessWidget {
  const InvoicePreviewWidget({super.key, required this.invoiceUrl});
  final String invoiceUrl;

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 4,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Invoice Document',
          style: myFont.copyWith(fontWeight: FontWeight.w600),
        ),

        Stack(
          children: [
            Hero(
              tag: 'invoice',
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(
                  frameBuilder: (
                    context,
                    child,
                    frame,
                    wasSynchronouslyLoaded,
                  ) {
                    if (wasSynchronouslyLoaded) return child;
                    return AnimatedOpacity(
                      opacity: frame == null ? 0 : 1,
                      duration: const Duration(milliseconds: 300),
                      child: child,
                    );
                  },
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      color: Colors.grey.shade200,
                      alignment: Alignment.center,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.broken_image_outlined, color: Colors.grey),
                          SizedBox(height: 4),
                          Text(error.toString()),
                        ],
                      ),
                    );
                  },
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) {
                      return child;
                    }
                    final total = loadingProgress.expectedTotalBytes;
                    return SizedBox(
                      height: 100,
                      child: Center(
                        child: CircularProgressIndicator(
                          value:
                              total != null
                                  ? loadingProgress.cumulativeBytesLoaded /
                                      total
                                  : null,
                        ),
                      ),
                    );
                  },
                  invoiceUrl,

                  fit: BoxFit.cover,
                ),
              ),
            ),
            Positioned(
              top: 6,
              right: 6,
              child: IconButton(
                iconSize: 24,
                style: FilledButton.styleFrom(
                  backgroundColor: Colors.black.withValues(alpha: 0.4),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => InvoiceFullScreen(url: invoiceUrl),
                    ),
                  );
                },
                icon: Icon(Icons.open_in_full_rounded, color: Colors.white),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
