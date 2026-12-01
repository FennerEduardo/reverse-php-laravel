# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:Mfa
Feature: Mfa
  Operations found in the code: DELETE /mfa/{method}/remove, GET /mfa/setup, GET /mfa/verify.

  # evidence: ev-181789a468 routes/web.php:340
  @command:DeleteMfa @confidence:strong
  Scenario: Delete the mfa
    # evidence: ev-82355073c6 routes/web.php:340
    Given a signed-in user
    # evidence: ev-181789a468 routes/web.php:340
    And an existing mfa
    # evidence: ev-181789a468 routes/web.php:340
    When the user deletes the mfa
    # evidence: ev-e14005fe98 routes/web.php:340
    Then the mfa is deleted

  # evidence: ev-181789a468 routes/web.php:340
  @command:DeleteMfa @confidence:strong
  Scenario: An unauthenticated user cannot delete the mfa
    # evidence: ev-82355073c6 routes/web.php:340
    Given a user who is not signed in
    # evidence: ev-181789a468 routes/web.php:340
    When the user deletes the mfa
    # evidence: ev-82355073c6 routes/web.php:340
    Then the request is denied as unauthorized

  # evidence: ev-0356311b59 routes/web.php:329
  @query:ListMfas @confidence:inferred
  Scenario: List the mfas
    # evidence: ev-0356311b59 routes/web.php:329
    When the user lists the mfas
    # evidence: ev-65147e457d routes/web.php:329
    Then the mfas are returned

  # evidence: ev-4fcda681a0 routes/web.php:336
  @query:VerifyMfa @confidence:inferred
  Scenario: Verify a mfa
    # evidence: ev-4fcda681a0 routes/web.php:336
    When the user verifies a mfa
    # evidence: ev-79dc333596 routes/web.php:336
    Then the mfa is returned
