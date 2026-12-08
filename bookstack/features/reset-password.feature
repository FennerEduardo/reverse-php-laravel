# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:ResetPassword
Feature: ResetPassword
  Operations found in the code: POST /password/reset, GET /password/reset/{token}.

  # evidence: ev-ad07ca3687 routes/web.php:387
  @command:ResetPassword @confidence:inferred
  Scenario: Reset a password
    # evidence: ev-0b03d91e04 app/Access/Controllers/ResetPasswordController.php:41, ev-ad07ca3687 routes/web.php:387
    When the user resets a password with
      | field    | rules           |
      | token    | required        |
      | email    | required, email |
      | password | required        |
    # evidence: ev-b50451d944 routes/web.php:387
    Then the password is reset

  # evidence: ev-ad07ca3687 routes/web.php:387
  @command:ResetPassword @confidence:strong
  Scenario Outline: Reseting a password is rejected when a field is invalid
    # evidence: ev-ad07ca3687 routes/web.php:387
    When the user resets a password
    # evidence: ev-290e2a8b7c app/Access/Controllers/ResetPasswordController.php:46, ev-42327d6575 app/Access/Controllers/ResetPasswordController.php:44, ev-9bd77ef71b app/Access/Controllers/ResetPasswordController.php:45, ev-9c1fec92a9 app/Access/Controllers/ResetPasswordController.php:45
    Then the request is rejected because the <field> is <problem>

    Examples:
      | field    | problem           |
      # evidence: ev-9bd77ef71b app/Access/Controllers/ResetPasswordController.php:45
      | email    | missing           |
      # evidence: ev-9c1fec92a9 app/Access/Controllers/ResetPasswordController.php:45
      | email    | not a valid email |
      # evidence: ev-290e2a8b7c app/Access/Controllers/ResetPasswordController.php:46
      | password | missing           |
      # evidence: ev-42327d6575 app/Access/Controllers/ResetPasswordController.php:44
      | token    | missing           |

  # evidence: ev-dde9b0fef8 routes/web.php:386
  @query:ShowResetResetPasswordForm @confidence:inferred
  Scenario: Show the reset reset password form
    # evidence: ev-dde9b0fef8 routes/web.php:386
    Given an existing reset password
    # evidence: ev-dde9b0fef8 routes/web.php:386
    When the user shows the reset reset password form
    # evidence: ev-b0fde93c49 routes/web.php:386
    Then the reset reset password form is returned
