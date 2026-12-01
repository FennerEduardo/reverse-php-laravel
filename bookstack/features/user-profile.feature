# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:UserProfile
Feature: UserProfile
  Operations found in the code: GET /user/{slug}.

  # evidence: ev-99a29d9926 routes/web.php:150
  @query:GetUserProfile @confidence:strong
  Scenario: Retrieve the user profile
    # evidence: ev-1f10f9fc7c routes/web.php:150
    Given a signed-in user
    # evidence: ev-99a29d9926 routes/web.php:150
    And an existing user profile
    # evidence: ev-99a29d9926 routes/web.php:150
    When the user retrieves the user profile
    # evidence: ev-25e12f4a5f routes/web.php:150
    Then the user profile is returned

  # evidence: ev-99a29d9926 routes/web.php:150
  @query:GetUserProfile @confidence:strong
  Scenario: An unauthenticated user cannot retrieve the user profile
    # evidence: ev-1f10f9fc7c routes/web.php:150
    Given a user who is not signed in
    # evidence: ev-99a29d9926 routes/web.php:150
    When the user retrieves the user profile
    # evidence: ev-1f10f9fc7c routes/web.php:150
    Then the request is denied as unauthorized
