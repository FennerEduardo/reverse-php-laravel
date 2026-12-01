# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:EntitySelectorTemplate
Feature: EntitySelectorTemplate
  Operations found in the code: GET /search/entity-selector-templates.

  # evidence: ev-d2dd2824ad routes/web.php:201
  @query:ListEntitySelectorTemplates @confidence:strong
  Scenario: List the entity selector templates
    # evidence: ev-19ec3ea088 routes/web.php:201
    Given a signed-in user
    # evidence: ev-d2dd2824ad routes/web.php:201
    When the user lists the entity selector templates
    # evidence: ev-7d7bf55d47 routes/web.php:201
    Then the entity selector templates are returned

  # evidence: ev-d2dd2824ad routes/web.php:201
  @query:ListEntitySelectorTemplates @confidence:strong
  Scenario: An unauthenticated user cannot list the entity selector templates
    # evidence: ev-19ec3ea088 routes/web.php:201
    Given a user who is not signed in
    # evidence: ev-d2dd2824ad routes/web.php:201
    When the user lists the entity selector templates
    # evidence: ev-19ec3ea088 routes/web.php:201
    Then the request is denied as unauthorized
