import 'package:flutter/material.dart';

class MyTabButton extends StatelessWidget {
  const MyTabButton({
    super.key,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            child: Ink(
              child: Column(
                children: [
                  Text(
                    label,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      // color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                  Container(
                    margin: EdgeInsets.only(top: 2),
                    height: 2,

                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(2),
                      border:
                          isSelected
                              ? Border(
                                bottom: BorderSide(
                                  // color: Theme.of(context).colorScheme.primary,
                                  width: 2,
                                ),
                              )
                              : null,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
