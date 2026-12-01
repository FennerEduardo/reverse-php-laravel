# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:SearchApi
Feature: SearchApi
  Operations found in the code: GET /api/search, GET /api/search/book/{id}, GET /api/search/chapter/{id}.

  # evidence: ev-20c935e3db routes/api.php:109, ev-3044411f5e routes/web.php:196
  @query:ViewSearchPage @confidence:strong
  Scenario: View the search page
    # evidence: ev-83b0d5c37a routes/web.php:196
    Given a signed-in user
    # evidence: ev-20c935e3db routes/api.php:109, ev-3044411f5e routes/web.php:196
    When the user views the search page
    # evidence: ev-6ff5a5aa8e routes/api.php:109, ev-aaf0a3828a routes/web.php:196
    Then the search page is returned

  # evidence: ev-20c935e3db routes/api.php:109, ev-3044411f5e routes/web.php:196
  @query:ViewSearchPage @confidence:strong
  Scenario: An unauthenticated user cannot view the search page
    # evidence: ev-83b0d5c37a routes/web.php:196
    Given a user who is not signed in
    # evidence: ev-20c935e3db routes/api.php:109, ev-3044411f5e routes/web.php:196
    When the user views the search page
    # evidence: ev-83b0d5c37a routes/web.php:196
    Then the request is denied as unauthorized

  # evidence: ev-2e8fd31e4b routes/api.php:110, ev-aa29f5eeef routes/web.php:197
  @query:BookSearchApi @confidence:strong
  Scenario: Book the search api
    # evidence: ev-3d9e221434 routes/web.php:197
    Given a signed-in user
    # evidence: ev-2e8fd31e4b routes/api.php:110, ev-aa29f5eeef routes/web.php:197
    And an existing search api
    # evidence: ev-2e8fd31e4b routes/api.php:110, ev-aa29f5eeef routes/web.php:197
    When the user books the search api
    # evidence: ev-309e013ab8 routes/web.php:197, ev-cb1bcad128 routes/api.php:110
    Then the search api is returned

  # evidence: ev-2e8fd31e4b routes/api.php:110, ev-aa29f5eeef routes/web.php:197
  @query:BookSearchApi @confidence:strong
  Scenario: An unauthenticated user cannot book the search api
    # evidence: ev-3d9e221434 routes/web.php:197
    Given a user who is not signed in
    # evidence: ev-2e8fd31e4b routes/api.php:110, ev-aa29f5eeef routes/web.php:197
    When the user books the search api
    # evidence: ev-3d9e221434 routes/web.php:197
    Then the request is denied as unauthorized

  # evidence: ev-498a71e581 routes/api.php:111, ev-ec0b7461e5 routes/web.php:198
  @query:GetSearchApi @confidence:strong
  Scenario: Retrieve the search api
    # evidence: ev-47d4b32c88 routes/web.php:198
    Given a signed-in user
    # evidence: ev-498a71e581 routes/api.php:111, ev-ec0b7461e5 routes/web.php:198
    And an existing search api
    # evidence: ev-498a71e581 routes/api.php:111, ev-ec0b7461e5 routes/web.php:198
    When the user retrieves the search api
    # evidence: ev-3c3ce582bc routes/api.php:111, ev-f96d33ef3e routes/web.php:198
    Then the search api is returned

  # evidence: ev-498a71e581 routes/api.php:111, ev-ec0b7461e5 routes/web.php:198
  @query:GetSearchApi @confidence:strong
  Scenario: An unauthenticated user cannot retrieve the search api
    # evidence: ev-47d4b32c88 routes/web.php:198
    Given a user who is not signed in
    # evidence: ev-498a71e581 routes/api.php:111, ev-ec0b7461e5 routes/web.php:198
    When the user retrieves the search api
    # evidence: ev-47d4b32c88 routes/web.php:198
    Then the request is denied as unauthorized
