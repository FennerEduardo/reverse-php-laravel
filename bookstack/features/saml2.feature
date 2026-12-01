# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:Saml2
Feature: Saml2
  Operations found in the code: POST /saml2/login, POST /saml2/logout, GET /saml2/metadata.

  # evidence: ev-66993a5a43 routes/web.php:361
  @command:LoginSaml2 @confidence:inferred
  Scenario: Login a saml2
    # evidence: ev-66993a5a43 routes/web.php:361
    When the user logins a saml2
    # evidence: ev-75442a616d routes/web.php:361
    Then the saml2 is logged in

  # evidence: ev-d5d06b6f79 routes/web.php:362
  @command:LogoutSaml2 @confidence:inferred
  Scenario: Logout a saml2
    # evidence: ev-d5d06b6f79 routes/web.php:362
    When the user logouts a saml2
    # evidence: ev-f982029653 routes/web.php:362
    Then the saml2 is logged out

  # evidence: ev-5b1f4d7057 routes/web.php:363
  @query:ListSaml2s @confidence:inferred
  Scenario: List the saml2s
    # evidence: ev-5b1f4d7057 routes/web.php:363
    When the user lists the saml2s
    # evidence: ev-b31193da38 routes/web.php:363
    Then the saml2s are returned
