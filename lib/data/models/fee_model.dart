class FeeModel {
  final String id;
  final String studentId;
  final String studentName;
  final String feeType;
  final double amount;
  final DateTime dueDate;
  final DateTime? paidDate;
  final String status;
  final String paymentMethod;
  final String receiptNo;
  final double lateFee;
  final double discount;

  const FeeModel({
    required this.id,
    required this.studentId,
    required this.studentName,
    required this.feeType,
    required this.amount,
    required this.dueDate,
    this.paidDate,
    required this.status,
    this.paymentMethod = '',
    this.receiptNo = '',
    this.lateFee = 0.0,
    this.discount = 0.0,
  });

  bool get isPaid => status == 'Paid';
  bool get isPending => status == 'Pending';
  bool get isOverdue => status == 'Overdue';
  bool get isPartial => status == 'Partial';

  double get totalPayable => amount + lateFee - discount;

  bool get isDueDatePassed => DateTime.now().isAfter(dueDate);

  FeeModel copyWith({
    String? id,
    String? studentId,
    String? studentName,
    String? feeType,
    double? amount,
    DateTime? dueDate,
    DateTime? paidDate,
    String? status,
    String? paymentMethod,
    String? receiptNo,
    double? lateFee,
    double? discount,
  }) {
    return FeeModel(
      id: id ?? this.id,
      studentId: studentId ?? this.studentId,
      studentName: studentName ?? this.studentName,
      feeType: feeType ?? this.feeType,
      amount: amount ?? this.amount,
      dueDate: dueDate ?? this.dueDate,
      paidDate: paidDate ?? this.paidDate,
      status: status ?? this.status,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      receiptNo: receiptNo ?? this.receiptNo,
      lateFee: lateFee ?? this.lateFee,
      discount: discount ?? this.discount,
    );
  }
}
