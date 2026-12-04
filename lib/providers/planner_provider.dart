
import 'package:flutter/material.dart';

import '../models/planner_model.dart';
import '../services/database_service.dart';

class PlannerProvider extends ChangeNotifier {

  final List<PlannerModel> _plans = [];

  bool _isLoaded = false;

  bool get isLoaded => _isLoaded;

  // get all scheduled plans
  List<PlannerModel> get plans {
    return List.unmodifiable(_plans);
  }

  // get total scheduled outfits
  int get totalPlans => _plans.length;

  Future<void> loadPlans() async {

    final savedPlans =
        await DatabaseService.instance.getAllPlans();

    _plans
      ..clear()
      ..addAll(savedPlans);

    _isLoaded = true;

    notifyListeners();
  }

  // save a scheduled outfit to SQLite
  Future<void> addPlan(PlannerModel plan) async {

    await DatabaseService.instance.insertPlan(plan);

    _plans.add(plan);

    notifyListeners();
  }

  List<PlannerModel> getPlansForDate(DateTime date) {

    return _plans.where((plan) {

      return DateUtils.isSameDay(
        plan.scheduledDate,
        date,
      );

    }).toList();
  }

  bool hasPlansOnDate(DateTime date) {

    return getPlansForDate(date).isNotEmpty;
  }

  // delete scheduled outfit from SQLite
  Future<void> deletePlan(String id) async {

    await DatabaseService.instance.deletePlan(id);

    _plans.removeWhere(
      (plan) => plan.id == id,
    );

    notifyListeners();
  }

  // remove all scheduled outfits
  Future<void> clearPlans() async {

    await DatabaseService.instance.clearPlans();

    _plans.clear();

    notifyListeners();
  }

}
