# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:Oidc
Feature: Oidc
  Operations found in the code: GET /oidc/callback, POST /oidc/login, POST /oidc/logout.

  # evidence: ev-e0d41928ba routes/web.php:374
  @query:ListOidces @confidence:inferred
  Scenario: List the oidces
    # evidence: ev-e0d41928ba routes/web.php:374
    When the user lists the oidces
    # evidence: ev-5eedf18e64 routes/web.php:374
    Then the oidces are returned

  # evidence: ev-77e9432c18 routes/web.php:373
  @command:Login @confidence:inferred
  Scenario: Log in
    # evidence: ev-77e9432c18 routes/web.php:373
    When the user logs in
    # evidence: ev-e093b8e050 routes/web.php:373
    Then the user is logged in

  # evidence: ev-8a05b12e65 routes/web.php:375
  @command:Logout @confidence:inferred
  Scenario: Log out
    # evidence: ev-8a05b12e65 routes/web.php:375
    When the user logs out
    # evidence: ev-660b05faad routes/web.php:375
    Then the user is logged out
