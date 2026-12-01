# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:ResetPassword
Feature: ResetPassword
  Operations found in the code: POST /password/reset, GET /password/reset/{token}.

  # evidence: ev-ad07ca3687 routes/web.php:387
  @command:ResetResetPassword @confidence:inferred
  Scenario: Reset a reset password
    # evidence: ev-ad07ca3687 routes/web.php:387
    When the user resets a reset password
    # evidence: ev-b50451d944 routes/web.php:387
    Then the reset password is reseted

  # evidence: ev-dde9b0fef8 routes/web.php:386
  @query:ShowResetResetPasswordForm @confidence:inferred
  Scenario: Show the reset reset password form
    # evidence: ev-dde9b0fef8 routes/web.php:386
    Given an existing reset reset password form
    # evidence: ev-dde9b0fef8 routes/web.php:386
    When the user shows the reset reset password form
    # evidence: ev-b0fde93c49 routes/web.php:386
    Then the reset reset password form is returned
