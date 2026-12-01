# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:User
Feature: User
  Operations found in the code: GET /api/user, PATCH /api/user, PUT /api/user, POST /api/users, POST /api/users/login.

  # evidence: ev-a67fe49567 routes/api.php:19
  @query:ViewUserPage @confidence:inferred
  Scenario: View the user page
    # evidence: ev-a67fe49567 routes/api.php:19
    When the user views the user page
    # evidence: ev-c1fbd7915b routes/api.php:19
    Then the user page is returned

  # evidence: ev-89f9ea0896 routes/api.php:20
  @command:PatchUser @confidence:inferred
  Scenario: Patch a user
    # evidence: ev-89f9ea0896 routes/api.php:20
    When the user patches a user
    # evidence: ev-aae0f2d78d routes/api.php:20
    Then the user is patched

  # evidence: ev-ed68c85018 routes/api.php:20
  @command:UpdateUser @confidence:inferred
  Scenario: Update a user
    # evidence: ev-ed68c85018 routes/api.php:20
    When the user updates a user
    # evidence: ev-aae0f2d78d routes/api.php:20
    Then the user is updated

  # evidence: ev-baad69c0b1 routes/api.php:17
  @command:RegisterUser @confidence:inferred
  Scenario: Register a user
    # evidence: ev-baad69c0b1 routes/api.php:17
    When the user registers a user
    # evidence: ev-e48a50b1f7 routes/api.php:17
    Then the user is registered

  # evidence: ev-43ec7bce5c routes/api.php:16
  @command:LoginUser @confidence:inferred
  Scenario: Login a user
    # evidence: ev-43ec7bce5c routes/api.php:16
    When the user logins a user
    # evidence: ev-411db63bc6 routes/api.php:16
    Then the user is logged in
