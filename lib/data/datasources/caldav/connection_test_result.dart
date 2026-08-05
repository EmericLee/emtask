/// 单步测试状态。
enum StepStatus {
  /// 未执行。
  pending,
  /// 成功。
  ok,
  /// 失败。
  fail,
  /// 跳过。
  skipped,
}

/// CalDAV 连接测试结果（分步）。
class ConnectionTestResult {
  ConnectionTestResult();

  bool success = false;

  /// 步骤1：GET /status.php 测试基础连通性。
  StepStatus step1Status = StepStatus.pending;
  int step1StatusCode = 0;

  /// 步骤2：PROPFIND 列出日历集合。
  StepStatus step2Status = StepStatus.pending;
  int step2CalendarCount = 0;

  /// 步骤3：REPORT 查询首个日历的 VTODO。
  StepStatus step3Status = StepStatus.pending;
  int step3VTodoCount = 0;

  /// 各步骤的错误信息（失败时填充，用于本地化展示）。
  String? step1Error;
  String? step2Error;
  String? step3Error;

  /// 各步骤的技术细节（日历列表、HTTP 响应体等，用于诊断展示）。
  String? step1Detail;
  String? step2Detail;
  String? step3Detail;

  /// 第一个支持 VTODO 的日历 HREF（供后续步骤使用）。
  String? firstCalendarHref;

  /// 总耗时（毫秒）。
  int elapsedMs = 0;
}
