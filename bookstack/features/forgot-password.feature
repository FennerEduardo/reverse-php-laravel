# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:ForgotPassword
Feature: ForgotPassword
  Operations found in the code: GET /password/email, POST /password/email.

  # evidence: ev-243da557b7 routes/web.php:382
  @query:GetLinkRequestForm @confidence:inferred
  Scenario: Retrieve the link request form
    # evidence: ev-243da557b7 routes/web.php:382
    When the user retrieves the link request form
    # evidence: ev-a0ccfd5e3e routes/web.php:382
    Then the link request form is returned

  # evidence: ev-2b24b0c9a2 routes/web.php:383
  @command:SendResetLinkEmail @confidence:inferred
  Scenario: Send a reset link email
    # evidence: ev-2b24b0c9a2 routes/web.php:383
    When the user sends a reset link email
    # evidence: ev-5bd637771e routes/web.php:383
    Then the reset link email is sent
