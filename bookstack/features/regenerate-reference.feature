# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:RegenerateReference
Feature: RegenerateReference
  Operations found in the code: POST /settings/maintenance/regenerate-references.

  # evidence: ev-8129028990 routes/web.php:238
  @command:CreateRegenerateReference @confidence:strong
  Scenario: Create a regenerate reference
    # evidence: ev-6d7048f48e routes/web.php:238
    Given a signed-in user
    # evidence: ev-8129028990 routes/web.php:238
    When the user creates a regenerate reference
    # evidence: ev-da4903bb05 routes/web.php:238
    Then the regenerate reference is created

  # evidence: ev-8129028990 routes/web.php:238
  @command:CreateRegenerateReference @confidence:strong
  Scenario: An unauthenticated user cannot create a regenerate reference
    # evidence: ev-6d7048f48e routes/web.php:238
    Given a user who is not signed in
    # evidence: ev-8129028990 routes/web.php:238
    When the user creates a regenerate reference
    # evidence: ev-6d7048f48e routes/web.php:238
    Then the request is denied as unauthorized
