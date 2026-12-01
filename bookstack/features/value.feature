# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:Value
Feature: Value
  Operations found in the code: GET /ajax/tags/suggest/values.

  # evidence: ev-180137ef6f routes/web.php:183
  @query:GetValueSuggestions @confidence:strong
  Scenario: Retrieve the value suggestions
    # evidence: ev-48d5284bee routes/web.php:183
    Given a signed-in user
    # evidence: ev-180137ef6f routes/web.php:183
    When the user retrieves the value suggestions
    # evidence: ev-35a9729b99 routes/web.php:183
    Then the value suggestions is returned

  # evidence: ev-180137ef6f routes/web.php:183
  @query:GetValueSuggestions @confidence:strong
  Scenario: An unauthenticated user cannot retrieve the value suggestions
    # evidence: ev-48d5284bee routes/web.php:183
    Given a user who is not signed in
    # evidence: ev-180137ef6f routes/web.php:183
    When the user retrieves the value suggestions
    # evidence: ev-48d5284bee routes/web.php:183
    Then the request is denied as unauthorized
