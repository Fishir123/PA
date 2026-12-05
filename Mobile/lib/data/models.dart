import '../core/widgets/sarong_widgets.dart';

enum InferenceStateType { normal, conflict, fallback }

enum TimelineNodeStatus { done, active, pending }

class TimelineItem {
  final String title;
  final String? time;
  final String? date;
  final String description;
  final TimelineNodeStatus status;

  const TimelineItem({
    required this.title,
    this.time,
    this.date,
    required this.description,
    required this.status,
  });
}

class RuleStep {
  final String label;
  final String ifCondition;
  final String thenResult;

  const RuleStep({
    required this.label,
    required this.ifCondition,
    required this.thenResult,
  });
}

class ConflictCandidate {
  final String ruleLabel;
  final String candidateTitle;
  final String ruleExpression;

  const ConflictCandidate({
    required this.ruleLabel,
    required this.candidateTitle,
    required this.ruleExpression,
  });
}

class StageNote {
  final String title;
  final String statusLabel;
  final String dateAndActor;
  final String note;

  const StageNote({
    required this.title,
    required this.statusLabel,
    required this.dateAndActor,
    required this.note,
  });
}

class ConsultationTicket {
  final String ticketNumber;
  final String category;
  final String title;
  final String description;
  final String chronology;
  final String? attachmentName;
  final String? attachmentSize;
  final String date;
  final String submittedAtTime;
  final String deadlineDate;
  final String responseDeadline;
  final String actualResponseTime;
  final String slaRemaining;
  final String slaSummaryLabel;
  final String slaStatusText;
  final SarongBadgeVariant slaBadgeVariant;
  final String slaBadgeLabel;
  final String priority;
  final String statusLabel;
  final String historyChipGroup; // Menunggu, Diproses, Selesai, Ditolak
  final SarongBadgeVariant statusVariant;
  final int progressStep5; // 1..5 for Beranda card
  final int progressStage6; // 1..6 for Monitoring Tindak Lanjut
  final String currentStageName;
  final InferenceStateType inferenceState;
  final String recommendedIrban;
  final String recommendationVerificationStatus;
  final String initialFact;
  final List<RuleStep> ruleSteps;
  final String finalInferenceResult;
  final List<ConflictCandidate> conflictCandidates;
  final String followUpTitle;
  final String followUpDescription;
  final String followUpStatus;
  final List<StageNote> stageNotes;
  final List<TimelineItem> timeline;
  final String applicantName;
  final String applicantUnit;
  final String? adminOverrideReason;

  const ConsultationTicket({
    required this.ticketNumber,
    required this.category,
    required this.title,
    required this.description,
    required this.chronology,
    this.attachmentName,
    this.attachmentSize,
    required this.date,
    required this.submittedAtTime,
    required this.deadlineDate,
    required this.responseDeadline,
    required this.actualResponseTime,
    required this.slaRemaining,
    required this.slaSummaryLabel,
    required this.slaStatusText,
    required this.slaBadgeVariant,
    required this.slaBadgeLabel,
    required this.priority,
    required this.statusLabel,
    required this.historyChipGroup,
    required this.statusVariant,
    required this.progressStep5,
    required this.progressStage6,
    required this.currentStageName,
    required this.inferenceState,
    required this.recommendedIrban,
    required this.recommendationVerificationStatus,
    required this.initialFact,
    required this.ruleSteps,
    required this.finalInferenceResult,
    required this.conflictCandidates,
    required this.followUpTitle,
    required this.followUpDescription,
    required this.followUpStatus,
    required this.stageNotes,
    required this.timeline,
    required this.applicantName,
    required this.applicantUnit,
    this.adminOverrideReason,
  });

  ConsultationTicket copyWith({
    String? statusLabel,
    String? historyChipGroup,
    SarongBadgeVariant? statusVariant,
    int? progressStep5,
    int? progressStage6,
    String? currentStageName,
    InferenceStateType? inferenceState,
    String? recommendedIrban,
    String? recommendationVerificationStatus,
    List<StageNote>? stageNotes,
    List<TimelineItem>? timeline,
    String? adminOverrideReason,
  }) {
    return ConsultationTicket(
      ticketNumber: ticketNumber,
      category: category,
      title: title,
      description: description,
      chronology: chronology,
      attachmentName: attachmentName,
      attachmentSize: attachmentSize,
      date: date,
      submittedAtTime: submittedAtTime,
      deadlineDate: deadlineDate,
      responseDeadline: responseDeadline,
      actualResponseTime: actualResponseTime,
      slaRemaining: slaRemaining,
      slaSummaryLabel: slaSummaryLabel,
      slaStatusText: slaStatusText,
      slaBadgeVariant: slaBadgeVariant,
      slaBadgeLabel: slaBadgeLabel,
      priority: priority,
      statusLabel: statusLabel ?? this.statusLabel,
      historyChipGroup: historyChipGroup ?? this.historyChipGroup,
      statusVariant: statusVariant ?? this.statusVariant,
      progressStep5: progressStep5 ?? this.progressStep5,
      progressStage6: progressStage6 ?? this.progressStage6,
      currentStageName: currentStageName ?? this.currentStageName,
      inferenceState: inferenceState ?? this.inferenceState,
      recommendedIrban: recommendedIrban ?? this.recommendedIrban,
      recommendationVerificationStatus: recommendationVerificationStatus ??
          this.recommendationVerificationStatus,
      initialFact: initialFact,
      ruleSteps: ruleSteps,
      finalInferenceResult: finalInferenceResult,
      conflictCandidates: conflictCandidates,
      followUpTitle: followUpTitle,
      followUpDescription: followUpDescription,
      followUpStatus: followUpStatus,
      stageNotes: stageNotes ?? this.stageNotes,
      timeline: timeline ?? this.timeline,
      applicantName: applicantName,
      applicantUnit: applicantUnit,
      adminOverrideReason: adminOverrideReason ?? this.adminOverrideReason,
    );
  }
}

class TeamMember {
  final String initials;
  final String name;
  final String role;
  final String badgeDomain;
  final String filterGroup; // Irban, Tim Pemeriksa, Lainnya
  final String description;
  final bool primaryAvatar;

  const TeamMember({
    required this.initials,
    required this.name,
    required this.role,
    required this.badgeDomain,
    required this.filterGroup,
    required this.description,
    this.primaryAvatar = false,
  });
}

enum NotificationTarget { detailTiket, rekomendasiIrban, tindakLanjut }

class AppNotificationItem {
  final String id;
  final String title;
  final String message;
  final String timestamp;
  final bool unread;
  final String ticketNumber;
  final NotificationTarget target;

  const AppNotificationItem({
    required this.id,
    required this.title,
    required this.message,
    required this.timestamp,
    required this.unread,
    required this.ticketNumber,
    required this.target,
  });

  AppNotificationItem copyWith({bool? unread}) {
    return AppNotificationItem(
      id: id,
      title: title,
      message: message,
      timestamp: timestamp,
      unread: unread ?? this.unread,
      ticketNumber: ticketNumber,
      target: target,
    );
  }
}

class UserProfile {
  final String initials;
  final String fullName;
  final String email;
  final String phone;
  final String unit;

  const UserProfile({
    required this.initials,
    required this.fullName,
    required this.email,
    required this.phone,
    required this.unit,
  });

  UserProfile copyWith({
    String? fullName,
    String? email,
    String? phone,
    String? unit,
  }) {
    final name = fullName ?? this.fullName;
    final parts = name.trim().split(RegExp(r'\s+'));
    final init = parts.length >= 2
        ? '${parts[0][0]}${parts[1][0]}'.toUpperCase()
        : (name.isNotEmpty ? name[0].toUpperCase() : 'SA');
    return UserProfile(
      initials: init,
      fullName: name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      unit: unit ?? this.unit,
    );
  }
}
