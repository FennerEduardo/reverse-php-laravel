# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:Saml2
Feature: Saml2
  Operations found in the code: GET /saml2/acs, POST /saml2/acs, POST /saml2/login, POST /saml2/logout, GET /saml2/metadata, GET /saml2/sls.

  # evidence: ev-cde6034958 routes/web.php:370
  @query:ProcessAcs @confidence:inferred
  Scenario: Process an acs
    # evidence: ev-cde6034958 routes/web.php:370
    When the user processes an acs
    # evidence: ev-4126b050d1 routes/web.php:370
    Then the acs is returned

  # evidence: ev-ad1b18cf27 routes/web.php:365
  @command:StartAcs @confidence:inferred
  Scenario: Start an acs
    # evidence: ev-ad1b18cf27 routes/web.php:365
    When the user starts an acs
    # evidence: ev-8f431f13b9 routes/web.php:365
    Then the acs is started

  # evidence: ev-66993a5a43 routes/web.php:361
  @command:Login @confidence:inferred
  Scenario: Log in
    # evidence: ev-66993a5a43 routes/web.php:361
    When the user logs in
    # evidence: ev-75442a616d routes/web.php:361
    Then the user is logged in

  # evidence: ev-d5d06b6f79 routes/web.php:362
  @command:Logout @confidence:inferred
  Scenario: Log out
    # evidence: ev-d5d06b6f79 routes/web.php:362
    When the user logs out
    # evidence: ev-f982029653 routes/web.php:362
    Then the user is logged out

  # evidence: ev-5b1f4d7057 routes/web.php:363
  @query:ListMetadataSaml2es @confidence:inferred
  Scenario: List the metadata saml2es
    # evidence: ev-5b1f4d7057 routes/web.php:363
    When the user lists the metadata saml2es
    # evidence: ev-b31193da38 routes/web.php:363
    Then the metadata saml2es are returned

  # evidence: ev-1c203cc3a0 routes/web.php:364
  @query:ListSaml2es @confidence:inferred
  Scenario: List the saml2es
    # evidence: ev-1c203cc3a0 routes/web.php:364
    When the user lists the saml2es
    # evidence: ev-73a4920748 routes/web.php:364
    Then the saml2es are returned
