# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:UserAccount
Feature: UserAccount
  Operations found in the code: DELETE /my-account, GET /my-account, GET /my-account/auth, PUT /my-account/auth/password, GET /my-account/delete, GET /my-account/interface, PUT /my-account/interface, GET /my-account/profile, PUT /my-account/profile.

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
    # evidence: ev-b4257f32be routes/web.php:272
    When the user updates a password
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

  # evidence: ev-d9770ef653 routes/web.php:273
  @query:ShowDeleteUserAccountForm @confidence:strong
  Scenario: Show a delete user account form
    # evidence: ev-bb95ce1c1c routes/web.php:273
    Given a signed-in user
    # evidence: ev-d9770ef653 routes/web.php:273
    When the user shows a delete user account form
    # evidence: ev-9e85e190a4 routes/web.php:273
    Then the delete user account form is returned

  # evidence: ev-d9770ef653 routes/web.php:273
  @query:ShowDeleteUserAccountForm @confidence:strong
  Scenario: An unauthenticated user cannot show a delete user account form
    # evidence: ev-bb95ce1c1c routes/web.php:273
    Given a user who is not signed in
    # evidence: ev-d9770ef653 routes/web.php:273
    When the user shows a delete user account form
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
    # evidence: ev-817c541936 routes/web.php:270
    When the user updates an interface
    # evidence: ev-8172770e2c routes/web.php:270
    Then the interface is updated

  # evidence: ev-817c541936 routes/web.php:270
  @command:UpdateInterface @confidence:strong
  Scenario: An unauthenticated user cannot update an interface
    # evidence: ev-2a20ff7372 routes/web.php:270
    Given a user who is not signed in
    # evidence: ev-817c541936 routes/web.php:270
    When the user updates an interface
    # evidence: ev-2a20ff7372 routes/web.php:270
    Then the request is denied as unauthorized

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
    # evidence: ev-473ec2c801 routes/web.php:264
    When the user updates a profile
    # evidence: ev-e10632b7e9 routes/web.php:264
    Then the profile is updated

  # evidence: ev-473ec2c801 routes/web.php:264
  @command:UpdateProfile @confidence:strong
  Scenario: An unauthenticated user cannot update a profile
    # evidence: ev-a2e949a29e routes/web.php:264
    Given a user who is not signed in
    # evidence: ev-473ec2c801 routes/web.php:264
    When the user updates a profile
    # evidence: ev-a2e949a29e routes/web.php:264
    Then the request is denied as unauthorized
