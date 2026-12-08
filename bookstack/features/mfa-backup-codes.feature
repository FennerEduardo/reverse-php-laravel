# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:MfaBackupCodes
Feature: MfaBackupCodes
  Operations found in the code: POST /mfa/backup_codes/confirm, GET /mfa/backup_codes/generate, POST /mfa/backup_codes/verify.

  # evidence: ev-76e4a165f0 routes/web.php:333
  @command:ConfirmMfaBackupCodes @confidence:inferred
  Scenario: Confirm a mfa backup codes
    # evidence: ev-76e4a165f0 routes/web.php:333
    When the user confirms a mfa backup codes
    # evidence: ev-ac73316955 routes/web.php:333
    Then the mfa backup codes is confirmed

  # evidence: ev-c104c6a937 routes/web.php:332
  @query:GenerateMfaBackupCodes @confidence:inferred
  Scenario: Generate a mfa backup codes
    # evidence: ev-c104c6a937 routes/web.php:332
    When the user generates a mfa backup codes
    # evidence: ev-23f37f2c45 routes/web.php:332
    Then the mfa backup codes is returned

  # evidence: ev-f7c7da3a07 routes/web.php:338
  @command:ViewIfy @confidence:inferred
  Scenario: View the ify
    # evidence: ev-cb4884499b app/Access/Controllers/MfaBackupCodesController.php:77, ev-f7c7da3a07 routes/web.php:338
    When the user views the ify with
      | field | rules                   |
      | code  | required, min 8, max 12 |
    # evidence: ev-3b967b425b routes/web.php:338
    Then the ify is viewed

  # evidence: ev-f7c7da3a07 routes/web.php:338
  @command:ViewIfy @confidence:strong
  Scenario Outline: Viewing the ify is rejected when a field is invalid
    # evidence: ev-f7c7da3a07 routes/web.php:338
    When the user views the ify
    # evidence: ev-348163fbc8 app/Access/Controllers/MfaBackupCodesController.php:89, ev-da95efad00 app/Access/Controllers/MfaBackupCodesController.php:89, ev-ed6cf539ed app/Access/Controllers/MfaBackupCodesController.php:89
    Then the request is rejected because the <field> is <problem>

    Examples:
      | field | problem                       |
      # evidence: ev-da95efad00 app/Access/Controllers/MfaBackupCodesController.php:89
      | code  | missing                       |
      # evidence: ev-ed6cf539ed app/Access/Controllers/MfaBackupCodesController.php:89
      | code  | not large enough (at least 8) |
      # evidence: ev-348163fbc8 app/Access/Controllers/MfaBackupCodesController.php:89
      | code  | not small enough (at most 12) |
