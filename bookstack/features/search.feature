# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:Search
Feature: Search
  Operations found in the code: GET /search/entity-selector, GET /search/entity-selector-templates, GET /search/entity/siblings, GET /search/suggest.

  # evidence: ev-f50b75f05b routes/web.php:200
  @query:SearchSelector @confidence:strong
  Scenario: Search a selector
    # evidence: ev-3bd62fb11a routes/web.php:200
    Given a signed-in user
    # evidence: ev-f50b75f05b routes/web.php:200
    When the user searches a selector
    # evidence: ev-6ab9d1f08c routes/web.php:200
    Then the selector is returned

  # evidence: ev-f50b75f05b routes/web.php:200
  @query:SearchSelector @confidence:strong
  Scenario: An unauthenticated user cannot search a selector
    # evidence: ev-3bd62fb11a routes/web.php:200
    Given a user who is not signed in
    # evidence: ev-f50b75f05b routes/web.php:200
    When the user searches a selector
    # evidence: ev-3bd62fb11a routes/web.php:200
    Then the request is denied as unauthorized

  # evidence: ev-d2dd2824ad routes/web.php:201
  @query:ListSearches @confidence:strong
  Scenario: List the searches
    # evidence: ev-19ec3ea088 routes/web.php:201
    Given a signed-in user
    # evidence: ev-d2dd2824ad routes/web.php:201
    When the user lists the searches
    # evidence: ev-7d7bf55d47 routes/web.php:201
    Then the searches are returned

  # evidence: ev-d2dd2824ad routes/web.php:201
  @query:ListSearches @confidence:strong
  Scenario: An unauthenticated user cannot list the searches
    # evidence: ev-19ec3ea088 routes/web.php:201
    Given a user who is not signed in
    # evidence: ev-d2dd2824ad routes/web.php:201
    When the user lists the searches
    # evidence: ev-19ec3ea088 routes/web.php:201
    Then the request is denied as unauthorized

  # evidence: ev-18014c6c9b routes/web.php:199
  @query:SearchSiblings @confidence:strong
  Scenario: Search a siblings
    # evidence: ev-e25a973c5c routes/web.php:199
    Given a signed-in user
    # evidence: ev-18014c6c9b routes/web.php:199
    When the user searches a siblings
    # evidence: ev-99b7356a9c routes/web.php:199
    Then the siblings is returned

  # evidence: ev-18014c6c9b routes/web.php:199
  @query:SearchSiblings @confidence:strong
  Scenario: An unauthenticated user cannot search a siblings
    # evidence: ev-e25a973c5c routes/web.php:199
    Given a user who is not signed in
    # evidence: ev-18014c6c9b routes/web.php:199
    When the user searches a siblings
    # evidence: ev-e25a973c5c routes/web.php:199
    Then the request is denied as unauthorized

  # evidence: ev-920b8f9531 routes/web.php:202
  @query:SearchSuggestions @confidence:strong
  Scenario: Search a suggestions
    # evidence: ev-4ee6e83717 routes/web.php:202
    Given a signed-in user
    # evidence: ev-920b8f9531 routes/web.php:202
    When the user searches a suggestions
    # evidence: ev-3478489d0e routes/web.php:202
    Then the suggestions is returned

  # evidence: ev-920b8f9531 routes/web.php:202
  @query:SearchSuggestions @confidence:strong
  Scenario: An unauthenticated user cannot search a suggestions
    # evidence: ev-4ee6e83717 routes/web.php:202
    Given a user who is not signed in
    # evidence: ev-920b8f9531 routes/web.php:202
    When the user searches a suggestions
    # evidence: ev-4ee6e83717 routes/web.php:202
    Then the request is denied as unauthorized
