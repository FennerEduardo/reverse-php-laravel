# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:Tag
Feature: Tag
  Operations found in the code: GET /ajax/tags/suggest/names, GET /ajax/tags/suggest/values, GET /api/tags/values-for-name, GET /tags.
  References: JointPermission.

  # evidence: ev-12089d7fb1 routes/web.php:182
  @query:GetNameSuggestions @confidence:strong
  Scenario: Retrieve the name suggestions
    # evidence: ev-d08824a270 routes/web.php:182
    Given a signed-in user
    # evidence: ev-12089d7fb1 routes/web.php:182
    When the user retrieves the name suggestions
    # evidence: ev-81e3c2895b routes/web.php:182
    Then the name suggestions is returned

  # evidence: ev-12089d7fb1 routes/web.php:182
  @query:GetNameSuggestions @confidence:strong
  Scenario: An unauthenticated user cannot retrieve the name suggestions
    # evidence: ev-d08824a270 routes/web.php:182
    Given a user who is not signed in
    # evidence: ev-12089d7fb1 routes/web.php:182
    When the user retrieves the name suggestions
    # evidence: ev-d08824a270 routes/web.php:182
    Then the request is denied as unauthorized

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

  # evidence: ev-9cb3b6dbc0 routes/api.php:116
  @query:ListValues @confidence:inferred
  Scenario: List the values
    # evidence: ev-9cb3b6dbc0 routes/api.php:116
    When the user lists the values
    # evidence: ev-5d0bf019d8 routes/api.php:116
    Then the values are returned

  # evidence: ev-de6c0e5f96 routes/web.php:181
  @query:ListTags @confidence:strong
  Scenario: List the tags
    # evidence: ev-8f4702d7e7 routes/web.php:181
    Given a signed-in user
    # evidence: ev-de6c0e5f96 routes/web.php:181
    When the user lists the tags
    # evidence: ev-d972bfa6b7 routes/web.php:181
    Then the tags are returned

  # evidence: ev-de6c0e5f96 routes/web.php:181
  @query:ListTags @confidence:strong
  Scenario: An unauthenticated user cannot list the tags
    # evidence: ev-8f4702d7e7 routes/web.php:181
    Given a user who is not signed in
    # evidence: ev-de6c0e5f96 routes/web.php:181
    When the user lists the tags
    # evidence: ev-8f4702d7e7 routes/web.php:181
    Then the request is denied as unauthorized
