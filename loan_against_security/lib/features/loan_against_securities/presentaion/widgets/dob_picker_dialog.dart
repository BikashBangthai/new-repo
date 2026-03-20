import 'package:flutter/material.dart';

class DobPickerDialog extends StatefulWidget {
  final DateTime initialDate;

  const DobPickerDialog({
    super.key,
    required this.initialDate,
  });

  @override
  State<DobPickerDialog> createState() => _DobPickerDialogState();
}

class _DobPickerDialogState extends State<DobPickerDialog> {
  late DateTime selectedDate;

  @override
  void initState() {
    super.initState();
    selectedDate = widget.initialDate;
  }

  String _weekday(DateTime date) {
    const days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    return days[date.weekday - 1];
  }

  String _month(DateTime date) {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    return months[date.month - 1];
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    // Responsive dimensions
    final dialogWidth = screenWidth * 0.92;
    // Use less height on short/narrow screens like S8+ (360x740)
    final heightRatio = screenHeight < 750 ? 0.46 : 0.52;
    final dialogHeight = screenHeight * heightRatio;

    // Clamp values for tablet / large screens
    final clampedWidth = dialogWidth.clamp(280.0, 520.0);
    final clampedHeight = dialogHeight.clamp(300.0, 460.0);

    // Left panel takes ~35% of dialog width on small screens, fixed 160 on large
    final leftPanelWidth = (clampedWidth * 0.35).clamp(100.0, 180.0);

    // S8+ is exactly 360px wide — treat <=360 as narrow
    final isNarrow = screenWidth <= 360;

    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      child: SizedBox(
        width: clampedWidth,
        height: clampedHeight,
        child: Row(
          children: [

            /// Left Blue Panel
            Container(
              width: leftPanelWidth,
              padding: EdgeInsets.all(isNarrow ? 12 : 16),
              decoration: const BoxDecoration(
                color: Color(0xFF0B2A5B),
                borderRadius: BorderRadius.horizontal(
                  left: Radius.circular(20),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Select date',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: isNarrow ? 10 : 12,
                    ),
                  ),
                  SizedBox(height: isNarrow ? 10 : 16),
                  Text(
                    '${_weekday(selectedDate)},',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: isNarrow ? 14 : 18,
                    ),
                  ),
                  const SizedBox(height: 4),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerLeft,
                    child: Text(
                      '${selectedDate.day} ${_month(selectedDate)}',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: isNarrow ? 22 : 30,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            /// Calendar Section
            Expanded(
              child: Column(
                children: [
                  Expanded(
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        return SizedBox(
                          width: constraints.maxWidth,
                          height: constraints.maxHeight,
                          child: Theme(
                            data: Theme.of(context).copyWith(
                              textTheme: Theme.of(context).textTheme.copyWith(
                                // Scale down calendar text on narrow screens (S8+)
                                bodySmall: TextStyle(
                                  fontSize: isNarrow ? 10 : 12,
                                ),
                                bodyMedium: TextStyle(
                                  fontSize: isNarrow ? 11 : 13,
                                ),
                                bodyLarge: TextStyle(
                                  fontSize: isNarrow ? 12 : 14,
                                ),
                              ),
                            ),
                            child: CalendarDatePicker(
                              initialDate: selectedDate,
                              firstDate: DateTime(1951),
                              lastDate: DateTime.now(),
                              onDateChanged: (date) {
                                setState(() {
                                  selectedDate = date;
                                });
                              },
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                  /// Action Buttons
                  Padding(
                    padding: const EdgeInsets.only(right: 8, bottom: 6),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          style: TextButton.styleFrom(
                            padding: EdgeInsets.symmetric(
                              horizontal: isNarrow ? 8 : 12,
                            ),
                          ),
                          child: Text(
                            'Cancel',
                            style: TextStyle(fontSize: isNarrow ? 12 : 14),
                          ),
                        ),
                        TextButton(
                          onPressed: () => Navigator.pop(context, selectedDate),
                          style: TextButton.styleFrom(
                            padding: EdgeInsets.symmetric(
                              horizontal: isNarrow ? 8 : 12,
                            ),
                          ),
                          child: Text(
                            'OK',
                            style: TextStyle(fontSize: isNarrow ? 12 : 14),
                          ),
                        ),
                        const SizedBox(width: 4),
                      ],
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
}