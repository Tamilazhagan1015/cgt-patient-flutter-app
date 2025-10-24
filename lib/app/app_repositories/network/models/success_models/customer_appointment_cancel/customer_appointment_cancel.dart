class AppointmentCancel {
  final List<dynamic>? argumentErrors;
  final int? errorCode;
  final String? errorMessage;
  final bool? isSuccess;
  final Appointment? appointment;

  AppointmentCancel({
    this.argumentErrors,
    this.errorCode,
    this.errorMessage,
    this.isSuccess,
    this.appointment,
  });

  factory AppointmentCancel.fromJson(Map<String, dynamic> json) {
    return AppointmentCancel(
      argumentErrors: json['ArgumentErrors'],
      errorCode: json['ErrorCode'],
      errorMessage: json['ErrorMessage'],
      isSuccess: json['IsSuccess'],
      appointment: json['Appointment'] != null
          ? Appointment.fromJson(json['Appointment'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'ArgumentErrors': argumentErrors,
      'ErrorCode': errorCode,
      'ErrorMessage': errorMessage,
      'IsSuccess': isSuccess,
      'Appointment': appointment?.toJson(),
    };
  }
}

class Appointment {
  // Add the appointment fields here as per the success response model you created earlier
  // Keeping this placeholder for now since the Appointment is null in this error response
  Appointment();

  factory Appointment.fromJson(Map<String, dynamic> json) {
    return Appointment();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}
