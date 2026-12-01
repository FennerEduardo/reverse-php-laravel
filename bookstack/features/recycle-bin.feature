# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:RecycleBin
Feature: RecycleBin
  Operations found in the code: GET /settings/recycle-bin, DELETE /settings/recycle-bin/{id}, GET /settings/recycle-bin/{id}/destroy, GET /settings/recycle-bin/{id}/restore, POST /settings/recycle-bin/{id}/restore, POST /settings/recycle-bin/empty.

  # evidence: ev-82c6785d1c routes/web.php:241
  @query:ListRecycleBins @confidence:strong
  Scenario: List the recycle bins
    # evidence: ev-f73914bc6e routes/web.php:241
    Given a signed-in user
    # evidence: ev-82c6785d1c routes/web.php:241
    When the user lists the recycle bins
    # evidence: ev-f9e4d284e2 routes/web.php:241
    Then the recycle bins are returned

  # evidence: ev-82c6785d1c routes/web.php:241
  @query:ListRecycleBins @confidence:strong
  Scenario: An unauthenticated user cannot list the recycle bins
    # evidence: ev-f73914bc6e routes/web.php:241
    Given a user who is not signed in
    # evidence: ev-82c6785d1c routes/web.php:241
    When the user lists the recycle bins
    # evidence: ev-f73914bc6e routes/web.php:241
    Then the request is denied as unauthorized

  # evidence: ev-f13a88b6f6 routes/web.php:244
  @command:DeleteRecycleBin @confidence:strong
  Scenario: Delete the recycle bin
    # evidence: ev-787d3b0f6a routes/web.php:244
    Given a signed-in user
    # evidence: ev-f13a88b6f6 routes/web.php:244
    And an existing recycle bin
    # evidence: ev-f13a88b6f6 routes/web.php:244
    When the user deletes the recycle bin
    # evidence: ev-49fd6f0985 routes/web.php:244
    Then the recycle bin is deleted

  # evidence: ev-f13a88b6f6 routes/web.php:244
  @command:DeleteRecycleBin @confidence:strong
  Scenario: An unauthenticated user cannot delete the recycle bin
    # evidence: ev-787d3b0f6a routes/web.php:244
    Given a user who is not signed in
    # evidence: ev-f13a88b6f6 routes/web.php:244
    When the user deletes the recycle bin
    # evidence: ev-787d3b0f6a routes/web.php:244
    Then the request is denied as unauthorized

  # evidence: ev-1f9d67857a routes/web.php:243
  @query:ShowDestroyRecycleBinForm @confidence:strong
  Scenario: Show the destroy recycle bin form
    # evidence: ev-5c00f00050 routes/web.php:243
    Given a signed-in user
    # evidence: ev-1f9d67857a routes/web.php:243
    And an existing destroy recycle bin form
    # evidence: ev-1f9d67857a routes/web.php:243
    When the user shows the destroy recycle bin form
    # evidence: ev-fac25614a2 routes/web.php:243
    Then the destroy recycle bin form is returned

  # evidence: ev-1f9d67857a routes/web.php:243
  @query:ShowDestroyRecycleBinForm @confidence:strong
  Scenario: An unauthenticated user cannot show the destroy recycle bin form
    # evidence: ev-5c00f00050 routes/web.php:243
    Given a user who is not signed in
    # evidence: ev-1f9d67857a routes/web.php:243
    When the user shows the destroy recycle bin form
    # evidence: ev-5c00f00050 routes/web.php:243
    Then the request is denied as unauthorized

  # evidence: ev-7eab715327 routes/web.php:245
  @query:ShowRestoreRecycleBinForm @confidence:strong
  Scenario: Show the restore recycle bin form
    # evidence: ev-356d900491 routes/web.php:245
    Given a signed-in user
    # evidence: ev-7eab715327 routes/web.php:245
    And an existing restore recycle bin form
    # evidence: ev-7eab715327 routes/web.php:245
    When the user shows the restore recycle bin form
    # evidence: ev-84ee3603cb routes/web.php:245
    Then the restore recycle bin form is returned

  # evidence: ev-7eab715327 routes/web.php:245
  @query:ShowRestoreRecycleBinForm @confidence:strong
  Scenario: An unauthenticated user cannot show the restore recycle bin form
    # evidence: ev-356d900491 routes/web.php:245
    Given a user who is not signed in
    # evidence: ev-7eab715327 routes/web.php:245
    When the user shows the restore recycle bin form
    # evidence: ev-356d900491 routes/web.php:245
    Then the request is denied as unauthorized

  # evidence: ev-84988c04c4 routes/web.php:246
  @command:RestoreRecycleBin @confidence:strong
  Scenario: Restore the recycle bin
    # evidence: ev-2392b60439 routes/web.php:246
    Given a signed-in user
    # evidence: ev-84988c04c4 routes/web.php:246
    And an existing recycle bin
    # evidence: ev-84988c04c4 routes/web.php:246
    When the user restores the recycle bin
    # evidence: ev-1942109a2c routes/web.php:246
    Then the recycle bin is restored

  # evidence: ev-84988c04c4 routes/web.php:246
  @command:RestoreRecycleBin @confidence:strong
  Scenario: An unauthenticated user cannot restore the recycle bin
    # evidence: ev-2392b60439 routes/web.php:246
    Given a user who is not signed in
    # evidence: ev-84988c04c4 routes/web.php:246
    When the user restores the recycle bin
    # evidence: ev-2392b60439 routes/web.php:246
    Then the request is denied as unauthorized

  # evidence: ev-8aab0b4c07 routes/web.php:242
  @command:CreateRecycleBin @confidence:strong
  Scenario: Create a recycle bin
    # evidence: ev-60bd58db43 routes/web.php:242
    Given a signed-in user
    # evidence: ev-8aab0b4c07 routes/web.php:242
    When the user creates a recycle bin
    # evidence: ev-bcea7bcdb8 routes/web.php:242
    Then the recycle bin is created

  # evidence: ev-8aab0b4c07 routes/web.php:242
  @command:CreateRecycleBin @confidence:strong
  Scenario: An unauthenticated user cannot create a recycle bin
    # evidence: ev-60bd58db43 routes/web.php:242
    Given a user who is not signed in
    # evidence: ev-8aab0b4c07 routes/web.php:242
    When the user creates a recycle bin
    # evidence: ev-60bd58db43 routes/web.php:242
    Then the request is denied as unauthorized
