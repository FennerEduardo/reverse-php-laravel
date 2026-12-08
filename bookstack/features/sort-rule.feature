# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:SortRule
Feature: SortRule
  Operations found in the code: POST /settings/sorting/rules, DELETE /settings/sorting/rules/{id}, GET /settings/sorting/rules/{id}, PUT /settings/sorting/rules/{id}, GET /settings/sorting/rules/new.
  References: Book.

  # evidence: ev-af3efd175e routes/web.php:316
  @command:CreateSortRule @confidence:strong
  Scenario: Create a sort rule
    # evidence: ev-6a76e3c5e0 routes/web.php:316
    Given a signed-in user
    # evidence: ev-af3efd175e routes/web.php:316
    When the user creates a sort rule
    # evidence: ev-2fe912a3ab routes/web.php:316
    Then the sort rule is created

  # evidence: ev-af3efd175e routes/web.php:316
  @command:CreateSortRule @confidence:strong
  Scenario: An unauthenticated user cannot create a sort rule
    # evidence: ev-6a76e3c5e0 routes/web.php:316
    Given a user who is not signed in
    # evidence: ev-af3efd175e routes/web.php:316
    When the user creates a sort rule
    # evidence: ev-6a76e3c5e0 routes/web.php:316
    Then the request is denied as unauthorized

  # evidence: ev-fbd192f2b6 routes/web.php:319
  @command:DeleteSortRule @confidence:strong
  Scenario: Delete the sort rule
    # evidence: ev-b740628f5a routes/web.php:319
    Given a signed-in user
    # evidence: ev-fbd192f2b6 routes/web.php:319
    And an existing sort rule
    # evidence: ev-fbd192f2b6 routes/web.php:319
    When the user deletes the sort rule
    # evidence: ev-bfaeab63c2 routes/web.php:319
    Then the sort rule is deleted

  # evidence: ev-fbd192f2b6 routes/web.php:319
  @command:DeleteSortRule @confidence:strong
  Scenario: An unauthenticated user cannot delete the sort rule
    # evidence: ev-b740628f5a routes/web.php:319
    Given a user who is not signed in
    # evidence: ev-fbd192f2b6 routes/web.php:319
    When the user deletes the sort rule
    # evidence: ev-b740628f5a routes/web.php:319
    Then the request is denied as unauthorized

  # evidence: ev-85dc27f9a1 routes/web.php:317
  @query:ShowEditSortRuleForm @confidence:strong
  Scenario: Show the edit sort rule form
    # evidence: ev-7b22e62e5d routes/web.php:317
    Given a signed-in user
    # evidence: ev-85dc27f9a1 routes/web.php:317
    And an existing sort rule
    # evidence: ev-85dc27f9a1 routes/web.php:317
    When the user shows the edit sort rule form
    # evidence: ev-766a1b8ab8 routes/web.php:317
    Then the edit sort rule form is returned

  # evidence: ev-85dc27f9a1 routes/web.php:317
  @query:ShowEditSortRuleForm @confidence:strong
  Scenario: An unauthenticated user cannot show the edit sort rule form
    # evidence: ev-7b22e62e5d routes/web.php:317
    Given a user who is not signed in
    # evidence: ev-85dc27f9a1 routes/web.php:317
    When the user shows the edit sort rule form
    # evidence: ev-7b22e62e5d routes/web.php:317
    Then the request is denied as unauthorized

  # evidence: ev-7c92c361ab routes/web.php:318
  @command:UpdateSortRule @confidence:strong
  Scenario: Update the sort rule
    # evidence: ev-f1339bd753 routes/web.php:318
    Given a signed-in user
    # evidence: ev-7c92c361ab routes/web.php:318
    And an existing sort rule
    # evidence: ev-7c92c361ab routes/web.php:318
    When the user updates the sort rule
    # evidence: ev-af8120a318 routes/web.php:318
    Then the sort rule is updated

  # evidence: ev-7c92c361ab routes/web.php:318
  @command:UpdateSortRule @confidence:strong
  Scenario: An unauthenticated user cannot update the sort rule
    # evidence: ev-f1339bd753 routes/web.php:318
    Given a user who is not signed in
    # evidence: ev-7c92c361ab routes/web.php:318
    When the user updates the sort rule
    # evidence: ev-f1339bd753 routes/web.php:318
    Then the request is denied as unauthorized

  # evidence: ev-5e4ee47f4b routes/web.php:315
  @query:ShowCreateSortRuleForm @confidence:strong
  Scenario: Show a create sort rule form
    # evidence: ev-3586c1d553 routes/web.php:315
    Given a signed-in user
    # evidence: ev-5e4ee47f4b routes/web.php:315
    When the user shows a create sort rule form
    # evidence: ev-1632090345 routes/web.php:315
    Then the create sort rule form is returned

  # evidence: ev-5e4ee47f4b routes/web.php:315
  @query:ShowCreateSortRuleForm @confidence:strong
  Scenario: An unauthenticated user cannot show a create sort rule form
    # evidence: ev-3586c1d553 routes/web.php:315
    Given a user who is not signed in
    # evidence: ev-5e4ee47f4b routes/web.php:315
    When the user shows a create sort rule form
    # evidence: ev-3586c1d553 routes/web.php:315
    Then the request is denied as unauthorized
