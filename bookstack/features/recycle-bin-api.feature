# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:RecycleBinApi
Feature: RecycleBinApi
  Operations found in the code: GET /api/recycle-bin, DELETE /api/recycle-bin/{deletionId}, PUT /api/recycle-bin/{deletionId}.

  # evidence: ev-4b7f6a532e routes/api.php:99
  @query:ListRecycleBinApis @confidence:inferred
  Scenario: List the recycle bin apis
    # evidence: ev-4b7f6a532e routes/api.php:99
    When the user lists the recycle bin apis
    # evidence: ev-3a08818a07 routes/api.php:99
    Then the recycle bin apis are returned

  # evidence: ev-e094d24e65 routes/api.php:101
  @command:DeleteRecycleBinApi @confidence:inferred
  Scenario: Delete the recycle bin api
    # evidence: ev-e094d24e65 routes/api.php:101
    Given an existing recycle bin api
    # evidence: ev-e094d24e65 routes/api.php:101
    When the user deletes the recycle bin api
    # evidence: ev-5faff17cb6 routes/api.php:101
    Then the recycle bin api is deleted

  # evidence: ev-6e7259081d routes/api.php:100
  @command:RestoreRecycleBinApi @confidence:inferred
  Scenario: Restore the recycle bin api
    # evidence: ev-6e7259081d routes/api.php:100
    Given an existing recycle bin api
    # evidence: ev-6e7259081d routes/api.php:100
    When the user restores the recycle bin api
    # evidence: ev-1e0a7d81df routes/api.php:100
    Then the recycle bin api is restored
