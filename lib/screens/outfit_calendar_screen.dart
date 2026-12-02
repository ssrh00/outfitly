
import 'package:flutter/material.dart';

import '../utils/app_colors.dart';
import 'add_clothing_screen.dart';

class OutfitCalendarScreen extends StatefulWidget {
  const OutfitCalendarScreen({super.key});

  @override
  State<OutfitCalendarScreen> createState() =>
      _OutfitCalendarScreenState();
}

class _OutfitCalendarScreenState
    extends State<OutfitCalendarScreen> {

  // current date selected
  DateTime selectedDate = DateTime.now();

  DateTime displayedMonth = DateTime.now();

  // temporary storage for planned outfits
  final Map<DateTime, List<String>> plannedOutfits = {};

  // get a date
  DateTime _dateOnly(DateTime date) {
    return DateTime(date.year, date.month, date.day);
  }

  // check whether a date has planned outfits
  bool _hasPlans(DateTime date) {
    return plannedOutfits[_dateOnly(date)]?.isNotEmpty ?? false;
  }

  final List<String> months = [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ];

  void _previousMonth() {
    setState(() {
      displayedMonth = DateTime(
        displayedMonth.year,
        displayedMonth.month - 1,
      );
    });
  }

  void _nextMonth() {
    setState(() {
      displayedMonth = DateTime(
        displayedMonth.year,
        displayedMonth.month + 1,
      );
    });
  }

  // calendar date
  void _selectDate(DateTime date) {
    setState(() {
      selectedDate = _dateOnly(date);
    });
  }

  // add new outfit
  void _addOutfitPlan() {

    final TextEditingController controller =
        TextEditingController();

    showDialog(
      context: context,

      builder: (dialogContext) {

        return AlertDialog(
          backgroundColor: AppColors.background,

          title: const Text(
            'Add Outfit Plan',
            style: TextStyle(
              color: AppColors.darkBrown,
              fontWeight: FontWeight.bold,
            ),
          ),

          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              Text(
                'Date: ${selectedDate.day}/${selectedDate.month}/${selectedDate.year}',
                style: const TextStyle(
                  color: AppColors.secondaryText,
                ),
              ),

              const SizedBox(height: 15),

              TextField(
                controller: controller,

                decoration: InputDecoration(
                  hintText: 'Enter outfit name',

                  filled: true,
                  fillColor: AppColors.white,

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ],
          ),

          actions: [

            TextButton(
              onPressed: () {
                controller.dispose();
                Navigator.pop(dialogContext);
              },

              child: const Text(
                'Cancel',
                style: TextStyle(
                  color: AppColors.secondaryText,
                ),
              ),
            ),

            ElevatedButton(
              onPressed: () {

                final outfitName = controller.text.trim();

                if (outfitName.isEmpty) {
                  return;
                }

                setState(() {

                  final date = _dateOnly(selectedDate);

                  plannedOutfits.putIfAbsent(
                    date,
                    () => [],
                  );

                  plannedOutfits[date]!.add(outfitName);
                });

                controller.dispose();
                Navigator.pop(dialogContext);
              },

              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.darkBrown,
                foregroundColor: AppColors.white,
              ),

              child: const Text('Add'),
            ),
          ],
        );
      },
    );
  }

  // delete outfit
  void _deleteOutfit(String outfitName) {

    setState(() {

      final date = _dateOnly(selectedDate);

      plannedOutfits[date]?.remove(outfitName);

      if (plannedOutfits[date]?.isEmpty ?? false) {
        plannedOutfits.remove(date);
      }
    });
  }

  @override
  Widget build(BuildContext context) {

    final firstDay = DateTime(
      displayedMonth.year,
      displayedMonth.month,
      1,
    );

    final daysInMonth = DateTime(
      displayedMonth.year,
      displayedMonth.month + 1,
      0,
    ).day;

    // monday = 0, sunday = 6.
    final startingWeekday = firstDay.weekday - 1;

    final totalCells = 42;

    final selectedPlans =
        plannedOutfits[_dateOnly(selectedDate)] ?? [];

    return Scaffold(

      appBar: AppBar(
        title: const Text(
          'Outfit Planner',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              const Text(
                'Plan Your Style',
                style: TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                  color: AppColors.darkBrown,
                ),
              ),

              const SizedBox(height: 6),

              const Text(
                'Organize your outfits for every occasion.',
                style: TextStyle(
                  fontSize: 13,
                  color: AppColors.secondaryText,
                ),
              ),

              const SizedBox(height: 25),

              Container(
                padding: const EdgeInsets.all(16),

                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(20),
                ),

                child: Column(
                  children: [

                    Row(
                      mainAxisAlignment:
                          MainAxisAlignment.spaceBetween,

                      children: [

                        IconButton(
                          onPressed: _previousMonth,
                          icon: const Icon(
                            Icons.chevron_left,
                            color: AppColors.darkBrown,
                          ),
                        ),

                        Text(
                          '${months[displayedMonth.month - 1]} ${displayedMonth.year}',

                          style: const TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                            color: AppColors.darkBrown,
                          ),
                        ),

                        IconButton(
                          onPressed: _nextMonth,
                          icon: const Icon(
                            Icons.chevron_right,
                            color: AppColors.darkBrown,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 15),

                    Row(
                      children: [
                        'Mon',
                        'Tue',
                        'Wed',
                        'Thu',
                        'Fri',
                        'Sat',
                        'Sun',
                      ].map((day) {

                        return Expanded(
                          child: Center(
                            child: Text(
                              day,

                              style: const TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                                color: AppColors.secondaryText,
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),

                    const SizedBox(height: 12),

                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),

                      itemCount: totalCells,

                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 7,
                        mainAxisSpacing: 8,
                        crossAxisSpacing: 4,
                        childAspectRatio: 0.85,
                      ),

                      itemBuilder: (context, index) {

                        final dayNumber =
                            index - startingWeekday + 1;

                        if (dayNumber < 1 ||
                            dayNumber > daysInMonth) {
                          return const SizedBox();
                        }

                        final date = DateTime(
                          displayedMonth.year,
                          displayedMonth.month,
                          dayNumber,
                        );

                        final isSelected =
                            _dateOnly(selectedDate) ==
                            _dateOnly(date);

                        final isToday =
                            _dateOnly(DateTime.now()) ==
                            _dateOnly(date);

                        final hasPlan = _hasPlans(date);

                        return GestureDetector(

                          onTap: () {
                            _selectDate(date);
                          },

                          child: Container(
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? AppColors.darkBrown
                                  : isToday
                                      ? AppColors.lightBeige
                                      : Colors.transparent,

                              borderRadius:
                                  BorderRadius.circular(10),
                            ),

                            child: Column(
                              mainAxisAlignment:
                                  MainAxisAlignment.center,

                              children: [

                                Text(
                                  '$dayNumber',

                                  style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: isSelected ||
                                            isToday
                                        ? FontWeight.bold
                                        : FontWeight.normal,

                                    color: isSelected
                                        ? AppColors.white
                                        : AppColors.darkBrown,
                                  ),
                                ),

                                const SizedBox(height: 4),

                                if (hasPlan)
                                  Container(
                                    width: 5,
                                    height: 5,

                                    decoration: BoxDecoration(
                                      color: isSelected
                                          ? AppColors.white
                                          : AppColors.accent,
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              Row(
                mainAxisAlignment:
                    MainAxisAlignment.spaceBetween,

                children: [

                  const Text(
                    'Scheduled Outfits',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.darkBrown,
                    ),
                  ),

                  Text(
                    '${selectedDate.day} ${months[selectedDate.month - 1]}',
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.secondaryText,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 15),

              if (selectedPlans.isEmpty)

                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(25),

                  decoration: BoxDecoration(
                    color: AppColors.lightBeige,
                    borderRadius: BorderRadius.circular(18),
                  ),

                  child: const Column(
                    children: [

                      Icon(
                        Icons.calendar_month_outlined,
                        size: 45,
                        color: AppColors.accent,
                      ),

                      SizedBox(height: 12),

                      Text(
                        'No outfits scheduled',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: AppColors.darkBrown,
                        ),
                      ),

                      SizedBox(height: 6),

                      Text(
                        'Add an outfit to plan your look for this day.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 12,
                          color: AppColors.secondaryText,
                        ),
                      ),
                    ],
                  ),
                )

              else

                ...selectedPlans.map((outfit) {

                  return Container(
                    margin: const EdgeInsets.only(bottom: 10),
                    padding: const EdgeInsets.all(15),

                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(15),
                    ),

                    child: Row(
                      children: [

                        const Icon(
                          Icons.checkroom,
                          color: AppColors.accent,
                          size: 28,
                        ),

                        const SizedBox(width: 12),

                        Expanded(
                          child: Text(
                            outfit,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: AppColors.darkBrown,
                            ),
                          ),
                        ),

                        IconButton(
                          onPressed: () {
                            _deleteOutfit(outfit);
                          },

                          icon: const Icon(
                            Icons.delete_outline,
                            color: AppColors.secondaryText,
                          ),
                        ),
                      ],
                    ),
                  );
                }),

              const SizedBox(height: 20),

              // add outfit button
              SizedBox(
                width: double.infinity,
                height: 55,

                child: ElevatedButton.icon(

                  onPressed: _addOutfitPlan,

                  icon: const Icon(Icons.add),

                  label: const Text(
                    'Add Outfit Plan',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.darkBrown,
                    foregroundColor: AppColors.white,

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
