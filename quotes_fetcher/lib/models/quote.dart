class Quote {
  final String advice;

  Quote({required this.advice});

  factory Quote.fromJson(Map<String, dynamic> json) {
    return Quote(
      advice: json["slip"]['advice'],
    );
  }
}