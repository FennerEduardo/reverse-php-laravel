# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:UserPreferences
Feature: UserPreferences
  Operations found in the code: PATCH /preferences/change-expansion/{type}, PATCH /preferences/change-sort/{type}, PATCH /preferences/change-view/{type}, PATCH /preferences/toggle-dark-mode, PATCH /preferences/update-code-language-favourite.

  # evidence: ev-18ca4a34c9 routes/web.php:279
  @command:ChangeExpansion @confidence:strong
  Scenario: Change the expansion
    # evidence: ev-9ec013e33b routes/web.php:279
    Given a signed-in user
    # evidence: ev-18ca4a34c9 routes/web.php:279
    And an existing expansion
    # evidence: ev-18ca4a34c9 routes/web.php:279
    When the user changes the expansion
    # evidence: ev-990e4efb16 routes/web.php:279
    Then the expansion is changed

  # evidence: ev-18ca4a34c9 routes/web.php:279
  @command:ChangeExpansion @confidence:strong
  Scenario: An unauthenticated user cannot change the expansion
    # evidence: ev-9ec013e33b routes/web.php:279
    Given a user who is not signed in
    # evidence: ev-18ca4a34c9 routes/web.php:279
    When the user changes the expansion
    # evidence: ev-9ec013e33b routes/web.php:279
    Then the request is denied as unauthorized

  # evidence: ev-6145f637bd routes/web.php:278
  @command:ChangeSort @confidence:strong
  Scenario: Change the sort
    # evidence: ev-e128cad22c routes/web.php:278
    Given a signed-in user
    # evidence: ev-6145f637bd routes/web.php:278
    And an existing sort
    # evidence: ev-6145f637bd routes/web.php:278
    When the user changes the sort
    # evidence: ev-0a031cfaa8 routes/web.php:278
    Then the sort is changed

  # evidence: ev-6145f637bd routes/web.php:278
  @command:ChangeSort @confidence:strong
  Scenario: An unauthenticated user cannot change the sort
    # evidence: ev-e128cad22c routes/web.php:278
    Given a user who is not signed in
    # evidence: ev-6145f637bd routes/web.php:278
    When the user changes the sort
    # evidence: ev-e128cad22c routes/web.php:278
    Then the request is denied as unauthorized

  # evidence: ev-165cd124d9 routes/web.php:277
  @command:ChangeView @confidence:strong
  Scenario: Change the view
    # evidence: ev-34bb7e4d8b routes/web.php:277
    Given a signed-in user
    # evidence: ev-165cd124d9 routes/web.php:277
    And an existing view
    # evidence: ev-165cd124d9 routes/web.php:277
    When the user changes the view
    # evidence: ev-d7106d20b5 routes/web.php:277
    Then the view is changed

  # evidence: ev-165cd124d9 routes/web.php:277
  @command:ChangeView @confidence:strong
  Scenario: An unauthenticated user cannot change the view
    # evidence: ev-34bb7e4d8b routes/web.php:277
    Given a user who is not signed in
    # evidence: ev-165cd124d9 routes/web.php:277
    When the user changes the view
    # evidence: ev-34bb7e4d8b routes/web.php:277
    Then the request is denied as unauthorized

  # evidence: ev-6bbfbe6bf8 routes/web.php:280
  @command:ToggleDarkMode @confidence:strong
  Scenario: Toggle a dark mode
    # evidence: ev-d3e11391ca routes/web.php:280
    Given a signed-in user
    # evidence: ev-6bbfbe6bf8 routes/web.php:280
    When the user toggles a dark mode
    # evidence: ev-6c829fe0c8 routes/web.php:280
    Then the dark mode is toggled

  # evidence: ev-6bbfbe6bf8 routes/web.php:280
  @command:ToggleDarkMode @confidence:strong
  Scenario: An unauthenticated user cannot toggle a dark mode
    # evidence: ev-d3e11391ca routes/web.php:280
    Given a user who is not signed in
    # evidence: ev-6bbfbe6bf8 routes/web.php:280
    When the user toggles a dark mode
    # evidence: ev-d3e11391ca routes/web.php:280
    Then the request is denied as unauthorized

  # evidence: ev-fd31bdddbd routes/web.php:281
  @command:UpdateCodeLanguageFavourite @confidence:strong
  Scenario: Update a code language favourite
    # evidence: ev-35891e6fb7 routes/web.php:281
    Given a signed-in user
    # evidence: ev-db6bfd3f81 app/Users/Controllers/UserPreferencesController.php:88, ev-fd31bdddbd routes/web.php:281
    When the user updates a code language favourite with
      | field    | rules                    |
      | language | required, string, max 20 |
      | active   | required                 |
    # evidence: ev-d0f50f0f01 routes/web.php:281
    Then the code language favourite is updated

  # evidence: ev-fd31bdddbd routes/web.php:281
  @command:UpdateCodeLanguageFavourite @confidence:strong
  Scenario Outline: Updating a code language favourite is rejected when a field is invalid
    # evidence: ev-35891e6fb7 routes/web.php:281
    Given a signed-in user
    # evidence: ev-fd31bdddbd routes/web.php:281
    When the user updates a code language favourite
    # evidence: ev-a44a92901a app/Users/Controllers/UserPreferencesController.php:92, ev-b4065a853a app/Users/Controllers/UserPreferencesController.php:91, ev-c6f67c5745 app/Users/Controllers/UserPreferencesController.php:91, ev-c8098bddbc app/Users/Controllers/UserPreferencesController.php:91
    Then the request is rejected because the <field> is <problem>

    Examples:
      | field    | problem                       |
      # evidence: ev-a44a92901a app/Users/Controllers/UserPreferencesController.php:92
      | active   | missing                       |
      # evidence: ev-b4065a853a app/Users/Controllers/UserPreferencesController.php:91
      | language | missing                       |
      # evidence: ev-c6f67c5745 app/Users/Controllers/UserPreferencesController.php:91
      | language | not a text                    |
      # evidence: ev-c8098bddbc app/Users/Controllers/UserPreferencesController.php:91
      | language | not small enough (at most 20) |

  # evidence: ev-fd31bdddbd routes/web.php:281
  @command:UpdateCodeLanguageFavourite @confidence:strong
  Scenario: An unauthenticated user cannot update a code language favourite
    # evidence: ev-35891e6fb7 routes/web.php:281
    Given a user who is not signed in
    # evidence: ev-fd31bdddbd routes/web.php:281
    When the user updates a code language favourite
    # evidence: ev-35891e6fb7 routes/web.php:281
    Then the request is denied as unauthorized
