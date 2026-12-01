# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:Backupcode
Feature: Backupcode
  Operations found in the code: POST /mfa/backup_codes/confirm, GET /mfa/backup_codes/generate, POST /mfa/backup_codes/verify.

  # evidence: ev-76e4a165f0 routes/web.php:333
  @command:ConfirmBackupcode @confidence:inferred
  Scenario: Confirm a backupcode
    # evidence: ev-76e4a165f0 routes/web.php:333
    When the user confirms a backupcode
    # evidence: ev-ac73316955 routes/web.php:333
    Then the backupcode is confirmed

  # evidence: ev-c104c6a937 routes/web.php:332
  @query:GenerateBackupcode @confidence:inferred
  Scenario: Generate a backupcode
    # evidence: ev-c104c6a937 routes/web.php:332
    When the user generates a backupcode
    # evidence: ev-23f37f2c45 routes/web.php:332
    Then the backupcode is returned

  # evidence: ev-f7c7da3a07 routes/web.php:338
  @command:VerifyBackupcode @confidence:inferred
  Scenario: Verify a backupcode
    # evidence: ev-f7c7da3a07 routes/web.php:338
    When the user verifies a backupcode
    # evidence: ev-3b967b425b routes/web.php:338
    Then the backupcode is verified
