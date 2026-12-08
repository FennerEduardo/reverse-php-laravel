# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:Role
Feature: Role
  Operations found in the code: GET /api/roles, POST /api/roles, DELETE /api/roles/{id}, GET /api/roles/{id}, PUT /api/roles/{id}, GET /settings/roles, GET /settings/roles/{id}, PUT /settings/roles/{id}, DELETE /settings/roles/delete/{id}, GET /settings/roles/delete/{id}, GET /settings/roles/new, POST /settings/roles/new.
  References: EntityPermission, JointPermission, RolePermission, User.

  # evidence: ev-531c699f93 routes/api.php:103
  @query:ListRoles @confidence:inferred
  Scenario: List the roles
    # evidence: ev-531c699f93 routes/api.php:103
    When the user lists the roles
    # evidence: ev-eb1ea3954e routes/api.php:103
    Then the roles are returned

  # evidence: ev-dd5f191f16 routes/api.php:104
  @command:CreateRole @confidence:inferred
  Scenario: Create a role
    # evidence: ev-dd5f191f16 routes/api.php:104
    When the user creates a role
    # evidence: ev-431ccee9d5 routes/api.php:104
    Then the role is created

  # evidence: ev-8da3ae56fe routes/api.php:107
  @command:DeleteRole @confidence:inferred
  Scenario: Delete the role
    # evidence: ev-8da3ae56fe routes/api.php:107
    Given an existing role
    # evidence: ev-8da3ae56fe routes/api.php:107
    When the user deletes the role
    # evidence: ev-317e2b1e58 routes/api.php:107
    Then the role is deleted

  # evidence: ev-0200d5f900 routes/api.php:105
  @query:GetRole @confidence:inferred
  Scenario: Retrieve the role
    # evidence: ev-0200d5f900 routes/api.php:105
    Given an existing role
    # evidence: ev-0200d5f900 routes/api.php:105
    When the user retrieves the role
    # evidence: ev-9f8b03e30d routes/api.php:105
    Then the role is returned

  # evidence: ev-2fb1c8c2fb routes/api.php:106
  @command:UpdateRole @confidence:inferred
  Scenario: Update the role
    # evidence: ev-2fb1c8c2fb routes/api.php:106
    Given an existing role
    # evidence: ev-2fb1c8c2fb routes/api.php:106
    When the user updates the role
    # evidence: ev-78392049a9 routes/api.php:106
    Then the role is updated

  # evidence: ev-a301975f9d routes/web.php:297
  @query:ListSettingsRoles @confidence:strong
  Scenario: List the settings roles
    # evidence: ev-9dbebed8de routes/web.php:297, ev-cb949887d4 app/Users/Controllers/RoleController.php:27
    Given a signed-in user
    # evidence: ev-a301975f9d routes/web.php:297
    When the user lists the settings roles
    # evidence: ev-77702045e9 routes/web.php:297
    Then the settings roles are returned

  # evidence: ev-a301975f9d routes/web.php:297
  @query:ListSettingsRoles @confidence:strong
  Scenario: An unauthenticated user cannot list the settings roles
    # evidence: ev-9dbebed8de routes/web.php:297
    Given a user who is not signed in
    # evidence: ev-a301975f9d routes/web.php:297
    When the user lists the settings roles
    # evidence: ev-9dbebed8de routes/web.php:297
    Then the request is denied as unauthorized

  # evidence: ev-a301975f9d routes/web.php:297
  @query:ListSettingsRoles @confidence:strong
  Scenario: A user without the user-roles-manage permission cannot list the settings roles
    # evidence: ev-cb949887d4 app/Users/Controllers/RoleController.php:27
    Given a user without the "user-roles-manage" permission
    # evidence: ev-a301975f9d routes/web.php:297
    When the user lists the settings roles
    # evidence: ev-cb949887d4 app/Users/Controllers/RoleController.php:27
    Then the request is denied as forbidden

  # evidence: ev-a0ed6a0589 routes/web.php:302
  @query:ShowEditRoleForm @confidence:strong
  Scenario: Show the edit role form
    # evidence: ev-4f6cdd2dee app/Users/Controllers/RoleController.php:96, ev-5ce23587e3 routes/web.php:302
    Given a signed-in user
    # evidence: ev-a0ed6a0589 routes/web.php:302
    And an existing role
    # evidence: ev-a0ed6a0589 routes/web.php:302
    When the user shows the edit role form
    # evidence: ev-1832287324 routes/web.php:302
    Then the edit role form is returned

  # evidence: ev-a0ed6a0589 routes/web.php:302
  @query:ShowEditRoleForm @confidence:strong
  Scenario: An unauthenticated user cannot show the edit role form
    # evidence: ev-5ce23587e3 routes/web.php:302
    Given a user who is not signed in
    # evidence: ev-a0ed6a0589 routes/web.php:302
    When the user shows the edit role form
    # evidence: ev-5ce23587e3 routes/web.php:302
    Then the request is denied as unauthorized

  # evidence: ev-a0ed6a0589 routes/web.php:302
  @query:ShowEditRoleForm @confidence:strong
  Scenario: A user without the user-roles-manage permission cannot show the edit role form
    # evidence: ev-4f6cdd2dee app/Users/Controllers/RoleController.php:96
    Given a user without the "user-roles-manage" permission
    # evidence: ev-a0ed6a0589 routes/web.php:302
    When the user shows the edit role form
    # evidence: ev-4f6cdd2dee app/Users/Controllers/RoleController.php:96
    Then the request is denied as forbidden

  # evidence: ev-20eae51f85 routes/web.php:303
  @command:UpdateRoleSettings @confidence:strong
  Scenario: Update the role settings
    # evidence: ev-96fb6f1e57 routes/web.php:303, ev-d132ebc443 app/Users/Controllers/RoleController.php:109
    Given a signed-in user
    # evidence: ev-20eae51f85 routes/web.php:303
    And an existing role settings
    # evidence: ev-20eae51f85 routes/web.php:303, ev-d6c2273279 app/Users/Controllers/RoleController.php:107
    When the user updates the role settings with
      | field            | rules                    |
      | display_name     | required, min 3, max 180 |
      | description      | max 180                  |
      | external_auth_id | string, max 180          |
      | permissions      | array                    |
      | mfa_enforced     | string                   |
    # evidence: ev-ac270a5d84 routes/web.php:303
    Then the role settings is updated

  # evidence: ev-20eae51f85 routes/web.php:303
  @command:UpdateRoleSettings @confidence:strong
  Scenario Outline: Updating the role settings is rejected when a field is invalid
    # evidence: ev-96fb6f1e57 routes/web.php:303, ev-d132ebc443 app/Users/Controllers/RoleController.php:109
    Given a signed-in user
    # evidence: ev-20eae51f85 routes/web.php:303
    When the user updates the role settings
    # evidence: ev-1663de9905 app/Users/Controllers/RoleController.php:115, ev-91d93481a6 app/Users/Controllers/RoleController.php:113, ev-bd03e375c8 app/Users/Controllers/RoleController.php:113, ev-c0089edb6b app/Users/Controllers/RoleController.php:114, ev-de89907ceb app/Users/Controllers/RoleController.php:111, ev-e24ca4424e app/Users/Controllers/RoleController.php:111, ev-f5fc361fa9 app/Users/Controllers/RoleController.php:112, ev-fbaeae1ad8 app/Users/Controllers/RoleController.php:111
    Then the request is rejected because the <field> is <problem>

    Examples:
      | field            | problem                        |
      # evidence: ev-f5fc361fa9 app/Users/Controllers/RoleController.php:112
      | description      | not small enough (at most 180) |
      # evidence: ev-fbaeae1ad8 app/Users/Controllers/RoleController.php:111
      | display name     | missing                        |
      # evidence: ev-e24ca4424e app/Users/Controllers/RoleController.php:111
      | display name     | not large enough (at least 3)  |
      # evidence: ev-de89907ceb app/Users/Controllers/RoleController.php:111
      | display name     | not small enough (at most 180) |
      # evidence: ev-bd03e375c8 app/Users/Controllers/RoleController.php:113
      | external auth id | not a text                     |
      # evidence: ev-91d93481a6 app/Users/Controllers/RoleController.php:113
      | external auth id | not small enough (at most 180) |
      # evidence: ev-1663de9905 app/Users/Controllers/RoleController.php:115
      | mfa enforced     | not a text                     |
      # evidence: ev-c0089edb6b app/Users/Controllers/RoleController.php:114
      | permissions      | not a list                     |

  # evidence: ev-20eae51f85 routes/web.php:303
  @command:UpdateRoleSettings @confidence:strong
  Scenario: An unauthenticated user cannot update the role settings
    # evidence: ev-96fb6f1e57 routes/web.php:303
    Given a user who is not signed in
    # evidence: ev-20eae51f85 routes/web.php:303
    When the user updates the role settings
    # evidence: ev-96fb6f1e57 routes/web.php:303
    Then the request is denied as unauthorized

  # evidence: ev-20eae51f85 routes/web.php:303
  @command:UpdateRoleSettings @confidence:strong
  Scenario: A user without the user-roles-manage permission cannot update the role settings
    # evidence: ev-d132ebc443 app/Users/Controllers/RoleController.php:109
    Given a user without the "user-roles-manage" permission
    # evidence: ev-20eae51f85 routes/web.php:303
    When the user updates the role settings
    # evidence: ev-d132ebc443 app/Users/Controllers/RoleController.php:109
    Then the request is denied as forbidden

  # evidence: ev-008c6d35cc routes/web.php:301
  @command:DeleteRoleSettings @confidence:strong
  Scenario: Delete the role settings
    # evidence: ev-3e34b05add app/Users/Controllers/RoleController.php:150, ev-747d39345b routes/web.php:301
    Given a signed-in user
    # evidence: ev-008c6d35cc routes/web.php:301
    And an existing role settings
    # evidence: ev-008c6d35cc routes/web.php:301
    When the user deletes the role settings
    # evidence: ev-cecf9be4e8 routes/web.php:301
    Then the role settings is deleted

  # evidence: ev-008c6d35cc routes/web.php:301
  @command:DeleteRoleSettings @confidence:strong
  Scenario: An unauthenticated user cannot delete the role settings
    # evidence: ev-747d39345b routes/web.php:301
    Given a user who is not signed in
    # evidence: ev-008c6d35cc routes/web.php:301
    When the user deletes the role settings
    # evidence: ev-747d39345b routes/web.php:301
    Then the request is denied as unauthorized

  # evidence: ev-008c6d35cc routes/web.php:301
  @command:DeleteRoleSettings @confidence:strong
  Scenario: A user without the user-roles-manage permission cannot delete the role settings
    # evidence: ev-3e34b05add app/Users/Controllers/RoleController.php:150
    Given a user without the "user-roles-manage" permission
    # evidence: ev-008c6d35cc routes/web.php:301
    When the user deletes the role settings
    # evidence: ev-3e34b05add app/Users/Controllers/RoleController.php:150
    Then the request is denied as forbidden

  # evidence: ev-d167294024 routes/web.php:300
  @query:ShowDeleteRoleForm @confidence:strong
  Scenario: Show the delete role form
    # evidence: ev-c36532b2db app/Users/Controllers/RoleController.php:131, ev-cff4b375a6 routes/web.php:300
    Given a signed-in user
    # evidence: ev-d167294024 routes/web.php:300
    And an existing role
    # evidence: ev-d167294024 routes/web.php:300
    When the user shows the delete role form
    # evidence: ev-c1520fdc89 routes/web.php:300
    Then the delete role form is returned

  # evidence: ev-d167294024 routes/web.php:300
  @query:ShowDeleteRoleForm @confidence:strong
  Scenario: An unauthenticated user cannot show the delete role form
    # evidence: ev-cff4b375a6 routes/web.php:300
    Given a user who is not signed in
    # evidence: ev-d167294024 routes/web.php:300
    When the user shows the delete role form
    # evidence: ev-cff4b375a6 routes/web.php:300
    Then the request is denied as unauthorized

  # evidence: ev-d167294024 routes/web.php:300
  @query:ShowDeleteRoleForm @confidence:strong
  Scenario: A user without the user-roles-manage permission cannot show the delete role form
    # evidence: ev-c36532b2db app/Users/Controllers/RoleController.php:131
    Given a user without the "user-roles-manage" permission
    # evidence: ev-d167294024 routes/web.php:300
    When the user shows the delete role form
    # evidence: ev-c36532b2db app/Users/Controllers/RoleController.php:131
    Then the request is denied as forbidden

  # evidence: ev-bd6dc8abf4 routes/web.php:298
  @query:ShowCreateRoleForm @confidence:strong
  Scenario: Show a create role form
    # evidence: ev-7eff3fd00c routes/web.php:298, ev-b42162f7ba app/Users/Controllers/RoleController.php:53
    Given a signed-in user
    # evidence: ev-bd6dc8abf4 routes/web.php:298
    When the user shows a create role form
    # evidence: ev-bdd48f047e routes/web.php:298
    Then the create role form is returned

  # evidence: ev-bd6dc8abf4 routes/web.php:298
  @query:ShowCreateRoleForm @confidence:strong
  Scenario: An unauthenticated user cannot show a create role form
    # evidence: ev-7eff3fd00c routes/web.php:298
    Given a user who is not signed in
    # evidence: ev-bd6dc8abf4 routes/web.php:298
    When the user shows a create role form
    # evidence: ev-7eff3fd00c routes/web.php:298
    Then the request is denied as unauthorized

  # evidence: ev-bd6dc8abf4 routes/web.php:298
  @query:ShowCreateRoleForm @confidence:strong
  Scenario: A user without the user-roles-manage permission cannot show a create role form
    # evidence: ev-b42162f7ba app/Users/Controllers/RoleController.php:53
    Given a user without the "user-roles-manage" permission
    # evidence: ev-bd6dc8abf4 routes/web.php:298
    When the user shows a create role form
    # evidence: ev-b42162f7ba app/Users/Controllers/RoleController.php:53
    Then the request is denied as forbidden

  # evidence: ev-84a8257cd1 routes/web.php:299
  @command:CreateRoleSettings @confidence:strong
  Scenario: Create a role settings
    # evidence: ev-1439f4a52b app/Users/Controllers/RoleController.php:75, ev-c6ada715eb routes/web.php:299
    Given a signed-in user
    # evidence: ev-0ee27605ec app/Users/Controllers/RoleController.php:73, ev-84a8257cd1 routes/web.php:299
    When the user creates a role settings with
      | field            | rules                    |
      | display_name     | required, min 3, max 180 |
      | description      | max 180                  |
      | external_auth_id | string, max 180          |
      | permissions      | array                    |
      | mfa_enforced     | string                   |
    # evidence: ev-bb6763e7e8 routes/web.php:299
    Then the role settings is created

  # evidence: ev-84a8257cd1 routes/web.php:299
  @command:CreateRoleSettings @confidence:strong
  Scenario Outline: Creating a role settings is rejected when a field is invalid
    # evidence: ev-1439f4a52b app/Users/Controllers/RoleController.php:75, ev-c6ada715eb routes/web.php:299
    Given a signed-in user
    # evidence: ev-84a8257cd1 routes/web.php:299
    When the user creates a role settings
    # evidence: ev-1b3826fb29 app/Users/Controllers/RoleController.php:78, ev-1d43996545 app/Users/Controllers/RoleController.php:81, ev-2efed106fe app/Users/Controllers/RoleController.php:79, ev-37d0adb4c8 app/Users/Controllers/RoleController.php:77, ev-735ef45c79 app/Users/Controllers/RoleController.php:77, ev-9776bd9158 app/Users/Controllers/RoleController.php:80, ev-afe005477c app/Users/Controllers/RoleController.php:77, ev-fe04001cc1 app/Users/Controllers/RoleController.php:79
    Then the request is rejected because the <field> is <problem>

    Examples:
      | field            | problem                        |
      # evidence: ev-1b3826fb29 app/Users/Controllers/RoleController.php:78
      | description      | not small enough (at most 180) |
      # evidence: ev-37d0adb4c8 app/Users/Controllers/RoleController.php:77
      | display name     | missing                        |
      # evidence: ev-afe005477c app/Users/Controllers/RoleController.php:77
      | display name     | not large enough (at least 3)  |
      # evidence: ev-735ef45c79 app/Users/Controllers/RoleController.php:77
      | display name     | not small enough (at most 180) |
      # evidence: ev-fe04001cc1 app/Users/Controllers/RoleController.php:79
      | external auth id | not a text                     |
      # evidence: ev-2efed106fe app/Users/Controllers/RoleController.php:79
      | external auth id | not small enough (at most 180) |
      # evidence: ev-1d43996545 app/Users/Controllers/RoleController.php:81
      | mfa enforced     | not a text                     |
      # evidence: ev-9776bd9158 app/Users/Controllers/RoleController.php:80
      | permissions      | not a list                     |

  # evidence: ev-84a8257cd1 routes/web.php:299
  @command:CreateRoleSettings @confidence:strong
  Scenario: An unauthenticated user cannot create a role settings
    # evidence: ev-c6ada715eb routes/web.php:299
    Given a user who is not signed in
    # evidence: ev-84a8257cd1 routes/web.php:299
    When the user creates a role settings
    # evidence: ev-c6ada715eb routes/web.php:299
    Then the request is denied as unauthorized

  # evidence: ev-84a8257cd1 routes/web.php:299
  @command:CreateRoleSettings @confidence:strong
  Scenario: A user without the user-roles-manage permission cannot create a role settings
    # evidence: ev-1439f4a52b app/Users/Controllers/RoleController.php:75
    Given a user without the "user-roles-manage" permission
    # evidence: ev-84a8257cd1 routes/web.php:299
    When the user creates a role settings
    # evidence: ev-1439f4a52b app/Users/Controllers/RoleController.php:75
    Then the request is denied as forbidden
