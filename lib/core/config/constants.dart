/// App-wide constants.
class AppConstants {
  AppConstants._();

  /// Supported user roles.
  static const String roleFarmer = 'farmer';
  static const String roleBuyer = 'buyer';
  static const String roleAdmin = 'admin';

  /// Auction statuses.
  static const String auctionOpen = 'open';
  static const String auctionClosed = 'closed';
  static const String auctionCancelled = 'cancelled';

  /// Order statuses.
  static const String orderPending = 'pending';
  static const String orderConfirmed = 'confirmed';
  static const String orderShipped = 'shipped';
  static const String orderDelivered = 'delivered';
  static const String orderCancelled = 'cancelled';

  /// Default page size for paginated lists.
  static const int defaultPageSize = 20;
}
