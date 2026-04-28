class PredictionRequestModel {
  final double bmi;
  final int bloodPressure;
  final int fastingGlucoseLevel;
  final double insulinLevel;
  final double hba1cLevel;
  final int cholesterolLevel;
  final int triglyceridesLevel;
  final int physicalActivityLevel;
  final int dailyCalorieIntake;
  final double sugarIntakeGramsPerDay;
  final int familyHistoryDiabetes;
  final double waistCircumferenceCm;

  PredictionRequestModel({
    required this.bmi,
    required this.bloodPressure,
    required this.fastingGlucoseLevel,
    required this.insulinLevel,
    required this.hba1cLevel,
    required this.cholesterolLevel,
    required this.triglyceridesLevel,
    required this.physicalActivityLevel,
    required this.dailyCalorieIntake,
    required this.sugarIntakeGramsPerDay,
    required this.familyHistoryDiabetes,
    required this.waistCircumferenceCm,
  });

  Map<String, dynamic> toJson() {
    return {
      'bmi': bmi,
      'blood_pressure': bloodPressure,
      'fasting_glucose_level': fastingGlucoseLevel,
      'insulin_level': insulinLevel,
      'HbA1c_level': hba1cLevel,
      'cholesterol_level': cholesterolLevel,
      'triglycerides_level': triglyceridesLevel,
      'physical_activity_level': physicalActivityLevel,
      'daily_calorie_intake': dailyCalorieIntake,
      'sugar_intake_grams_per_day': sugarIntakeGramsPerDay,
      'family_history_diabetes': familyHistoryDiabetes,
      'waist_circumference_cm': waistCircumferenceCm,
    };
  }
}
