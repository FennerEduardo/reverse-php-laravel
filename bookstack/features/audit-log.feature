# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:AuditLog
Feature: AuditLog
  Operations found in the code: GET /settings/audit.

  # evidence: ev-a6c63c1e5a routes/web.php:249
  @query:ListAuditLogs @confidence:strong
  Scenario: List the audit logs
    # evidence: ev-1953fb0807 app/Activity/Controllers/AuditLogController.php:18, ev-af64447436 app/Activity/Controllers/AuditLogController.php:17, ev-c9aa62f9c0 routes/web.php:249
    Given a signed-in user
    # evidence: ev-a6c63c1e5a routes/web.php:249
    When the user lists the audit logs
    # evidence: ev-a99d8f5a84 routes/web.php:249
    Then the audit logs are returned

  # evidence: ev-a6c63c1e5a routes/web.php:249
  @query:ListAuditLogs @confidence:strong
  Scenario: An unauthenticated user cannot list the audit logs
    # evidence: ev-c9aa62f9c0 routes/web.php:249
    Given a user who is not signed in
    # evidence: ev-a6c63c1e5a routes/web.php:249
    When the user lists the audit logs
    # evidence: ev-c9aa62f9c0 routes/web.php:249
    Then the request is denied as unauthorized

  # evidence: ev-a6c63c1e5a routes/web.php:249
  @query:ListAuditLogs @confidence:strong
  Scenario: A user without the settings-manage permission cannot list the audit logs
    # evidence: ev-1953fb0807 app/Activity/Controllers/AuditLogController.php:18, ev-af64447436 app/Activity/Controllers/AuditLogController.php:17
    Given a user without the "settings-manage" permission
    # evidence: ev-a6c63c1e5a routes/web.php:249
    When the user lists the audit logs
    # evidence: ev-1953fb0807 app/Activity/Controllers/AuditLogController.php:18, ev-af64447436 app/Activity/Controllers/AuditLogController.php:17
    Then the request is denied as forbidden
