import 'package:equatable/equatable.dart';

class UserOrder extends Equatable {
  final int? id;
  final DateTime? createdAt;
  final String? userName;
  final String? userEmail;
  final String? userPhoneNumber;
  final String? location;
  final String? place;
  final String? orderType;
  final String? order;
  final String? orderStatus;

  const UserOrder({
    this.id,
    this.createdAt,
    this.userName,
    this.userEmail,
    this.userPhoneNumber,
    this.location,
    this.place,
    this.orderType,
    this.order,
    this.orderStatus,
  });

  factory UserOrder.fromJson(Map<String, dynamic> json) => UserOrder(
        id: json['id'] as int?,
        createdAt: json['created_at'] == null
            ? null
            : DateTime.parse(json['created_at'] as String),
        userName: json['user_name'] as String?,
        userEmail: json['user_email'] as String?,
        userPhoneNumber: json['user_phone_number'] as String?,
        location: json['location'] as String?,
        place: json['place'] as String?,
        orderType: json['order_type'] as String?,
        order: json['order'] as String?,
        orderStatus: json['order_status'] as String?,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'created_at': createdAt?.toIso8601String(),
        'user_name': userName,
        'user_email': userEmail,
        'user_phone_number': userPhoneNumber,
        'location': location,
        'place': place,
        'order_type': orderType,
        'order': order,
        'order_status': orderStatus,
      };

  @override
  List<Object?> get props {
    return [
      id,
      createdAt,
      userName,
      userEmail,
      userPhoneNumber,
      location,
      place,
      orderType,
      order,
      orderStatus,
    ];
  }
}
