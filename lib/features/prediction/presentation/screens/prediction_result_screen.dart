import 'package:flutter/material.dart';

class PredictionResultScreen extends StatelessWidget {
  final double riskScore;
  final String riskCategory;

  const PredictionResultScreen({
    super.key,
    required this.riskScore,
    required this.riskCategory,
  });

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

  String _getRiskMessage(String category, double score) {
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
    final riskColor = _getRiskColor(riskScore);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Prediction Result'),
        centerTitle: true,
        automaticallyImplyLeading: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 24),
            // Risk gauge
            Center(
              child: Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    width: 220,
                    height: 220,
                    child: TweenAnimationBuilder<double>(
                      tween: Tween(begin: 0.0, end: riskScore / 100),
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
                      Icon(_getRiskIcon(riskScore), size: 36, color: riskColor),
                      const SizedBox(height: 4),
                      TweenAnimationBuilder<double>(
                        tween: Tween(begin: 0.0, end: riskScore),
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
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            // Category chip
            Center(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
                decoration: BoxDecoration(
                  color: riskColor.withAlpha(30),
                  borderRadius: BorderRadius.circular(50),
                  border: Border.all(color: riskColor.withAlpha(80)),
                ),
                child: Text(
                  riskCategory.isEmpty ? 'Assessment Complete' : riskCategory,
                  style: TextStyle(
                    color: riskColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 32),
            // Message card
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
                    _getRiskMessage(riskCategory, riskScore),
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
            // Risk level bar
            _buildRiskBar(riskScore),
            const SizedBox(height: 40),
            ElevatedButton.icon(
              onPressed: () => Navigator.pop(context),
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
          ],
        ),
      ),
    );
  }

  Widget _buildRiskBar(double score) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Risk Level',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
        ),
        const SizedBox(height: 12),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Stack(
            children: [
              Container(
                height: 14,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF4CAF50), Color(0xFFFF9800), Color(0xFFF44336)],
                  ),
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              Positioned(
                left: (score / 100) * 280 - 7,
                child: Container(
                  width: 14,
                  height: 14,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    border: Border.all(color: _getRiskColor(score), width: 3),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 6),
        const Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Low', style: TextStyle(fontSize: 12, color: Color(0xFF4CAF50))),
            Text('Moderate', style: TextStyle(fontSize: 12, color: Color(0xFFFF9800))),
            Text('High', style: TextStyle(fontSize: 12, color: Color(0xFFF44336))),
          ],
        ),
      ],
    );
  }
}
