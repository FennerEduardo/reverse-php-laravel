# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:Layout
Feature: Layout
  Operations found in the code: GET /layouts/{location}, PUT /layouts/{location}, PUT /layouts/{location}/reset.

  # evidence: ev-3303dc67f2 routes/web.php:284
  @query:ShowEditLayoutForm @confidence:strong
  Scenario: Show the edit layout form
    # evidence: ev-39ff5761c0 routes/web.php:284
    Given a signed-in user
    # evidence: ev-3303dc67f2 routes/web.php:284
    And an existing edit layout form
    # evidence: ev-3303dc67f2 routes/web.php:284
    When the user shows the edit layout form
    # evidence: ev-9abbfd2d73 routes/web.php:284
    Then the edit layout form is returned

  # evidence: ev-3303dc67f2 routes/web.php:284
  @query:ShowEditLayoutForm @confidence:strong
  Scenario: An unauthenticated user cannot show the edit layout form
    # evidence: ev-39ff5761c0 routes/web.php:284
    Given a user who is not signed in
    # evidence: ev-3303dc67f2 routes/web.php:284
    When the user shows the edit layout form
    # evidence: ev-39ff5761c0 routes/web.php:284
    Then the request is denied as unauthorized

  # evidence: ev-d49a482b4d routes/web.php:285
  @command:UpdateLayout @confidence:strong
  Scenario: Update the layout
    # evidence: ev-f30511beb7 routes/web.php:285
    Given a signed-in user
    # evidence: ev-d49a482b4d routes/web.php:285
    And an existing layout
    # evidence: ev-d49a482b4d routes/web.php:285
    When the user updates the layout
    # evidence: ev-dc3cc5147d routes/web.php:285
    Then the layout is updated

  # evidence: ev-d49a482b4d routes/web.php:285
  @command:UpdateLayout @confidence:strong
  Scenario: An unauthenticated user cannot update the layout
    # evidence: ev-f30511beb7 routes/web.php:285
    Given a user who is not signed in
    # evidence: ev-d49a482b4d routes/web.php:285
    When the user updates the layout
    # evidence: ev-f30511beb7 routes/web.php:285
    Then the request is denied as unauthorized

  # evidence: ev-37eec339f3 routes/web.php:286
  @command:ResetLayout @confidence:strong
  Scenario: Reset the layout
    # evidence: ev-a08f819a00 routes/web.php:286
    Given a signed-in user
    # evidence: ev-37eec339f3 routes/web.php:286
    And an existing layout
    # evidence: ev-37eec339f3 routes/web.php:286
    When the user resets the layout
    # evidence: ev-5065fcfba4 routes/web.php:286
    Then the layout is reseted

  # evidence: ev-37eec339f3 routes/web.php:286
  @command:ResetLayout @confidence:strong
  Scenario: An unauthenticated user cannot reset the layout
    # evidence: ev-a08f819a00 routes/web.php:286
    Given a user who is not signed in
    # evidence: ev-37eec339f3 routes/web.php:286
    When the user resets the layout
    # evidence: ev-a08f819a00 routes/web.php:286
    Then the request is denied as unauthorized
