# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:Login
Feature: Login
  Operations found in the code: GET /login, POST /login, POST /logout.

  # evidence: ev-21a1941711 routes/web.php:349
  @query:ListLogines @confidence:inferred
  Scenario: List the logines
    # evidence: ev-21a1941711 routes/web.php:349
    When the user lists the logines
    # evidence: ev-49d47361d5 routes/web.php:349
    Then the logines are returned

  # evidence: ev-4b67ea6a58 routes/web.php:350
  @command:Login @confidence:inferred
  Scenario: Log in
    # evidence: ev-4b67ea6a58 routes/web.php:350
    When the user logs in
    # evidence: ev-5a9ca480dc routes/web.php:350
    Then the user is logged in

  # evidence: ev-595653cbbf routes/web.php:351
  @command:Logout @confidence:inferred
  Scenario: Log out
    # evidence: ev-595653cbbf routes/web.php:351
    When the user logs out
    # evidence: ev-9e338f5c8c routes/web.php:351
    Then the user is logged out
