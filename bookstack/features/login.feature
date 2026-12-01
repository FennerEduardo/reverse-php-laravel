# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:Login
Feature: Login
  Operations found in the code: GET /login, POST /login, POST /logout.

  # evidence: ev-21a1941711 routes/web.php:349
  @query:ViewLoginPage @confidence:inferred
  Scenario: View the login page
    # evidence: ev-21a1941711 routes/web.php:349
    When the user views the login page
    # evidence: ev-49d47361d5 routes/web.php:349
    Then the login page is returned

  # evidence: ev-4b67ea6a58 routes/web.php:350
  @command:LoginLogin @confidence:inferred
  Scenario: Login a login
    # evidence: ev-4b67ea6a58 routes/web.php:350
    When the user logins a login
    # evidence: ev-5a9ca480dc routes/web.php:350
    Then the login is logged in

  # evidence: ev-595653cbbf routes/web.php:351
  @command:LogoutLogin @confidence:inferred
  Scenario: Logout a login
    # evidence: ev-595653cbbf routes/web.php:351
    When the user logouts a login
    # evidence: ev-9e338f5c8c routes/web.php:351
    Then the login is logged out
