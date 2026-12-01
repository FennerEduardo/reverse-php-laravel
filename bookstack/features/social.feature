# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:Social
Feature: Social
  Operations found in the code: GET /login/service/{socialDriver}, GET /login/service/{socialDriver}/callback, POST /login/service/{socialDriver}/detach, GET /register/service/{socialDriver}.

  # evidence: ev-b7fada6cc0 routes/web.php:343
  @query:LoginSocial @confidence:inferred
  Scenario: Login the social
    # evidence: ev-b7fada6cc0 routes/web.php:343
    Given an existing social
    # evidence: ev-b7fada6cc0 routes/web.php:343
    When the user logins the social
    # evidence: ev-8a366d62f2 routes/web.php:343
    Then the social is returned

  # evidence: ev-e71ab1c758 routes/web.php:344
  @query:ListSocials @confidence:inferred
  Scenario: List the socials
    # evidence: ev-e71ab1c758 routes/web.php:344
    Given an existing social
    # evidence: ev-e71ab1c758 routes/web.php:344
    When the user lists the socials
    # evidence: ev-cad47b6c31 routes/web.php:344
    Then the socials are returned

  # evidence: ev-4456b953c9 routes/web.php:345
  @command:DetachSocial @confidence:strong
  Scenario: Detach the social
    # evidence: ev-62ada5ccd5 routes/web.php:345
    Given a signed-in user
    # evidence: ev-4456b953c9 routes/web.php:345
    And an existing social
    # evidence: ev-4456b953c9 routes/web.php:345
    When the user detaches the social
    # evidence: ev-62abffa1c4 routes/web.php:345
    Then the social is detached

  # evidence: ev-4456b953c9 routes/web.php:345
  @command:DetachSocial @confidence:strong
  Scenario: An unauthenticated user cannot detach the social
    # evidence: ev-62ada5ccd5 routes/web.php:345
    Given a user who is not signed in
    # evidence: ev-4456b953c9 routes/web.php:345
    When the user detaches the social
    # evidence: ev-62ada5ccd5 routes/web.php:345
    Then the request is denied as unauthorized

  # evidence: ev-566d03903c routes/web.php:346
  @query:ShowRegisterSocialForm @confidence:inferred
  Scenario: Show the register social form
    # evidence: ev-566d03903c routes/web.php:346
    Given an existing register social form
    # evidence: ev-566d03903c routes/web.php:346
    When the user shows the register social form
    # evidence: ev-6622f1e882 routes/web.php:346
    Then the register social form is returned
