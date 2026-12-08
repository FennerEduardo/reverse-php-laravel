# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:Permissions
Feature: Permissions
  Operations found in the code: GET /permissions/form-row/{entityType}/{roleId}, POST /shelves/{slug}/copy-permissions, GET /shelves/{slug}/permissions, PUT /shelves/{slug}/permissions.

  # evidence: ev-e49b64b279 routes/web.php:232
  @query:GetPermissions @confidence:strong
  Scenario: Retrieve the permissions
    # evidence: ev-0a91120782 routes/web.php:232
    Given a signed-in user
    # evidence: ev-e49b64b279 routes/web.php:232
    And an existing permissions
    # evidence: ev-e49b64b279 routes/web.php:232
    When the user retrieves the permissions
    # evidence: ev-592ac07103 routes/web.php:232
    Then the permissions is returned

  # evidence: ev-e49b64b279 routes/web.php:232
  @query:GetPermissions @confidence:strong
  Scenario: An unauthenticated user cannot retrieve the permissions
    # evidence: ev-0a91120782 routes/web.php:232
    Given a user who is not signed in
    # evidence: ev-e49b64b279 routes/web.php:232
    When the user retrieves the permissions
    # evidence: ev-0a91120782 routes/web.php:232
    Then the request is denied as unauthorized

  # evidence: ev-4350efed39 routes/web.php:58
  @command:CreatePermissions @confidence:strong
  Scenario: Create the permissions
    # evidence: ev-0697e6db3d routes/web.php:58
    Given a signed-in user
    # evidence: ev-4350efed39 routes/web.php:58
    When the user creates the permissions
    # evidence: ev-7526cfd517 routes/web.php:58
    Then the permissions is created

  # evidence: ev-4350efed39 routes/web.php:58
  @command:CreatePermissions @confidence:strong
  Scenario: An unauthenticated user cannot create the permissions
    # evidence: ev-0697e6db3d routes/web.php:58
    Given a user who is not signed in
    # evidence: ev-4350efed39 routes/web.php:58
    When the user creates the permissions
    # evidence: ev-0697e6db3d routes/web.php:58
    Then the request is denied as unauthorized

  # evidence: ev-93e69bf72d routes/web.php:56
  @query:GetShelf @confidence:strong
  Scenario: Retrieve the shelf
    # evidence: ev-49033512f3 routes/web.php:56
    Given a signed-in user
    # evidence: ev-93e69bf72d routes/web.php:56
    And an existing shelf
    # evidence: ev-93e69bf72d routes/web.php:56
    When the user retrieves the shelf
    # evidence: ev-712ccc208a routes/web.php:56
    Then the shelf is returned

  # evidence: ev-93e69bf72d routes/web.php:56
  @query:GetShelf @confidence:strong
  Scenario: An unauthenticated user cannot retrieve the shelf
    # evidence: ev-49033512f3 routes/web.php:56
    Given a user who is not signed in
    # evidence: ev-93e69bf72d routes/web.php:56
    When the user retrieves the shelf
    # evidence: ev-49033512f3 routes/web.php:56
    Then the request is denied as unauthorized

  # evidence: ev-40526a64dd routes/web.php:57
  @command:UpdateShelf @confidence:strong
  Scenario: Update the shelf
    # evidence: ev-3e3f037e06 routes/web.php:57
    Given a signed-in user
    # evidence: ev-40526a64dd routes/web.php:57
    And an existing shelf
    # evidence: ev-40526a64dd routes/web.php:57
    When the user updates the shelf
    # evidence: ev-cd8224006e routes/web.php:57
    Then the shelf is updated

  # evidence: ev-40526a64dd routes/web.php:57
  @command:UpdateShelf @confidence:strong
  Scenario: An unauthenticated user cannot update the shelf
    # evidence: ev-3e3f037e06 routes/web.php:57
    Given a user who is not signed in
    # evidence: ev-40526a64dd routes/web.php:57
    When the user updates the shelf
    # evidence: ev-3e3f037e06 routes/web.php:57
    Then the request is denied as unauthorized
