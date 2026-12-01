# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:Maintenance
Feature: Maintenance
  Operations found in the code: GET /settings/maintenance, POST /settings/maintenance/send-test-email.

  # evidence: ev-1cfa6cfbb1 routes/web.php:235
  @query:ListMaintenances @confidence:strong
  Scenario: List the maintenances
    # evidence: ev-c5c2410d7e routes/web.php:235
    Given a signed-in user
    # evidence: ev-1cfa6cfbb1 routes/web.php:235
    When the user lists the maintenances
    # evidence: ev-f949252728 routes/web.php:235
    Then the maintenances are returned

  # evidence: ev-1cfa6cfbb1 routes/web.php:235
  @query:ListMaintenances @confidence:strong
  Scenario: An unauthenticated user cannot list the maintenances
    # evidence: ev-c5c2410d7e routes/web.php:235
    Given a user who is not signed in
    # evidence: ev-1cfa6cfbb1 routes/web.php:235
    When the user lists the maintenances
    # evidence: ev-c5c2410d7e routes/web.php:235
    Then the request is denied as unauthorized

  # evidence: ev-886fa6a767 routes/web.php:237
  @command:SendTestEmail @confidence:strong
  Scenario: Send a test email
    # evidence: ev-dcb8fdf8e8 routes/web.php:237
    Given a signed-in user
    # evidence: ev-886fa6a767 routes/web.php:237
    When the user sends a test email
    # evidence: ev-0f8f933847 routes/web.php:237
    Then the test email is sent

  # evidence: ev-886fa6a767 routes/web.php:237
  @command:SendTestEmail @confidence:strong
  Scenario: An unauthenticated user cannot send a test email
    # evidence: ev-dcb8fdf8e8 routes/web.php:237
    Given a user who is not signed in
    # evidence: ev-886fa6a767 routes/web.php:237
    When the user sends a test email
    # evidence: ev-dcb8fdf8e8 routes/web.php:237
    Then the request is denied as unauthorized
