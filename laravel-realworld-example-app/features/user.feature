# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:User
Feature: User
  Operations found in the code: GET /api/user, PATCH /api/user, PUT /api/user, POST /api/users, POST /api/users/login.
  References: Article, Comment.

  # evidence: ev-a67fe49567 routes/api.php:19
  @query:ViewUserPage @confidence:strong
  Scenario: View the user page
    # evidence: ev-0e240be352 app/Http/Controllers/Api/UserController.php:19
    Given a signed-in user
    # evidence: ev-a67fe49567 routes/api.php:19
    When the user views the user page
    # evidence: ev-c1fbd7915b routes/api.php:19
    Then the user page is returned

  # evidence: ev-a67fe49567 routes/api.php:19
  @query:ViewUserPage @confidence:strong
  Scenario: An unauthenticated user cannot view the user page
    # evidence: ev-0e240be352 app/Http/Controllers/Api/UserController.php:19
    Given a user who is not signed in
    # evidence: ev-a67fe49567 routes/api.php:19
    When the user views the user page
    # evidence: ev-0e240be352 app/Http/Controllers/Api/UserController.php:19
    Then the request is denied as unauthorized

  # evidence: ev-89f9ea0896 routes/api.php:20
  @command:PatchUser @confidence:strong
  Scenario: Patch a user
    # evidence: ev-0e240be352 app/Http/Controllers/Api/UserController.php:19
    Given a signed-in user
    # evidence: ev-89f9ea0896 routes/api.php:20, ev-c4ab2ee238 app/Http/Requests/Api/UpdateUser.php:4
    When the user patches a user with
      | field    | rules                  |
      | username | unique, max 50         |
      | email    | email, unique, max 255 |
      | password | min 6                  |
      | bio      | max 255                |
      | image    | url                    |
    # evidence: ev-aae0f2d78d routes/api.php:20
    Then the user is patched

  # evidence: ev-89f9ea0896 routes/api.php:20
  @command:PatchUser @confidence:strong
  Scenario Outline: Patching a user is rejected when a field is invalid
    # evidence: ev-0e240be352 app/Http/Controllers/Api/UserController.php:19
    Given a signed-in user
    # evidence: ev-89f9ea0896 routes/api.php:20
    When the user patches a user
    # evidence: ev-186047ff14 app/Http/Requests/Api/UpdateUser.php:26, ev-2c22a13595 app/Http/Requests/Api/UpdateUser.php:25, ev-32569cc9d5 app/Http/Requests/Api/UpdateUser.php:26, ev-738565b5d2 app/Http/Requests/Api/UpdateUser.php:27, ev-8672edb369 app/Http/Requests/Api/UpdateUser.php:26, ev-a1c77861e5 app/Http/Requests/Api/UpdateUser.php:28, ev-dc0a4d7f53 app/Http/Requests/Api/UpdateUser.php:29, ev-dc49602de4 app/Http/Requests/Api/UpdateUser.php:25
    Then the request is rejected because the <field> is <problem>

    Examples:
      | field    | problem                        |
      # evidence: ev-a1c77861e5 app/Http/Requests/Api/UpdateUser.php:28
      | bio      | not small enough (at most 255) |
      # evidence: ev-186047ff14 app/Http/Requests/Api/UpdateUser.php:26
      | email    | not a valid email              |
      # evidence: ev-32569cc9d5 app/Http/Requests/Api/UpdateUser.php:26
      | email    | not small enough (at most 255) |
      # evidence: ev-8672edb369 app/Http/Requests/Api/UpdateUser.php:26
      | email    | not valid                      |
      # evidence: ev-dc0a4d7f53 app/Http/Requests/Api/UpdateUser.php:29
      | image    | not valid                      |
      # evidence: ev-738565b5d2 app/Http/Requests/Api/UpdateUser.php:27
      | password | not large enough (at least 6)  |
      # evidence: ev-2c22a13595 app/Http/Requests/Api/UpdateUser.php:25
      | username | not small enough (at most 50)  |
      # evidence: ev-dc49602de4 app/Http/Requests/Api/UpdateUser.php:25
      | username | not valid                      |

  # evidence: ev-89f9ea0896 routes/api.php:20
  @command:PatchUser @confidence:strong
  Scenario: An unauthenticated user cannot patch a user
    # evidence: ev-0e240be352 app/Http/Controllers/Api/UserController.php:19
    Given a user who is not signed in
    # evidence: ev-89f9ea0896 routes/api.php:20
    When the user patches a user
    # evidence: ev-0e240be352 app/Http/Controllers/Api/UserController.php:19
    Then the request is denied as unauthorized

  # evidence: ev-ed68c85018 routes/api.php:20
  @command:UpdateUser @confidence:strong
  Scenario: Update a user
    # evidence: ev-0e240be352 app/Http/Controllers/Api/UserController.php:19
    Given a signed-in user
    # evidence: ev-c4ab2ee238 app/Http/Requests/Api/UpdateUser.php:4, ev-ed68c85018 routes/api.php:20
    When the user updates a user with
      | field    | rules                  |
      | username | unique, max 50         |
      | email    | email, unique, max 255 |
      | password | min 6                  |
      | bio      | max 255                |
      | image    | url                    |
    # evidence: ev-aae0f2d78d routes/api.php:20
    Then the user is updated

  # evidence: ev-ed68c85018 routes/api.php:20
  @command:UpdateUser @confidence:strong
  Scenario Outline: Updating a user is rejected when a field is invalid
    # evidence: ev-0e240be352 app/Http/Controllers/Api/UserController.php:19
    Given a signed-in user
    # evidence: ev-ed68c85018 routes/api.php:20
    When the user updates a user
    # evidence: ev-186047ff14 app/Http/Requests/Api/UpdateUser.php:26, ev-2c22a13595 app/Http/Requests/Api/UpdateUser.php:25, ev-32569cc9d5 app/Http/Requests/Api/UpdateUser.php:26, ev-738565b5d2 app/Http/Requests/Api/UpdateUser.php:27, ev-8672edb369 app/Http/Requests/Api/UpdateUser.php:26, ev-a1c77861e5 app/Http/Requests/Api/UpdateUser.php:28, ev-dc0a4d7f53 app/Http/Requests/Api/UpdateUser.php:29, ev-dc49602de4 app/Http/Requests/Api/UpdateUser.php:25
    Then the request is rejected because the <field> is <problem>

    Examples:
      | field    | problem                        |
      # evidence: ev-a1c77861e5 app/Http/Requests/Api/UpdateUser.php:28
      | bio      | not small enough (at most 255) |
      # evidence: ev-186047ff14 app/Http/Requests/Api/UpdateUser.php:26
      | email    | not a valid email              |
      # evidence: ev-32569cc9d5 app/Http/Requests/Api/UpdateUser.php:26
      | email    | not small enough (at most 255) |
      # evidence: ev-8672edb369 app/Http/Requests/Api/UpdateUser.php:26
      | email    | not valid                      |
      # evidence: ev-dc0a4d7f53 app/Http/Requests/Api/UpdateUser.php:29
      | image    | not valid                      |
      # evidence: ev-738565b5d2 app/Http/Requests/Api/UpdateUser.php:27
      | password | not large enough (at least 6)  |
      # evidence: ev-2c22a13595 app/Http/Requests/Api/UpdateUser.php:25
      | username | not small enough (at most 50)  |
      # evidence: ev-dc49602de4 app/Http/Requests/Api/UpdateUser.php:25
      | username | not valid                      |

  # evidence: ev-ed68c85018 routes/api.php:20
  @command:UpdateUser @confidence:strong
  Scenario: An unauthenticated user cannot update a user
    # evidence: ev-0e240be352 app/Http/Controllers/Api/UserController.php:19
    Given a user who is not signed in
    # evidence: ev-ed68c85018 routes/api.php:20
    When the user updates a user
    # evidence: ev-0e240be352 app/Http/Controllers/Api/UserController.php:19
    Then the request is denied as unauthorized

  # evidence: ev-baad69c0b1 routes/api.php:17
  @command:RegisterUser @confidence:inferred
  Scenario: Register a user
    # evidence: ev-baad69c0b1 routes/api.php:17, ev-f4e2b35a65 app/Http/Requests/Api/RegisterUser.php:4
    When the user registers a user with
      | field    | rules                            |
      | username | required, unique, max 50         |
      | email    | required, email, unique, max 255 |
      | password | required, min 6                  |
    # evidence: ev-e48a50b1f7 routes/api.php:17
    Then the user is registered

  # evidence: ev-baad69c0b1 routes/api.php:17
  @command:RegisterUser @confidence:strong
  Scenario Outline: Registering a user is rejected when a field is invalid
    # evidence: ev-baad69c0b1 routes/api.php:17
    When the user registers a user
    # evidence: ev-0cffb433fd app/Http/Requests/Api/RegisterUser.php:26, ev-2ae5a95c1f app/Http/Requests/Api/RegisterUser.php:25, ev-752f84cb10 app/Http/Requests/Api/RegisterUser.php:27, ev-7a13c84f45 app/Http/Requests/Api/RegisterUser.php:26, ev-7bd5c78554 app/Http/Requests/Api/RegisterUser.php:27, ev-a5f1800020 app/Http/Requests/Api/RegisterUser.php:25, ev-c2c39408dd app/Http/Requests/Api/RegisterUser.php:26, ev-d5a847e25d app/Http/Requests/Api/RegisterUser.php:26, ev-fbe128b396 app/Http/Requests/Api/RegisterUser.php:25
    Then the request is rejected because the <field> is <problem>

    Examples:
      | field    | problem                        |
      # evidence: ev-d5a847e25d app/Http/Requests/Api/RegisterUser.php:26
      | email    | missing                        |
      # evidence: ev-0cffb433fd app/Http/Requests/Api/RegisterUser.php:26
      | email    | not a valid email              |
      # evidence: ev-c2c39408dd app/Http/Requests/Api/RegisterUser.php:26
      | email    | not small enough (at most 255) |
      # evidence: ev-7a13c84f45 app/Http/Requests/Api/RegisterUser.php:26
      | email    | not valid                      |
      # evidence: ev-7bd5c78554 app/Http/Requests/Api/RegisterUser.php:27
      | password | missing                        |
      # evidence: ev-752f84cb10 app/Http/Requests/Api/RegisterUser.php:27
      | password | not large enough (at least 6)  |
      # evidence: ev-fbe128b396 app/Http/Requests/Api/RegisterUser.php:25
      | username | missing                        |
      # evidence: ev-2ae5a95c1f app/Http/Requests/Api/RegisterUser.php:25
      | username | not small enough (at most 50)  |
      # evidence: ev-a5f1800020 app/Http/Requests/Api/RegisterUser.php:25
      | username | not valid                      |

  # evidence: ev-43ec7bce5c routes/api.php:16
  @command:Login @confidence:inferred
  Scenario: Log in
    # evidence: ev-1f5cfee77c app/Http/Requests/Api/LoginUser.php:4, ev-43ec7bce5c routes/api.php:16
    When the user logs in with
      | field    | rules                    |
      | email    | required, email, max 255 |
      | password | required                 |
    # evidence: ev-411db63bc6 routes/api.php:16
    Then the user is logged in

  # evidence: ev-43ec7bce5c routes/api.php:16
  @command:Login @confidence:strong
  Scenario Outline: Logging in is rejected when a field is invalid
    # evidence: ev-43ec7bce5c routes/api.php:16
    When the user logs in
    # evidence: ev-015416fbce app/Http/Requests/Api/LoginUser.php:25, ev-669253b49b app/Http/Requests/Api/LoginUser.php:25, ev-b9215ef6dd app/Http/Requests/Api/LoginUser.php:26, ev-d748ae111e app/Http/Requests/Api/LoginUser.php:25
    Then the request is rejected because the <field> is <problem>

    Examples:
      | field    | problem                        |
      # evidence: ev-669253b49b app/Http/Requests/Api/LoginUser.php:25
      | email    | missing                        |
      # evidence: ev-015416fbce app/Http/Requests/Api/LoginUser.php:25
      | email    | not a valid email              |
      # evidence: ev-d748ae111e app/Http/Requests/Api/LoginUser.php:25
      | email    | not small enough (at most 255) |
      # evidence: ev-b9215ef6dd app/Http/Requests/Api/LoginUser.php:26
      | password | missing                        |
