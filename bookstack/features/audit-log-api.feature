# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:AuditLogApi
Feature: AuditLogApi
  Operations found in the code: GET /api/audit-log.

  # evidence: ev-531cb0e912 routes/api.php:72
  @query:ViewAuditLogPage @confidence:strong
  Scenario: View the audit log page
    # evidence: ev-6b0b8acedb app/Activity/Controllers/AuditLogApiController.php:21, ev-6b54770bcc app/Activity/Controllers/AuditLogApiController.php:20
    Given a signed-in user
    # evidence: ev-531cb0e912 routes/api.php:72
    When the user views the audit log page
    # evidence: ev-efe10c23ee routes/api.php:72
    Then the audit log page is returned

  # evidence: ev-531cb0e912 routes/api.php:72
  @query:ViewAuditLogPage @confidence:strong
  Scenario: A user without the settings-manage permission cannot view the audit log page
    # evidence: ev-6b0b8acedb app/Activity/Controllers/AuditLogApiController.php:21, ev-6b54770bcc app/Activity/Controllers/AuditLogApiController.php:20
    Given a user without the "settings-manage" permission
    # evidence: ev-531cb0e912 routes/api.php:72
    When the user views the audit log page
    # evidence: ev-6b0b8acedb app/Activity/Controllers/AuditLogApiController.php:21, ev-6b54770bcc app/Activity/Controllers/AuditLogApiController.php:20
    Then the request is denied as forbidden
