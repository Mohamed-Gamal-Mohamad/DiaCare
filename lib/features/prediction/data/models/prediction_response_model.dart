class PredictionResponseModel {
  final double riskScore;
  final String riskCategory;

  PredictionResponseModel({required this.riskScore, required this.riskCategory});

  factory PredictionResponseModel.fromJson(Map<String, dynamic> json) {
    // API returns: { "isSuccess": true, "data": { "riskScore": 0, "riskCategory": "..." } }
    final data = (json['data'] is Map<String, dynamic>)
        ? json['data'] as Map<String, dynamic>
        : json;
    return PredictionResponseModel(
      riskScore: (data['riskScore'] ?? data['risk_score'] ?? 0.0).toDouble(),
      riskCategory: data['riskCategory'] as String? ?? data['risk_category'] as String? ?? '',
    );
  }
}
