import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/planner_model.dart';
import '../models/outfit_model.dart';

import '../providers/planner_provider.dart';
import '../providers/outfit_provider.dart';

import '../utils/app_colors.dart';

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

  // get a date
  DateTime _dateOnly(DateTime date) {
    return DateTime(date.year, date.month, date.day);
  }

  // check whether a date has planned outfits
  bool _hasPlans(DateTime date) {

    return context.read<PlannerProvider>()
        .hasPlansOnDate(_dateOnly(date));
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

  // add saved outfit to the selected calendar date
  void _addOutfitPlan() {

    // retrieve saved outfits
    final outfitProvider = context.read<OutfitProvider>();

    final availableOutfits = outfitProvider.outfits;

    if (availableOutfits.isEmpty) {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'No saved outfits available. Create an outfit first.',
          ),
        ),
      );

      return;
    }

    showModalBottomSheet<OutfitModel>(
      context: context,
      backgroundColor: AppColors.white,

      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(22),
        ),
      ),

      builder: (sheetContext) {

        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),

            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                const Text(
                  'Select an Outfit',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: AppColors.darkBrown,
                  ),
                ),

                const SizedBox(height: 6),

                Text(
                  'Schedule for ${selectedDate.day}/${selectedDate.month}/${selectedDate.year}',
                  style: const TextStyle(
                    fontSize: 13,
                    color: AppColors.secondaryText,
                  ),
                ),

                const SizedBox(height: 15),

                Flexible(
                  child: ListView.separated(
                    shrinkWrap: true,

                    itemCount: availableOutfits.length,

                    separatorBuilder: (context, index) {
                      return const Divider();
                    },

                    itemBuilder: (context, index) {

                      final outfit = availableOutfits[index];

                      return ListTile(

                        leading: CircleAvatar(
                          backgroundColor: AppColors.lightBeige,
                          child: const Icon(
                            Icons.checkroom,
                            color: AppColors.darkBrown,
                          ),
                        ),

                        title: Text(
                          outfit.name,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: AppColors.darkBrown,
                          ),
                        ),

                        subtitle: Text(
                          '${outfit.clothingIds.length} clothing items',
                        ),

                        trailing: const Icon(
                          Icons.add_circle_outline,
                          color: AppColors.accent,
                        ),

                        onTap: () {
                          Navigator.pop(sheetContext, outfit);
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    ).then((selectedOutfit) {

      if (selectedOutfit == null || !mounted) {
        return;
      }

      // create a new scheduled plan
      final newPlan = PlannerModel(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        outfitId: selectedOutfit.id,
        scheduledDate: _dateOnly(selectedDate),
      );

      // save through PlannerProvider
      context.read<PlannerProvider>().addPlan(newPlan);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            '${selectedOutfit.name} added to your planner!',
          ),
        ),
      );
    });
  }

  // delete a scheduled outfit
  void _deleteOutfit(PlannerModel plan) {

    context.read<PlannerProvider>().deletePlan(plan.id);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Outfit removed from planner.'),
      ),
    );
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

    // automatic calendar updates
    final plannerProvider = context.watch<PlannerProvider>();

    // saved outfit details
    final outfitProvider = context.watch<OutfitProvider>();

    final selectedPlans =
        plannerProvider.getPlansForDate(selectedDate);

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

                ...selectedPlans.map((plan) {

                  // Retrieve the actual saved outfit.
                  final outfit = outfitProvider.getOutfitById(
                    plan.outfitId,
                  );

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
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [

                              Text(
                                outfit?.name ?? 'Outfit unavailable',

                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.darkBrown,
                                ),
                              ),

                              if (outfit != null)
                                Text(
                                  '${outfit.clothingIds.length} clothing items',
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: AppColors.secondaryText,
                                  ),
                                ),
                            ],
                          ),
                        ),

                        // remove scheduled outfit
                        IconButton(
                          onPressed: () {
                            _deleteOutfit(plan);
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
            ],
          ),
        ),

            ),
            // button to add an outfit to the planner
            floatingActionButton: FloatingActionButton.extended(

              onPressed: _addOutfitPlan,

              backgroundColor: AppColors.darkBrown,
              foregroundColor: AppColors.white,

              icon: const Icon(Icons.add),

              label: const Text('Add Outfit Plan'),
            ),
            
    );
  }
}
