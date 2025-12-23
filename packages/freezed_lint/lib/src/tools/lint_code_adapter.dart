import 'package:analyzer/error/error.dart';

class AnalyzerLintCode extends LintCode {
  final DiagnosticSeverity _severity;

  AnalyzerLintCode(dynamic code)
      : _severity = _mapSeverity(code.errorSeverity),
        super(
          code.name as String,
          code.problemMessage as String,
          correctionMessage: code.correctionMessage as String?,
        );

  @override
  DiagnosticSeverity get errorSeverity => _severity;

  static DiagnosticSeverity _mapSeverity(dynamic severity) {
    if (severity == null) return DiagnosticSeverity.INFO;
    final s = severity.toString();
    if (s.contains('ERROR')) return DiagnosticSeverity.ERROR;
    if (s.contains('WARNING')) return DiagnosticSeverity.WARNING;
    if (s.contains('INFO')) return DiagnosticSeverity.INFO;

    return DiagnosticSeverity.INFO;
  }
}
