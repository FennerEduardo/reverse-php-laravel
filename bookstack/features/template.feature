# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:Template
Feature: Template
  Operations found in the code: GET /templates, GET /templates/{templateId}.

  # evidence: ev-925687afc3 routes/web.php:209
  @query:ListTemplates @confidence:strong
  Scenario: List the templates
    # evidence: ev-fc9ccb4899 routes/web.php:209
    Given a signed-in user
    # evidence: ev-925687afc3 routes/web.php:209
    When the user lists the templates
    # evidence: ev-46224125f2 routes/web.php:209
    Then the templates are returned

  # evidence: ev-925687afc3 routes/web.php:209
  @query:ListTemplates @confidence:strong
  Scenario: An unauthenticated user cannot list the templates
    # evidence: ev-fc9ccb4899 routes/web.php:209
    Given a user who is not signed in
    # evidence: ev-925687afc3 routes/web.php:209
    When the user lists the templates
    # evidence: ev-fc9ccb4899 routes/web.php:209
    Then the request is denied as unauthorized

  # evidence: ev-79bf8db073 routes/web.php:210
  @query:GetTemplate @confidence:strong
  Scenario: Retrieve the template
    # evidence: ev-69524c637d routes/web.php:210
    Given a signed-in user
    # evidence: ev-79bf8db073 routes/web.php:210
    And an existing template
    # evidence: ev-79bf8db073 routes/web.php:210
    When the user retrieves the template
    # evidence: ev-0e9a78800e routes/web.php:210
    Then the template is returned

  # evidence: ev-79bf8db073 routes/web.php:210
  @query:GetTemplate @confidence:strong
  Scenario: An unauthenticated user cannot retrieve the template
    # evidence: ev-69524c637d routes/web.php:210
    Given a user who is not signed in
    # evidence: ev-79bf8db073 routes/web.php:210
    When the user retrieves the template
    # evidence: ev-69524c637d routes/web.php:210
    Then the request is denied as unauthorized

  # evidence: ev-79bf8db073 routes/web.php:210
  @query:GetTemplate @confidence:strong
  Scenario: Retrieving the template fails when the template does not exist
    # evidence: ev-69524c637d routes/web.php:210
    Given a signed-in user
    # evidence: ev-3bf63857e0 app/Entities/Controllers/PageTemplateController.php:58
    And a template that does not exist
    # evidence: ev-79bf8db073 routes/web.php:210
    When the user retrieves the template
    # evidence: ev-3bf63857e0 app/Entities/Controllers/PageTemplateController.php:58
    Then the request fails as not found
