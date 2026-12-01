# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:Home
Feature: Home
  Operations found in the code: GET /, GET /home.

  # evidence: ev-5879e8247e routes/web.php:228
  @query:ListHomes @confidence:strong
  Scenario: List the homes
    # evidence: ev-54c8e03414 routes/web.php:228
    Given a signed-in user
    # evidence: ev-5879e8247e routes/web.php:228
    When the user lists the homes
    # evidence: ev-39f2ae7b68 routes/web.php:228
    Then the homes are returned

  # evidence: ev-5879e8247e routes/web.php:228
  @query:ListHomes @confidence:strong
  Scenario: An unauthenticated user cannot list the homes
    # evidence: ev-54c8e03414 routes/web.php:228
    Given a user who is not signed in
    # evidence: ev-5879e8247e routes/web.php:228
    When the user lists the homes
    # evidence: ev-54c8e03414 routes/web.php:228
    Then the request is denied as unauthorized

  # evidence: ev-eed9429a96 routes/web.php:229
  @query:ViewHomePage @confidence:strong
  Scenario: View the home page
    # evidence: ev-79fad14482 routes/web.php:229
    Given a signed-in user
    # evidence: ev-eed9429a96 routes/web.php:229
    When the user views the home page
    # evidence: ev-8a145e5f33 routes/web.php:229
    Then the home page is returned

  # evidence: ev-eed9429a96 routes/web.php:229
  @query:ViewHomePage @confidence:strong
  Scenario: An unauthenticated user cannot view the home page
    # evidence: ev-79fad14482 routes/web.php:229
    Given a user who is not signed in
    # evidence: ev-eed9429a96 routes/web.php:229
    When the user views the home page
    # evidence: ev-79fad14482 routes/web.php:229
    Then the request is denied as unauthorized
