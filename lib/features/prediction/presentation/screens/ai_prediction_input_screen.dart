import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../logic/cubit/prediction_cubit.dart';
import '../../data/models/prediction_request_model.dart';
import '../../data/models/prediction_response_model.dart';

class AiPredictionInputScreen extends StatefulWidget {
  const AiPredictionInputScreen({super.key});

  @override
  State<AiPredictionInputScreen> createState() => _AiPredictionInputScreenState();
}

class _AiPredictionInputScreenState extends State<AiPredictionInputScreen> {
  final _formKey = GlobalKey<FormState>();

  final _bmiController = TextEditingController();
  final _bloodPressureController = TextEditingController();
  final _fastingGlucoseController = TextEditingController();
  final _insulinLevelController = TextEditingController();
  final _hba1cController = TextEditingController();
  final _cholesterolController = TextEditingController();
  final _triglyceridesController = TextEditingController();
  final _dailyCalorieController = TextEditingController();
  final _sugarIntakeController = TextEditingController();
  final _waistController = TextEditingController();

  int _familyHistory = 0;
  int _physicalActivity = 2;

  // نخزن النتيجة محلياً بدل ما نعمل Navigator.push
  PredictionResponseModel? _result;

  @override
  void dispose() {
    _bmiController.dispose();
    _bloodPressureController.dispose();
    _fastingGlucoseController.dispose();
    _insulinLevelController.dispose();
    _hba1cController.dispose();
    _cholesterolController.dispose();
    _triglyceridesController.dispose();
    _dailyCalorieController.dispose();
    _sugarIntakeController.dispose();
    _waistController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<PredictionCubit, PredictionState>(
      // listenWhen يمنع إعادة التشغيل لو الـ state نفسه اتبعت مرة تانية
      listenWhen: (prev, curr) => curr is PredictionSuccess || curr is PredictionFailure,
      listener: (context, state) {
        if (state is PredictionSuccess) {
          setState(() => _result = state.response);
        } else if (state is PredictionFailure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message)),
          );
        }
      },
      child: BlocBuilder<PredictionCubit, PredictionState>(
        builder: (context, state) {
          // لو عندنا نتيجة، نعرض شاشة النتيجة جوا نفس الـ widget
          if (_result != null) {
            return _ResultView(
              response: _result!,
              onReset: () {
                setState(() => _result = null);
                context.read<PredictionCubit>().reset();
              },
            );
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _sectionHeader(context, 'Primary Measurements'),
                  _field(_bmiController, 'BMI'),
                  _field(_bloodPressureController, 'Blood Pressure (mmHg)', isInt: true),
                  _field(_fastingGlucoseController, 'Fasting Glucose Level (mg/dL)', isInt: true),
                  _field(_insulinLevelController, 'Insulin Level (µU/mL)'),
                  _field(_hba1cController, 'HbA1c Level (%)'),
                  _field(_cholesterolController, 'Cholesterol Level (mg/dL)', isInt: true),
                  _field(_triglyceridesController, 'Triglycerides Level (mg/dL)', isInt: true),
                  _sectionHeader(context, 'Lifestyle & History'),
                  const SizedBox(height: 8),
                  DropdownButtonFormField<int>(
                    value: _physicalActivity,
                    decoration: InputDecoration(
                      labelText: 'Physical Activity Level',
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                    items: const [
                      DropdownMenuItem(value: 1, child: Text('Low')),
                      DropdownMenuItem(value: 2, child: Text('Medium')),
                      DropdownMenuItem(value: 3, child: Text('High')),
                    ],
                    onChanged: (val) {
                      if (val != null) setState(() => _physicalActivity = val);
                    },
                  ),
                  const SizedBox(height: 16),
                  _field(_dailyCalorieController, 'Daily Calorie Intake (kcal)', isInt: true),
                  _field(_sugarIntakeController, 'Sugar Intake (g/day)'),
                  _field(_waistController, 'Waist Circumference (cm)'),
                  const SizedBox(height: 8),
                  Card(
                    margin: EdgeInsets.zero,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    child: SwitchListTile(
                      title: const Text('Family History of Diabetes'),
                      subtitle: const Text('Do any close relatives have diabetes?'),
                      value: _familyHistory == 1,
                      onChanged: (val) => setState(() => _familyHistory = val ? 1 : 0),
                    ),
                  ),
                  const SizedBox(height: 32),
                  SizedBox(
                    width: double.infinity,
                    height: 54,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Theme.of(context).primaryColor,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      onPressed: state is PredictionLoading
                          ? null
                          : () {
                              if (_formKey.currentState!.validate()) {
                                context.read<PredictionCubit>().predictRisk(
                                      PredictionRequestModel(
                                        bmi: double.tryParse(_bmiController.text) ?? 0.0,
                                        bloodPressure: int.tryParse(_bloodPressureController.text) ?? 0,
                                        fastingGlucoseLevel: int.tryParse(_fastingGlucoseController.text) ?? 0,
                                        insulinLevel: double.tryParse(_insulinLevelController.text) ?? 0.0,
                                        hba1cLevel: double.tryParse(_hba1cController.text) ?? 0.0,
                                        cholesterolLevel: int.tryParse(_cholesterolController.text) ?? 0,
                                        triglyceridesLevel: int.tryParse(_triglyceridesController.text) ?? 0,
                                        physicalActivityLevel: _physicalActivity,
                                        dailyCalorieIntake: int.tryParse(_dailyCalorieController.text) ?? 0,
                                        sugarIntakeGramsPerDay: double.tryParse(_sugarIntakeController.text) ?? 0.0,
                                        familyHistoryDiabetes: _familyHistory,
                                        waistCircumferenceCm: double.tryParse(_waistController.text) ?? 0.0,
                                      ),
                                    );
                              }
                            },
                      child: state is PredictionLoading
                          ? const CircularProgressIndicator(color: Colors.white)
                          : const Text('Calculate Risk', style: TextStyle(fontSize: 18)),
                    ),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _sectionHeader(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.only(top: 24, bottom: 12),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.bold,
          color: Theme.of(context).primaryColor,
          letterSpacing: 0.5,
        ),
      ),
    );
  }

  Widget _field(TextEditingController controller, String label, {bool isInt = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: controller,
        keyboardType: isInt ? TextInputType.number : const TextInputType.numberWithOptions(decimal: true),
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        ),
        validator: (val) => (val == null || val.isEmpty) ? 'Required' : null,
      ),
    );
  }
}

// ============================================================
// شاشة النتيجة كـ widget داخلي — مفيش Navigator.push خالص
// ============================================================
class _ResultView extends StatelessWidget {
  final PredictionResponseModel response;
  final VoidCallback onReset;

  const _ResultView({required this.response, required this.onReset});

  Color _getRiskColor(double score) {
    if (score < 30) return const Color(0xFF4CAF50);
    if (score < 60) return const Color(0xFFFF9800);
    return const Color(0xFFF44336);
  }

  IconData _getRiskIcon(double score) {
    if (score < 30) return Icons.check_circle_outline;
    if (score < 60) return Icons.warning_amber_outlined;
    return Icons.dangerous_outlined;
  }

  String _getRiskMessage(double score) {
    if (score < 30) {
      return 'Your results indicate a low risk. Keep maintaining your healthy lifestyle! Regular check-ups are still recommended.';
    } else if (score < 60) {
      return 'Your results show a moderate risk level. Consider reviewing your diet, increasing physical activity, and consulting your doctor.';
    } else {
      return 'Your results indicate a high risk. Please consult a healthcare professional as soon as possible for a full evaluation.';
    }
  }

  @override
  Widget build(BuildContext context) {
    final primaryColor = Theme.of(context).primaryColor;
    final riskColor = _getRiskColor(response.riskScore);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: 24),
          Center(
            child: Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 220,
                  height: 220,
                  child: TweenAnimationBuilder<double>(
                    tween: Tween(begin: 0.0, end: response.riskScore / 100),
                    duration: const Duration(milliseconds: 1200),
                    curve: Curves.easeOut,
                    builder: (context, value, _) => CircularProgressIndicator(
                      value: value,
                      strokeWidth: 18,
                      backgroundColor: Colors.grey.withAlpha(40),
                      valueColor: AlwaysStoppedAnimation<Color>(riskColor),
                      strokeCap: StrokeCap.round,
                    ),
                  ),
                ),
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(_getRiskIcon(response.riskScore), size: 36, color: riskColor),
                    const SizedBox(height: 4),
                    TweenAnimationBuilder<double>(
                      tween: Tween(begin: 0.0, end: response.riskScore),
                      duration: const Duration(milliseconds: 1200),
                      curve: Curves.easeOut,
                      builder: (context, value, _) => Text(
                        '${value.toStringAsFixed(1)}%',
                        style: TextStyle(
                          fontSize: 40,
                          fontWeight: FontWeight.bold,
                          color: riskColor,
                        ),
                      ),
                    ),
                    Text(
                      'Risk Score',
                      style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 32),
          Center(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
              decoration: BoxDecoration(
                color: riskColor.withAlpha(30),
                borderRadius: BorderRadius.circular(50),
                border: Border.all(color: riskColor.withAlpha(80)),
              ),
              child: Text(
                response.riskCategory.isEmpty ? 'Assessment Complete' : response.riskCategory,
                style: TextStyle(
                  color: riskColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
          ),
          const SizedBox(height: 32),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withAlpha(20),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.info_outline, color: primaryColor, size: 20),
                    const SizedBox(width: 8),
                    Text(
                      'What this means',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: primaryColor,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  _getRiskMessage(response.riskScore),
                  style: TextStyle(
                    fontSize: 15,
                    color: isDark ? Colors.white70 : Colors.black87,
                    height: 1.6,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 40),
          ElevatedButton.icon(
            onPressed: onReset,
            icon: const Icon(Icons.refresh),
            label: const Text('Take Another Assessment'),
            style: ElevatedButton.styleFrom(
              backgroundColor: primaryColor,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}
