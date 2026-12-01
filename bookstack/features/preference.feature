# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:Preference
Feature: Preference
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
  @command:UpdatePreference @confidence:strong
  Scenario: Update a preference
    # evidence: ev-d3e11391ca routes/web.php:280
    Given a signed-in user
    # evidence: ev-6bbfbe6bf8 routes/web.php:280
    When the user updates a preference
    # evidence: ev-6c829fe0c8 routes/web.php:280
    Then the preference is updated

  # evidence: ev-6bbfbe6bf8 routes/web.php:280
  @command:UpdatePreference @confidence:strong
  Scenario: An unauthenticated user cannot update a preference
    # evidence: ev-d3e11391ca routes/web.php:280
    Given a user who is not signed in
    # evidence: ev-6bbfbe6bf8 routes/web.php:280
    When the user updates a preference
    # evidence: ev-d3e11391ca routes/web.php:280
    Then the request is denied as unauthorized

  # evidence: ev-fd31bdddbd routes/web.php:281
  @command:UpdateCodeLanguageFavourite @confidence:strong
  Scenario: Update a code language favourite
    # evidence: ev-35891e6fb7 routes/web.php:281
    Given a signed-in user
    # evidence: ev-fd31bdddbd routes/web.php:281
    When the user updates a code language favourite
    # evidence: ev-d0f50f0f01 routes/web.php:281
    Then the code language favourite is updated

  # evidence: ev-fd31bdddbd routes/web.php:281
  @command:UpdateCodeLanguageFavourite @confidence:strong
  Scenario: An unauthenticated user cannot update a code language favourite
    # evidence: ev-35891e6fb7 routes/web.php:281
    Given a user who is not signed in
    # evidence: ev-fd31bdddbd routes/web.php:281
    When the user updates a code language favourite
    # evidence: ev-35891e6fb7 routes/web.php:281
    Then the request is denied as unauthorized
