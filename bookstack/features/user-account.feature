# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:UserAccount
Feature: UserAccount
  Operations found in the code: DELETE /my-account, GET /my-account, GET /my-account/auth, PUT /my-account/auth/password, GET /my-account/delete, GET /my-account/interface, PUT /my-account/interface, GET /my-account/notifications, PUT /my-account/notifications, GET /my-account/profile, PUT /my-account/profile, GET /my-account/shortcuts, PUT /my-account/shortcuts.

  # evidence: ev-53725ee91c routes/web.php:274
  @command:DeleteUserAccount @confidence:strong
  Scenario: Delete a user account
    # evidence: ev-80971eda94 routes/web.php:274
    Given a signed-in user
    # evidence: ev-53725ee91c routes/web.php:274
    When the user deletes a user account
    # evidence: ev-fd9725a8d7 routes/web.php:274
    Then the user account is deleted

  # evidence: ev-53725ee91c routes/web.php:274
  @command:DeleteUserAccount @confidence:strong
  Scenario: An unauthenticated user cannot delete a user account
    # evidence: ev-80971eda94 routes/web.php:274
    Given a user who is not signed in
    # evidence: ev-53725ee91c routes/web.php:274
    When the user deletes a user account
    # evidence: ev-80971eda94 routes/web.php:274
    Then the request is denied as unauthorized

  # evidence: ev-52e1279b32 routes/web.php:262
  @query:ViewMyAccountPage @confidence:strong
  Scenario: View the my account page
    # evidence: ev-7e99e0a97e routes/web.php:262
    Given a signed-in user
    # evidence: ev-52e1279b32 routes/web.php:262
    When the user views the my account page
    # evidence: ev-818c47a4f5 routes/web.php:262
    Then the my account page is returned

  # evidence: ev-52e1279b32 routes/web.php:262
  @query:ViewMyAccountPage @confidence:strong
  Scenario: An unauthenticated user cannot view the my account page
    # evidence: ev-7e99e0a97e routes/web.php:262
    Given a user who is not signed in
    # evidence: ev-52e1279b32 routes/web.php:262
    When the user views the my account page
    # evidence: ev-7e99e0a97e routes/web.php:262
    Then the request is denied as unauthorized

  # evidence: ev-f84a7eb552 routes/web.php:271
  @query:GetAuth @confidence:strong
  Scenario: Retrieve the auth
    # evidence: ev-b26dc1efe5 routes/web.php:271
    Given a signed-in user
    # evidence: ev-f84a7eb552 routes/web.php:271
    When the user retrieves the auth
    # evidence: ev-03ea2a47a6 routes/web.php:271
    Then the auth is returned

  # evidence: ev-f84a7eb552 routes/web.php:271
  @query:GetAuth @confidence:strong
  Scenario: An unauthenticated user cannot retrieve the auth
    # evidence: ev-b26dc1efe5 routes/web.php:271
    Given a user who is not signed in
    # evidence: ev-f84a7eb552 routes/web.php:271
    When the user retrieves the auth
    # evidence: ev-b26dc1efe5 routes/web.php:271
    Then the request is denied as unauthorized

  # evidence: ev-b4257f32be routes/web.php:272
  @command:UpdatePassword @confidence:strong
  Scenario: Update a password
    # evidence: ev-6c3e5ebff4 routes/web.php:272
    Given a signed-in user
    # evidence: ev-65f0adab76 app/Users/Controllers/UserAccountController.php:214, ev-b4257f32be routes/web.php:272
    When the user updates a password with
      | field    | rules    |
      | password | required |
    # evidence: ev-888291781c routes/web.php:272
    Then the password is updated

  # evidence: ev-b4257f32be routes/web.php:272
  @command:UpdatePassword @confidence:strong
  Scenario: An unauthenticated user cannot update a password
    # evidence: ev-6c3e5ebff4 routes/web.php:272
    Given a user who is not signed in
    # evidence: ev-b4257f32be routes/web.php:272
    When the user updates a password
    # evidence: ev-6c3e5ebff4 routes/web.php:272
    Then the request is denied as unauthorized

  # evidence: ev-b4257f32be routes/web.php:272
  @command:UpdatePassword @confidence:strong
  Scenario: Updating a password is rejected when password is missing
    # evidence: ev-6c3e5ebff4 routes/web.php:272
    Given a signed-in user
    # evidence: ev-b4257f32be routes/web.php:272
    When the user updates a password
    # evidence: ev-2c713ee82d app/Users/Controllers/UserAccountController.php:223
    Then the request is rejected because the password is missing

  # evidence: ev-d9770ef653 routes/web.php:273
  @command:DeleteUserAccountDelete @confidence:strong
  Scenario: Delete a user account delete
    # evidence: ev-bb95ce1c1c routes/web.php:273
    Given a signed-in user
    # evidence: ev-d9770ef653 routes/web.php:273
    When the user deletes a user account delete
    # evidence: ev-9e85e190a4 routes/web.php:273
    Then the user account delete is deleted

  # evidence: ev-d9770ef653 routes/web.php:273
  @command:DeleteUserAccountDelete @confidence:strong
  Scenario: An unauthenticated user cannot delete a user account delete
    # evidence: ev-bb95ce1c1c routes/web.php:273
    Given a user who is not signed in
    # evidence: ev-d9770ef653 routes/web.php:273
    When the user deletes a user account delete
    # evidence: ev-bb95ce1c1c routes/web.php:273
    Then the request is denied as unauthorized

  # evidence: ev-b3e64a2a82 routes/web.php:269
  @query:GetInterface @confidence:strong
  Scenario: Retrieve the interface
    # evidence: ev-ee90599085 routes/web.php:269
    Given a signed-in user
    # evidence: ev-b3e64a2a82 routes/web.php:269
    When the user retrieves the interface
    # evidence: ev-1220250b2b routes/web.php:269
    Then the interface is returned

  # evidence: ev-b3e64a2a82 routes/web.php:269
  @query:GetInterface @confidence:strong
  Scenario: An unauthenticated user cannot retrieve the interface
    # evidence: ev-ee90599085 routes/web.php:269
    Given a user who is not signed in
    # evidence: ev-b3e64a2a82 routes/web.php:269
    When the user retrieves the interface
    # evidence: ev-ee90599085 routes/web.php:269
    Then the request is denied as unauthorized

  # evidence: ev-817c541936 routes/web.php:270
  @command:UpdateInterface @confidence:strong
  Scenario: Update an interface
    # evidence: ev-2a20ff7372 routes/web.php:270
    Given a signed-in user
    # evidence: ev-10e38ee944 app/Users/Controllers/UserAccountController.php:179, ev-817c541936 routes/web.php:270
    When the user updates an interface with
      | field        | rules          |
      | language     | string, max 15 |
      | display_mode | string, max 15 |
    # evidence: ev-8172770e2c routes/web.php:270
    Then the interface is updated

  # evidence: ev-817c541936 routes/web.php:270
  @command:UpdateInterface @confidence:strong
  Scenario Outline: Updating an interface is rejected when a field is invalid
    # evidence: ev-2a20ff7372 routes/web.php:270
    Given a signed-in user
    # evidence: ev-817c541936 routes/web.php:270
    When the user updates an interface
    # evidence: ev-16d3b32069 app/Users/Controllers/UserAccountController.php:185, ev-2009376091 app/Users/Controllers/UserAccountController.php:186, ev-684b1ecab4 app/Users/Controllers/UserAccountController.php:185, ev-9b6e98edf4 app/Users/Controllers/UserAccountController.php:186
    Then the request is rejected because the <field> is <problem>

    Examples:
      | field        | problem                       |
      # evidence: ev-9b6e98edf4 app/Users/Controllers/UserAccountController.php:186
      | display mode | not a text                    |
      # evidence: ev-2009376091 app/Users/Controllers/UserAccountController.php:186
      | display mode | not small enough (at most 15) |
      # evidence: ev-16d3b32069 app/Users/Controllers/UserAccountController.php:185
      | language     | not a text                    |
      # evidence: ev-684b1ecab4 app/Users/Controllers/UserAccountController.php:185
      | language     | not small enough (at most 15) |

  # evidence: ev-817c541936 routes/web.php:270
  @command:UpdateInterface @confidence:strong
  Scenario: An unauthenticated user cannot update an interface
    # evidence: ev-2a20ff7372 routes/web.php:270
    Given a user who is not signed in
    # evidence: ev-817c541936 routes/web.php:270
    When the user updates an interface
    # evidence: ev-2a20ff7372 routes/web.php:270
    Then the request is denied as unauthorized

  # evidence: ev-88eff69663 routes/web.php:267
  @query:GetNotifications @confidence:strong
  Scenario: Retrieve the notifications
    # evidence: ev-60d687c6e8 routes/web.php:267, ev-edcc644d0f app/Users/Controllers/UserAccountController.php:127
    Given a signed-in user
    # evidence: ev-88eff69663 routes/web.php:267
    When the user retrieves the notifications
    # evidence: ev-3f007b86a8 routes/web.php:267
    Then the notifications is returned

  # evidence: ev-88eff69663 routes/web.php:267
  @query:GetNotifications @confidence:strong
  Scenario: An unauthenticated user cannot retrieve the notifications
    # evidence: ev-60d687c6e8 routes/web.php:267
    Given a user who is not signed in
    # evidence: ev-88eff69663 routes/web.php:267
    When the user retrieves the notifications
    # evidence: ev-60d687c6e8 routes/web.php:267
    Then the request is denied as unauthorized

  # evidence: ev-88eff69663 routes/web.php:267
  @query:GetNotifications @confidence:strong
  Scenario: A user without the receive-notifications permission cannot retrieve the notifications
    # evidence: ev-edcc644d0f app/Users/Controllers/UserAccountController.php:127
    Given a user without the "receive-notifications" permission
    # evidence: ev-88eff69663 routes/web.php:267
    When the user retrieves the notifications
    # evidence: ev-edcc644d0f app/Users/Controllers/UserAccountController.php:127
    Then the request is denied as forbidden

  # evidence: ev-89ba57f649 routes/web.php:268
  @command:UpdateNotifications @confidence:strong
  Scenario: Update a notifications
    # evidence: ev-608c0112a6 routes/web.php:268, ev-c5812b8202 app/Users/Controllers/UserAccountController.php:150
    Given a signed-in user
    # evidence: ev-89ba57f649 routes/web.php:268, ev-f02472f9ca app/Users/Controllers/UserAccountController.php:147
    When the user updates a notifications with
      | field       | rules                   |
      | preferences | required, array, string |
    # evidence: ev-95f26e82cf routes/web.php:268
    Then the notifications is updated

  # evidence: ev-89ba57f649 routes/web.php:268
  @command:UpdateNotifications @confidence:strong
  Scenario Outline: Updating a notifications is rejected when a field is invalid
    # evidence: ev-608c0112a6 routes/web.php:268, ev-c5812b8202 app/Users/Controllers/UserAccountController.php:150
    Given a signed-in user
    # evidence: ev-89ba57f649 routes/web.php:268
    When the user updates a notifications
    # evidence: ev-042440d7ae app/Users/Controllers/UserAccountController.php:153, ev-0ecc8db0b5 app/Users/Controllers/UserAccountController.php:152, ev-2a812f43b1 app/Users/Controllers/UserAccountController.php:152, ev-e9a1b8ce76 app/Users/Controllers/UserAccountController.php:153
    Then the request is rejected because the <field> is <problem>

    Examples:
      | field       | problem    |
      # evidence: ev-0ecc8db0b5 app/Users/Controllers/UserAccountController.php:152, ev-e9a1b8ce76 app/Users/Controllers/UserAccountController.php:153
      | preferences | missing    |
      # evidence: ev-2a812f43b1 app/Users/Controllers/UserAccountController.php:152
      | preferences | not a list |
      # evidence: ev-042440d7ae app/Users/Controllers/UserAccountController.php:153
      | preferences | not a text |

  # evidence: ev-89ba57f649 routes/web.php:268
  @command:UpdateNotifications @confidence:strong
  Scenario: An unauthenticated user cannot update a notifications
    # evidence: ev-608c0112a6 routes/web.php:268
    Given a user who is not signed in
    # evidence: ev-89ba57f649 routes/web.php:268
    When the user updates a notifications
    # evidence: ev-608c0112a6 routes/web.php:268
    Then the request is denied as unauthorized

  # evidence: ev-89ba57f649 routes/web.php:268
  @command:UpdateNotifications @confidence:strong
  Scenario: A user without the receive-notifications permission cannot update a notifications
    # evidence: ev-c5812b8202 app/Users/Controllers/UserAccountController.php:150
    Given a user without the "receive-notifications" permission
    # evidence: ev-89ba57f649 routes/web.php:268
    When the user updates a notifications
    # evidence: ev-c5812b8202 app/Users/Controllers/UserAccountController.php:150
    Then the request is denied as forbidden

  # evidence: ev-571b1dc9a0 routes/web.php:263
  @query:GetProfile @confidence:strong
  Scenario: Retrieve the profile
    # evidence: ev-5dfee82d84 routes/web.php:263
    Given a signed-in user
    # evidence: ev-571b1dc9a0 routes/web.php:263
    When the user retrieves the profile
    # evidence: ev-d8f5211588 routes/web.php:263
    Then the profile is returned

  # evidence: ev-571b1dc9a0 routes/web.php:263
  @query:GetProfile @confidence:strong
  Scenario: An unauthenticated user cannot retrieve the profile
    # evidence: ev-5dfee82d84 routes/web.php:263
    Given a user who is not signed in
    # evidence: ev-571b1dc9a0 routes/web.php:263
    When the user retrieves the profile
    # evidence: ev-5dfee82d84 routes/web.php:263
    Then the request is denied as unauthorized

  # evidence: ev-473ec2c801 routes/web.php:264
  @command:UpdateProfile @confidence:strong
  Scenario: Update a profile
    # evidence: ev-a2e949a29e routes/web.php:264
    Given a signed-in user
    # evidence: ev-258300513c app/Users/Controllers/UserAccountController.php:55, ev-473ec2c801 routes/web.php:264
    When the user updates a profile with
      | field    | rules                |
      | name     | min 2, max 100       |
      | email    | email, unique, min 2 |
      | language | string, max 15       |
    # evidence: ev-e10632b7e9 routes/web.php:264
    Then the profile is updated

  # evidence: ev-473ec2c801 routes/web.php:264
  @command:UpdateProfile @confidence:strong
  Scenario Outline: Updating a profile is rejected when a field is invalid
    # evidence: ev-a2e949a29e routes/web.php:264
    Given a signed-in user
    # evidence: ev-473ec2c801 routes/web.php:264
    When the user updates a profile
    # evidence: ev-a396786afe app/Users/Controllers/UserAccountController.php:62, ev-a7f3ac011e app/Users/Controllers/UserAccountController.php:63, ev-ac64e0dcc9 app/Users/Controllers/UserAccountController.php:62, ev-b48d1b600a app/Users/Controllers/UserAccountController.php:62, ev-b4d7fae532 app/Users/Controllers/UserAccountController.php:63, ev-d7aaa45b01 app/Users/Controllers/UserAccountController.php:61, ev-df29716adf app/Users/Controllers/UserAccountController.php:61
    Then the request is rejected because the <field> is <problem>

    Examples:
      | field    | problem                        |
      # evidence: ev-b48d1b600a app/Users/Controllers/UserAccountController.php:62
      | email    | not a valid email              |
      # evidence: ev-ac64e0dcc9 app/Users/Controllers/UserAccountController.php:62
      | email    | not large enough (at least 2)  |
      # evidence: ev-a396786afe app/Users/Controllers/UserAccountController.php:62
      | email    | not valid                      |
      # evidence: ev-b4d7fae532 app/Users/Controllers/UserAccountController.php:63
      | language | not a text                     |
      # evidence: ev-a7f3ac011e app/Users/Controllers/UserAccountController.php:63
      | language | not small enough (at most 15)  |
      # evidence: ev-df29716adf app/Users/Controllers/UserAccountController.php:61
      | name     | not large enough (at least 2)  |
      # evidence: ev-d7aaa45b01 app/Users/Controllers/UserAccountController.php:61
      | name     | not small enough (at most 100) |

  # evidence: ev-473ec2c801 routes/web.php:264
  @command:UpdateProfile @confidence:strong
  Scenario: An unauthenticated user cannot update a profile
    # evidence: ev-a2e949a29e routes/web.php:264
    Given a user who is not signed in
    # evidence: ev-473ec2c801 routes/web.php:264
    When the user updates a profile
    # evidence: ev-a2e949a29e routes/web.php:264
    Then the request is denied as unauthorized

  # evidence: ev-350fd61a69 routes/web.php:265
  @query:GetShortcuts @confidence:strong
  Scenario: Retrieve the shortcuts
    # evidence: ev-3c1b4afc10 routes/web.php:265
    Given a signed-in user
    # evidence: ev-350fd61a69 routes/web.php:265
    When the user retrieves the shortcuts
    # evidence: ev-18601bdaaf routes/web.php:265
    Then the shortcuts is returned

  # evidence: ev-350fd61a69 routes/web.php:265
  @query:GetShortcuts @confidence:strong
  Scenario: An unauthenticated user cannot retrieve the shortcuts
    # evidence: ev-3c1b4afc10 routes/web.php:265
    Given a user who is not signed in
    # evidence: ev-350fd61a69 routes/web.php:265
    When the user retrieves the shortcuts
    # evidence: ev-3c1b4afc10 routes/web.php:265
    Then the request is denied as unauthorized

  # evidence: ev-89aad3268e routes/web.php:266
  @command:UpdateShortcuts @confidence:strong
  Scenario: Update a shortcuts
    # evidence: ev-e6a19d543e routes/web.php:266
    Given a signed-in user
    # evidence: ev-89aad3268e routes/web.php:266
    When the user updates a shortcuts
    # evidence: ev-947f7cdb0c routes/web.php:266
    Then the shortcuts is updated

  # evidence: ev-89aad3268e routes/web.php:266
  @command:UpdateShortcuts @confidence:strong
  Scenario: An unauthenticated user cannot update a shortcuts
    # evidence: ev-e6a19d543e routes/web.php:266
    Given a user who is not signed in
    # evidence: ev-89aad3268e routes/web.php:266
    When the user updates a shortcuts
    # evidence: ev-e6a19d543e routes/web.php:266
    Then the request is denied as unauthorized
