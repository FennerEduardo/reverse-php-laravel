# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:Rule
Feature: Rule
  Operations found in the code: POST /settings/sorting/rules, DELETE /settings/sorting/rules/{id}, GET /settings/sorting/rules/{id}, PUT /settings/sorting/rules/{id}, GET /settings/sorting/rules/new.

  # evidence: ev-af3efd175e routes/web.php:316
  @command:CreateRule @confidence:strong
  Scenario: Create a rule
    # evidence: ev-6a76e3c5e0 routes/web.php:316
    Given a signed-in user
    # evidence: ev-af3efd175e routes/web.php:316
    When the user creates a rule
    # evidence: ev-2fe912a3ab routes/web.php:316
    Then the rule is created

  # evidence: ev-af3efd175e routes/web.php:316
  @command:CreateRule @confidence:strong
  Scenario: An unauthenticated user cannot create a rule
    # evidence: ev-6a76e3c5e0 routes/web.php:316
    Given a user who is not signed in
    # evidence: ev-af3efd175e routes/web.php:316
    When the user creates a rule
    # evidence: ev-6a76e3c5e0 routes/web.php:316
    Then the request is denied as unauthorized

  # evidence: ev-fbd192f2b6 routes/web.php:319
  @command:DeleteRule @confidence:strong
  Scenario: Delete the rule
    # evidence: ev-b740628f5a routes/web.php:319
    Given a signed-in user
    # evidence: ev-fbd192f2b6 routes/web.php:319
    And an existing rule
    # evidence: ev-fbd192f2b6 routes/web.php:319
    When the user deletes the rule
    # evidence: ev-bfaeab63c2 routes/web.php:319
    Then the rule is deleted

  # evidence: ev-fbd192f2b6 routes/web.php:319
  @command:DeleteRule @confidence:strong
  Scenario: An unauthenticated user cannot delete the rule
    # evidence: ev-b740628f5a routes/web.php:319
    Given a user who is not signed in
    # evidence: ev-fbd192f2b6 routes/web.php:319
    When the user deletes the rule
    # evidence: ev-b740628f5a routes/web.php:319
    Then the request is denied as unauthorized

  # evidence: ev-85dc27f9a1 routes/web.php:317
  @query:ShowEditRuleForm @confidence:strong
  Scenario: Show the edit rule form
    # evidence: ev-7b22e62e5d routes/web.php:317
    Given a signed-in user
    # evidence: ev-85dc27f9a1 routes/web.php:317
    And an existing edit rule form
    # evidence: ev-85dc27f9a1 routes/web.php:317
    When the user shows the edit rule form
    # evidence: ev-766a1b8ab8 routes/web.php:317
    Then the edit rule form is returned

  # evidence: ev-85dc27f9a1 routes/web.php:317
  @query:ShowEditRuleForm @confidence:strong
  Scenario: An unauthenticated user cannot show the edit rule form
    # evidence: ev-7b22e62e5d routes/web.php:317
    Given a user who is not signed in
    # evidence: ev-85dc27f9a1 routes/web.php:317
    When the user shows the edit rule form
    # evidence: ev-7b22e62e5d routes/web.php:317
    Then the request is denied as unauthorized

  # evidence: ev-7c92c361ab routes/web.php:318
  @command:UpdateRule @confidence:strong
  Scenario: Update the rule
    # evidence: ev-f1339bd753 routes/web.php:318
    Given a signed-in user
    # evidence: ev-7c92c361ab routes/web.php:318
    And an existing rule
    # evidence: ev-7c92c361ab routes/web.php:318
    When the user updates the rule
    # evidence: ev-af8120a318 routes/web.php:318
    Then the rule is updated

  # evidence: ev-7c92c361ab routes/web.php:318
  @command:UpdateRule @confidence:strong
  Scenario: An unauthenticated user cannot update the rule
    # evidence: ev-f1339bd753 routes/web.php:318
    Given a user who is not signed in
    # evidence: ev-7c92c361ab routes/web.php:318
    When the user updates the rule
    # evidence: ev-f1339bd753 routes/web.php:318
    Then the request is denied as unauthorized

  # evidence: ev-5e4ee47f4b routes/web.php:315
  @query:ShowCreateRuleForm @confidence:strong
  Scenario: Show a create rule form
    # evidence: ev-3586c1d553 routes/web.php:315
    Given a signed-in user
    # evidence: ev-5e4ee47f4b routes/web.php:315
    When the user shows a create rule form
    # evidence: ev-1632090345 routes/web.php:315
    Then the create rule form is returned

  # evidence: ev-5e4ee47f4b routes/web.php:315
  @query:ShowCreateRuleForm @confidence:strong
  Scenario: An unauthenticated user cannot show a create rule form
    # evidence: ev-3586c1d553 routes/web.php:315
    Given a user who is not signed in
    # evidence: ev-5e4ee47f4b routes/web.php:315
    When the user shows a create rule form
    # evidence: ev-3586c1d553 routes/web.php:315
    Then the request is denied as unauthorized
