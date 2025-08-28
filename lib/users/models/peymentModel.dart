class PaymentModel {
  String? sId;
  String? orderId;
  double? amount;
  String? paymentMethod;
  String? transaction;
  bool? isPaid;
  String? paymentDate;
  String? createdAt;
  String? updatedAt;
  int? iV;

  PaymentModel({
    this.sId,
    this.orderId,
    this.amount,
    this.paymentMethod,
    this.transaction,
    this.isPaid,
    this.paymentDate,
    this.createdAt,
    this.updatedAt,
    this.iV,
  });

  PaymentModel.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    orderId = json['orderId'];
    amount = json['amount'];
    paymentMethod = json['paymentMethod'];
    transaction = json['transaction'];
    isPaid = json['isPaid'];
    paymentDate = json['paymentDate'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    iV = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['_id'] = this.sId;
    data['orderId'] = this.orderId;
    data['amount'] = this.amount;
    data['paymentMethod'] = this.paymentMethod;
    data['transaction'] = this.transaction;
    data['isPaid'] = this.isPaid;
    data['paymentDate'] = this.paymentDate;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['__v'] = this.iV;
    return data;
  }
}
