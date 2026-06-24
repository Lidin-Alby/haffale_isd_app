import 'package:flutter/material.dart';
import 'package:isd_application/core/constants/my_font.dart';
import 'package:isd_application/features%20new/dashboard_admin/presentation/widgets/dashed_widget.dart';
import 'package:isd_application/features%20new/dashboard_admin/presentation/widgets/my_container.dart';
import 'package:isd_application/features%20new/dashboard_admin/presentation/widgets/my_dropdown_field.dart';
import 'package:isd_application/features%20new/dashboard_admin/presentation/widgets/my_text_field.dart';

class NewBillScreen extends StatelessWidget {
  const NewBillScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('New Bill')),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            spacing: 24,
            children: [
              Container(
                padding: EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(
                    color: Theme.of(context).colorScheme.secondary,
                  ),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  spacing: 4,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Submission For',
                      style: myFont.copyWith(fontWeight: FontWeight.w500),
                    ),
                    Container(
                      padding: EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: Color(0xffF3F4F5),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Container(
                              alignment: Alignment.center,
                              padding: EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(6),
                                color: Theme.of(context).colorScheme.primary,
                              ),
                              child: Text(
                                'Myself',
                                style: myFont.copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                          Expanded(
                            child: Container(
                              alignment: Alignment.center,
                              padding: EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                'Spot',
                                style: myFont.copyWith(
                                  color: Color(0xff555F6D),
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 8),

                    MyTextField(
                      label: 'Spot Name',
                      placeholder: 'Enter person\'s name',
                    ),
                  ],
                ),
              ),
              MyContainer(
                child: Column(
                  spacing: 24,
                  children: [
                    MyTextField(
                      label: 'Invoice ID',
                      placeholder: 'e.g. INV-585-HIJ',
                    ),
                    MyTextField(label: 'Bill Date', placeholder: 'dd-MM-yyyy'),
                  ],
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Products',
                    style: myFont.copyWith(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      color: Color(0xffD6E0F1),
                    ),
                    child: Text(
                      '2 Items Added',
                      style: myFont.copyWith(fontSize: 12),
                    ),
                  ),
                ],
              ),
              Container(
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(
                    color: Theme.of(context).colorScheme.secondary,
                  ),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: IntrinsicHeight(
                  child: Row(
                    children: [
                      Container(
                        width: 6,
                        color: Theme.of(context).primaryColor,
                      ),

                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.all(24),
                          child: Column(
                            spacing: 24,
                            children: [
                              MyDropdownField(label: 'Category'),
                              MyDropdownField(label: 'Product'),
                              Row(
                                children: [
                                  Transform.scale(
                                    scale: 1.4,
                                    child: Checkbox(
                                      materialTapTargetSize:
                                          MaterialTapTargetSize.shrinkWrap,
                                      visualDensity: VisualDensity(
                                        horizontal: -4,
                                      ),
                                      value: true,
                                      onChanged: (value) {},
                                    ),
                                  ),
                                  SizedBox(width: 12),
                                  Text(
                                    'Aging',
                                    style: myFont.copyWith(
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  SizedBox(width: 32),
                                  Transform.scale(
                                    scale: 1.4,
                                    child: Checkbox(
                                      materialTapTargetSize:
                                          MaterialTapTargetSize.shrinkWrap,
                                      visualDensity: VisualDensity(
                                        horizontal: -4,
                                      ),
                                      value: false,
                                      onChanged: (value) {},
                                    ),
                                  ),
                                  SizedBox(width: 12),
                                  Text(
                                    'Combo',
                                    style: myFont.copyWith(
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                              Row(
                                spacing: 16,
                                children: [
                                  Expanded(
                                    child: MyTextField(
                                      label: 'Quantity',
                                      placeholder: '0.0',
                                    ),
                                  ),
                                  Expanded(
                                    child: MyTextField(
                                      label: 'Value',
                                      placeholder: '₹',
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              DashedWidget(
                borderRadius: 4,
                child: SizedBox(
                  width: double.infinity,
                  child: TextButton.icon(
                    onPressed: () {},
                    label: Text('Add another product'),
                    icon: Icon(Icons.add_circle_outline),
                  ),
                ),
              ),
              MyContainer(
                child: Column(
                  spacing: 24,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Receipt',
                      style: myFont.copyWith(fontWeight: FontWeight.w600),
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 48),
                      width: double.infinity,

                      height: 160,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(6),
                        color: Color(0xffC7C8C8),
                      ),
                      child: Column(
                        spacing: 8,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.receipt,
                            color: Color(0xff737686),
                            size: 32,
                          ),
                          Text(
                            textAlign: TextAlign.center,
                            'Capture or upload your receipt for verification',
                          ),
                        ],
                      ),
                    ),
                    Row(
                      spacing: 16,
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            style: OutlinedButton.styleFrom(
                              side: BorderSide(
                                color: Theme.of(context).colorScheme.secondary,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            onPressed: () {},
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                vertical: 16.0,
                              ),
                              child: Column(
                                spacing: 8,
                                children: [
                                  Icon(Icons.camera_alt),
                                  Text('Take Picture'),
                                ],
                              ),
                            ),
                          ),
                        ),
                        Expanded(
                          child: OutlinedButton(
                            style: OutlinedButton.styleFrom(
                              side: BorderSide(
                                color: Theme.of(context).colorScheme.secondary,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            onPressed: () {},
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                vertical: 16.0,
                              ),
                              child: Column(
                                spacing: 8,
                                children: [
                                  Icon(Icons.cloud_upload_rounded),
                                  Text('Upload Bill'),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(6),
                    ),
                    backgroundColor: Theme.of(context).colorScheme.primary,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () {},
                  label: Text('Save Bill'),
                  icon: Icon(Icons.check_circle),
                ),
              ),
              SizedBox(height: 75),
            ],
          ),
        ),
      ),
    );
  }
}
