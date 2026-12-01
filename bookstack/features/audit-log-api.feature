# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:AuditLogApi
Feature: AuditLogApi
  Operations found in the code: GET /api/audit-log.

  # evidence: ev-531cb0e912 routes/api.php:72
  @query:ViewAuditLogPage @confidence:inferred
  Scenario: View the audit log page
    # evidence: ev-531cb0e912 routes/api.php:72
    When the user views the audit log page
    # evidence: ev-efe10c23ee routes/api.php:72
    Then the audit log page is returned
