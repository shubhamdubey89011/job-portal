class SubscriptionModel {
  final String planName;  
  final DateTime subscribedOn;
  final DateTime expiryDate;

  SubscriptionModel({
    required this.planName,
    required this.subscribedOn,
    required this.expiryDate,
  });

  Map<String, dynamic> toJson() {
    return {
      "planName": planName,
      "subscribedOn": subscribedOn.toIso8601String(),
      "expiryDate": expiryDate.toIso8601String(),
    };
  }

  factory SubscriptionModel.fromJson(Map<String, dynamic> json) {
    return SubscriptionModel(
      planName: json["planName"],
      subscribedOn: DateTime.parse(json["subscribedOn"]),
      expiryDate: DateTime.parse(json["expiryDate"]),
    );
  }
}
