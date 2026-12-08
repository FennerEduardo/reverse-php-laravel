# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:User
Feature: User
  Operations found in the code: GET /api/users, POST /api/users, DELETE /api/users/{id}, GET /api/users/{id}, PUT /api/users/{id}, GET /search/users/mention, GET /search/users/select, GET /settings/users, DELETE /settings/users/{id}, GET /settings/users/{id}, PUT /settings/users/{id}, GET /settings/users/{id}/delete, DELETE /settings/users/{id}/mfa, GET /settings/users/create, POST /settings/users/create.
  References: ApiToken, Favourite, Image, MfaValue, Role, SocialAccount, Watch.

  # evidence: ev-f2bcc866d4 routes/api.php:118
  @query:ListUsers @confidence:inferred
  Scenario: List the users
    # evidence: ev-f2bcc866d4 routes/api.php:118
    When the user lists the users
    # evidence: ev-6ff8787948 routes/api.php:118
    Then the users are returned

  # evidence: ev-efa474c374 routes/api.php:119
  @command:CreateUser @confidence:inferred
  Scenario: Create a user
    # evidence: ev-efa474c374 routes/api.php:119
    When the user creates a user
    # evidence: ev-8528e39755 routes/api.php:119
    Then the user is created

  # evidence: ev-513e275616 routes/api.php:122
  @command:DeleteUser @confidence:inferred
  Scenario: Delete the user
    # evidence: ev-513e275616 routes/api.php:122
    Given an existing user
    # evidence: ev-513e275616 routes/api.php:122
    When the user deletes the user
    # evidence: ev-e584a9a1a3 routes/api.php:122
    Then the user is deleted

  # evidence: ev-d23e204c71 routes/api.php:120
  @query:GetUser @confidence:inferred
  Scenario: Retrieve the user
    # evidence: ev-d23e204c71 routes/api.php:120
    Given an existing user
    # evidence: ev-d23e204c71 routes/api.php:120
    When the user retrieves the user
    # evidence: ev-d3821f105b routes/api.php:120
    Then the user is returned

  # evidence: ev-94099ac830 routes/api.php:121
  @command:UpdateUser @confidence:inferred
  Scenario: Update the user
    # evidence: ev-94099ac830 routes/api.php:121
    Given an existing user
    # evidence: ev-94099ac830 routes/api.php:121
    When the user updates the user
    # evidence: ev-a26e83da92 routes/api.php:121
    Then the user is updated

  # evidence: ev-e6f81fee1a routes/web.php:206
  @query:ListSearchMentionUsers @confidence:strong
  Scenario: List the search mention users
    # evidence: ev-aaed481f06 routes/web.php:206
    Given a signed-in user
    # evidence: ev-e6f81fee1a routes/web.php:206
    When the user lists the search mention users
    # evidence: ev-be6b8610f0 routes/web.php:206
    Then the search mention users are returned

  # evidence: ev-e6f81fee1a routes/web.php:206
  @query:ListSearchMentionUsers @confidence:strong
  Scenario: An unauthenticated user cannot list the search mention users
    # evidence: ev-aaed481f06 routes/web.php:206
    Given a user who is not signed in
    # evidence: ev-e6f81fee1a routes/web.php:206
    When the user lists the search mention users
    # evidence: ev-aaed481f06 routes/web.php:206
    Then the request is denied as unauthorized

  # evidence: ev-6a512e7416 routes/web.php:205
  @query:ShowSelectUserForm @confidence:strong
  Scenario: Show a select user form
    # evidence: ev-e7c8a46a5c routes/web.php:205
    Given a signed-in user
    # evidence: ev-6a512e7416 routes/web.php:205
    When the user shows a select user form
    # evidence: ev-3b0fa8ce69 routes/web.php:205
    Then the select user form is returned

  # evidence: ev-6a512e7416 routes/web.php:205
  @query:ShowSelectUserForm @confidence:strong
  Scenario: An unauthenticated user cannot show a select user form
    # evidence: ev-e7c8a46a5c routes/web.php:205
    Given a user who is not signed in
    # evidence: ev-6a512e7416 routes/web.php:205
    When the user shows a select user form
    # evidence: ev-e7c8a46a5c routes/web.php:205
    Then the request is denied as unauthorized

  # evidence: ev-ec15053c1e routes/web.php:252
  @query:ListSettingsUsers @confidence:strong
  Scenario: List the settings users
    # evidence: ev-79a8ae54ee routes/web.php:252, ev-97c2fdc879 app/Users/Controllers/UserController.php:37
    Given a signed-in user
    # evidence: ev-ec15053c1e routes/web.php:252
    When the user lists the settings users
    # evidence: ev-1940c55307 routes/web.php:252
    Then the settings users are returned

  # evidence: ev-ec15053c1e routes/web.php:252
  @query:ListSettingsUsers @confidence:strong
  Scenario: An unauthenticated user cannot list the settings users
    # evidence: ev-79a8ae54ee routes/web.php:252
    Given a user who is not signed in
    # evidence: ev-ec15053c1e routes/web.php:252
    When the user lists the settings users
    # evidence: ev-79a8ae54ee routes/web.php:252
    Then the request is denied as unauthorized

  # evidence: ev-ec15053c1e routes/web.php:252
  @query:ListSettingsUsers @confidence:strong
  Scenario: A user without the users-manage permission cannot list the settings users
    # evidence: ev-97c2fdc879 app/Users/Controllers/UserController.php:37
    Given a user without the "users-manage" permission
    # evidence: ev-ec15053c1e routes/web.php:252
    When the user lists the settings users
    # evidence: ev-97c2fdc879 app/Users/Controllers/UserController.php:37
    Then the request is denied as forbidden

  # evidence: ev-5631f0c645 routes/web.php:258
  @command:DeleteUserSettings @confidence:strong
  Scenario: Delete the user settings
    # evidence: ev-19a9d10d4f app/Users/Controllers/UserController.php:203, ev-6d7bfeace2 routes/web.php:258
    Given a signed-in user
    # evidence: ev-5631f0c645 routes/web.php:258
    And an existing user settings
    # evidence: ev-5631f0c645 routes/web.php:258
    When the user deletes the user settings
    # evidence: ev-46c6d14f90 routes/web.php:258
    Then the user settings is deleted

  # evidence: ev-5631f0c645 routes/web.php:258
  @command:DeleteUserSettings @confidence:strong
  Scenario: An unauthenticated user cannot delete the user settings
    # evidence: ev-6d7bfeace2 routes/web.php:258
    Given a user who is not signed in
    # evidence: ev-5631f0c645 routes/web.php:258
    When the user deletes the user settings
    # evidence: ev-6d7bfeace2 routes/web.php:258
    Then the request is denied as unauthorized

  # evidence: ev-5631f0c645 routes/web.php:258
  @command:DeleteUserSettings @confidence:strong
  Scenario: A user without the users-manage permission cannot delete the user settings
    # evidence: ev-19a9d10d4f app/Users/Controllers/UserController.php:203
    Given a user without the "users-manage" permission
    # evidence: ev-5631f0c645 routes/web.php:258
    When the user deletes the user settings
    # evidence: ev-19a9d10d4f app/Users/Controllers/UserController.php:203
    Then the request is denied as forbidden

  # evidence: ev-537b0364f4 routes/web.php:256
  @query:ShowEditUserForm @confidence:strong
  Scenario: Show the edit user form
    # evidence: ev-6a75574b46 routes/web.php:256, ev-cca03aa6bb app/Users/Controllers/UserController.php:116
    Given a signed-in user
    # evidence: ev-537b0364f4 routes/web.php:256
    And an existing user
    # evidence: ev-537b0364f4 routes/web.php:256
    When the user shows the edit user form
    # evidence: ev-c7a3f8747d routes/web.php:256
    Then the edit user form is returned

  # evidence: ev-537b0364f4 routes/web.php:256
  @query:ShowEditUserForm @confidence:strong
  Scenario: An unauthenticated user cannot show the edit user form
    # evidence: ev-6a75574b46 routes/web.php:256
    Given a user who is not signed in
    # evidence: ev-537b0364f4 routes/web.php:256
    When the user shows the edit user form
    # evidence: ev-6a75574b46 routes/web.php:256
    Then the request is denied as unauthorized

  # evidence: ev-537b0364f4 routes/web.php:256
  @query:ShowEditUserForm @confidence:strong
  Scenario: A user without the users-manage permission cannot show the edit user form
    # evidence: ev-cca03aa6bb app/Users/Controllers/UserController.php:116
    Given a user without the "users-manage" permission
    # evidence: ev-537b0364f4 routes/web.php:256
    When the user shows the edit user form
    # evidence: ev-cca03aa6bb app/Users/Controllers/UserController.php:116
    Then the request is denied as forbidden

  # evidence: ev-507a66cf7e routes/web.php:257
  @command:UpdateUserSettings @confidence:strong
  Scenario: Update the user settings
    # evidence: ev-0f2281c0f5 app/Users/Controllers/UserController.php:146, ev-b7620bc717 routes/web.php:257
    Given a signed-in user
    # evidence: ev-507a66cf7e routes/web.php:257
    And an existing user settings
    # evidence: ev-0c985a3b35 app/Users/Controllers/UserController.php:143, ev-507a66cf7e routes/web.php:257
    When the user updates the user settings with
      | field            | rules                |
      | name             | min 1, max 100       |
      | email            | email, unique, min 2 |
      | password         | -                    |
      | language         | string, max 15       |
      | roles            | array, integer       |
      | external_auth_id | string               |
    # evidence: ev-091649fad6 routes/web.php:257
    Then the user settings is updated

  # evidence: ev-507a66cf7e routes/web.php:257
  @command:UpdateUserSettings @confidence:strong
  Scenario Outline: Updating the user settings is rejected when a field is invalid
    # evidence: ev-0f2281c0f5 app/Users/Controllers/UserController.php:146, ev-b7620bc717 routes/web.php:257
    Given a signed-in user
    # evidence: ev-507a66cf7e routes/web.php:257
    When the user updates the user settings
    # evidence: ev-3acbafc208 app/Users/Controllers/UserController.php:149, ev-3d73d94e35 app/Users/Controllers/UserController.php:153, ev-405e8e1c8e app/Users/Controllers/UserController.php:150, ev-58a6de09b5 app/Users/Controllers/UserController.php:155, ev-5931b56900 app/Users/Controllers/UserController.php:156, ev-64cb49764a app/Users/Controllers/UserController.php:153, ev-884f98fc9b app/Users/Controllers/UserController.php:154, ev-9750083ccd app/Users/Controllers/UserController.php:150, ev-a02168ea45 app/Users/Controllers/UserController.php:150, ev-c959d91046 app/Users/Controllers/UserController.php:149
    Then the request is rejected because the <field> is <problem>

    Examples:
      | field            | problem                        |
      # evidence: ev-a02168ea45 app/Users/Controllers/UserController.php:150
      | email            | not a valid email              |
      # evidence: ev-9750083ccd app/Users/Controllers/UserController.php:150
      | email            | not large enough (at least 2)  |
      # evidence: ev-405e8e1c8e app/Users/Controllers/UserController.php:150
      | email            | not valid                      |
      # evidence: ev-5931b56900 app/Users/Controllers/UserController.php:156
      | external auth id | not a text                     |
      # evidence: ev-64cb49764a app/Users/Controllers/UserController.php:153
      | language         | not a text                     |
      # evidence: ev-3d73d94e35 app/Users/Controllers/UserController.php:153
      | language         | not small enough (at most 15)  |
      # evidence: ev-c959d91046 app/Users/Controllers/UserController.php:149
      | name             | not large enough (at least 1)  |
      # evidence: ev-3acbafc208 app/Users/Controllers/UserController.php:149
      | name             | not small enough (at most 100) |
      # evidence: ev-884f98fc9b app/Users/Controllers/UserController.php:154
      | roles            | not a list                     |
      # evidence: ev-58a6de09b5 app/Users/Controllers/UserController.php:155
      | roles            | not a whole number             |

  # evidence: ev-507a66cf7e routes/web.php:257
  @command:UpdateUserSettings @confidence:strong
  Scenario: An unauthenticated user cannot update the user settings
    # evidence: ev-b7620bc717 routes/web.php:257
    Given a user who is not signed in
    # evidence: ev-507a66cf7e routes/web.php:257
    When the user updates the user settings
    # evidence: ev-b7620bc717 routes/web.php:257
    Then the request is denied as unauthorized

  # evidence: ev-507a66cf7e routes/web.php:257
  @command:UpdateUserSettings @confidence:strong
  Scenario: A user without the users-manage permission cannot update the user settings
    # evidence: ev-0f2281c0f5 app/Users/Controllers/UserController.php:146
    Given a user without the "users-manage" permission
    # evidence: ev-507a66cf7e routes/web.php:257
    When the user updates the user settings
    # evidence: ev-0f2281c0f5 app/Users/Controllers/UserController.php:146
    Then the request is denied as forbidden

  # evidence: ev-c3916e6da7 routes/web.php:254
  @command:DeleteUserSettingsDelete @confidence:strong
  Scenario: Delete the user settings delete
    # evidence: ev-b76a97a184 routes/web.php:254, ev-c08b88e34f app/Users/Controllers/UserController.php:187
    Given a signed-in user
    # evidence: ev-c3916e6da7 routes/web.php:254
    And an existing user settings delete
    # evidence: ev-c3916e6da7 routes/web.php:254
    When the user deletes the user settings delete
    # evidence: ev-2f783cf07e routes/web.php:254
    Then the user settings delete is deleted

  # evidence: ev-c3916e6da7 routes/web.php:254
  @command:DeleteUserSettingsDelete @confidence:strong
  Scenario: An unauthenticated user cannot delete the user settings delete
    # evidence: ev-b76a97a184 routes/web.php:254
    Given a user who is not signed in
    # evidence: ev-c3916e6da7 routes/web.php:254
    When the user deletes the user settings delete
    # evidence: ev-b76a97a184 routes/web.php:254
    Then the request is denied as unauthorized

  # evidence: ev-c3916e6da7 routes/web.php:254
  @command:DeleteUserSettingsDelete @confidence:strong
  Scenario: A user without the users-manage permission cannot delete the user settings delete
    # evidence: ev-c08b88e34f app/Users/Controllers/UserController.php:187
    Given a user without the "users-manage" permission
    # evidence: ev-c3916e6da7 routes/web.php:254
    When the user deletes the user settings delete
    # evidence: ev-c08b88e34f app/Users/Controllers/UserController.php:187
    Then the request is denied as forbidden

  # evidence: ev-7eb17adccf routes/web.php:259
  @command:ResetMfa @confidence:strong
  Scenario: Reset the mfa
    # evidence: ev-0c31199a9a app/Users/Controllers/UserController.php:219, ev-d2e1776f62 routes/web.php:259
    Given a signed-in user
    # evidence: ev-7eb17adccf routes/web.php:259
    And an existing mfa
    # evidence: ev-7eb17adccf routes/web.php:259
    When the user resets the mfa
    # evidence: ev-239666bb76 routes/web.php:259
    Then the mfa is reset

  # evidence: ev-7eb17adccf routes/web.php:259
  @command:ResetMfa @confidence:strong
  Scenario: An unauthenticated user cannot reset the mfa
    # evidence: ev-d2e1776f62 routes/web.php:259
    Given a user who is not signed in
    # evidence: ev-7eb17adccf routes/web.php:259
    When the user resets the mfa
    # evidence: ev-d2e1776f62 routes/web.php:259
    Then the request is denied as unauthorized

  # evidence: ev-7eb17adccf routes/web.php:259
  @command:ResetMfa @confidence:strong
  Scenario: A user without the users-manage permission cannot reset the mfa
    # evidence: ev-0c31199a9a app/Users/Controllers/UserController.php:219
    Given a user without the "users-manage" permission
    # evidence: ev-7eb17adccf routes/web.php:259
    When the user resets the mfa
    # evidence: ev-0c31199a9a app/Users/Controllers/UserController.php:219
    Then the request is denied as forbidden

  # evidence: ev-d774624402 routes/web.php:253
  @query:ShowCreateUserForm @confidence:strong
  Scenario: Show a create user form
    # evidence: ev-0274fcebb1 app/Users/Controllers/UserController.php:63, ev-4ec5d2bf8a routes/web.php:253
    Given a signed-in user
    # evidence: ev-d774624402 routes/web.php:253
    When the user shows a create user form
    # evidence: ev-ecac104ed8 routes/web.php:253
    Then the create user form is returned

  # evidence: ev-d774624402 routes/web.php:253
  @query:ShowCreateUserForm @confidence:strong
  Scenario: An unauthenticated user cannot show a create user form
    # evidence: ev-4ec5d2bf8a routes/web.php:253
    Given a user who is not signed in
    # evidence: ev-d774624402 routes/web.php:253
    When the user shows a create user form
    # evidence: ev-4ec5d2bf8a routes/web.php:253
    Then the request is denied as unauthorized

  # evidence: ev-d774624402 routes/web.php:253
  @query:ShowCreateUserForm @confidence:strong
  Scenario: A user without the users-manage permission cannot show a create user form
    # evidence: ev-0274fcebb1 app/Users/Controllers/UserController.php:63
    Given a user without the "users-manage" permission
    # evidence: ev-d774624402 routes/web.php:253
    When the user shows a create user form
    # evidence: ev-0274fcebb1 app/Users/Controllers/UserController.php:63
    Then the request is denied as forbidden

  # evidence: ev-a50cb29496 routes/web.php:255
  @command:CreateUserSettings @confidence:strong
  Scenario: Create a user settings
    # evidence: ev-22c98c0531 app/Users/Controllers/UserController.php:78, ev-cb09a4ed66 routes/web.php:255
    Given a signed-in user
    # evidence: ev-a50cb29496 routes/web.php:255
    When the user creates a user settings
    # evidence: ev-05dd7c7e3a routes/web.php:255
    Then the user settings is created

  # evidence: ev-a50cb29496 routes/web.php:255
  @command:CreateUserSettings @confidence:strong
  Scenario: An unauthenticated user cannot create a user settings
    # evidence: ev-cb09a4ed66 routes/web.php:255
    Given a user who is not signed in
    # evidence: ev-a50cb29496 routes/web.php:255
    When the user creates a user settings
    # evidence: ev-cb09a4ed66 routes/web.php:255
    Then the request is denied as unauthorized

  # evidence: ev-a50cb29496 routes/web.php:255
  @command:CreateUserSettings @confidence:strong
  Scenario: A user without the users-manage permission cannot create a user settings
    # evidence: ev-22c98c0531 app/Users/Controllers/UserController.php:78
    Given a user without the "users-manage" permission
    # evidence: ev-a50cb29496 routes/web.php:255
    When the user creates a user settings
    # evidence: ev-22c98c0531 app/Users/Controllers/UserController.php:78
    Then the request is denied as forbidden
