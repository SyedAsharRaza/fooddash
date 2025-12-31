
class Review {
  String id;
  String menuItemId;
  String customerName;
  double rating;
  String comment;
  DateTime reviewTime;

  Review({
    required this.id,
    required this.menuItemId,
    required this.customerName,
    required this.rating,
    required this.comment,
    required this.reviewTime,
  });
}