# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:Name
Feature: Name
  Operations found in the code: GET /ajax/tags/suggest/names, GET /api/tags/names.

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

  # evidence: ev-3424ab607b routes/api.php:115
  @query:ListNames @confidence:inferred
  Scenario: List the names
    # evidence: ev-3424ab607b routes/api.php:115
    When the user lists the names
    # evidence: ev-be6ccaa393 routes/api.php:115
    Then the names are returned
