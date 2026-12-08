# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:Import
Feature: Import
  Operations found in the code: GET /api/imports, POST /api/imports, DELETE /api/imports/{id}, GET /api/imports/{id}, POST /api/imports/{id}, GET /import, POST /import, DELETE /import/{id}, GET /import/{id}, POST /import/{id}.
  References: User.

  # evidence: ev-76f2151285 routes/api.php:93
  @query:ListImports @confidence:inferred
  Scenario: List the imports
    # evidence: ev-76f2151285 routes/api.php:93
    When the user lists the imports
    # evidence: ev-080f6978ab routes/api.php:93
    Then the imports are returned

  # evidence: ev-5d3a0e6ee7 routes/api.php:94
  @command:CreateImport @confidence:inferred
  Scenario: Create an import
    # evidence: ev-5d3a0e6ee7 routes/api.php:94
    When the user creates an import
    # evidence: ev-9bcbf3fb28 routes/api.php:94
    Then the import is created

  # evidence: ev-b323180a73 routes/api.php:97
  @command:DeleteImportImports @confidence:inferred
  Scenario: Delete the import imports
    # evidence: ev-b323180a73 routes/api.php:97
    Given an existing import imports
    # evidence: ev-b323180a73 routes/api.php:97
    When the user deletes the import imports
    # evidence: ev-a01c6bf968 routes/api.php:97
    Then the import imports is deleted

  # evidence: ev-45e21823f0 routes/api.php:95
  @query:GetImport @confidence:inferred
  Scenario: Retrieve the import
    # evidence: ev-45e21823f0 routes/api.php:95
    Given an existing import
    # evidence: ev-45e21823f0 routes/api.php:95
    When the user retrieves the import
    # evidence: ev-12ceddd066 routes/api.php:95
    Then the import is returned

  # evidence: ev-f42b5bc971 routes/api.php:96
  @command:CreateImportById @confidence:inferred
  Scenario: Create the import by id
    # evidence: ev-f42b5bc971 routes/api.php:96
    When the user creates the import by id
    # evidence: ev-a6702be6e2 routes/api.php:96
    Then the import by id is created

  # evidence: ev-d7e1490296 routes/web.php:221
  @query:ShowImportImportForm @confidence:strong
  Scenario: Show an import import form
    # evidence: ev-86f81ecb63 routes/web.php:221
    Given a signed-in user
    # evidence: ev-d7e1490296 routes/web.php:221
    When the user shows an import import form
    # evidence: ev-0b9af04fa4 routes/web.php:221
    Then the import import form is returned

  # evidence: ev-d7e1490296 routes/web.php:221
  @query:ShowImportImportForm @confidence:strong
  Scenario: An unauthenticated user cannot show an import import form
    # evidence: ev-86f81ecb63 routes/web.php:221
    Given a user who is not signed in
    # evidence: ev-d7e1490296 routes/web.php:221
    When the user shows an import import form
    # evidence: ev-86f81ecb63 routes/web.php:221
    Then the request is denied as unauthorized

  # evidence: ev-41fa6b269b routes/web.php:222
  @command:UploadImport @confidence:strong
  Scenario: Upload an import
    # evidence: ev-c757776e63 routes/web.php:222
    Given a signed-in user
    # evidence: ev-41fa6b269b routes/web.php:222, ev-4d02bd67fb app/Exports/Controllers/ImportController.php:42
    When the user uploads an import with
      | field | rules    |
      | file  | required |
    # evidence: ev-b96cf05549 routes/web.php:222
    Then the import is uploaded

  # evidence: ev-41fa6b269b routes/web.php:222
  @command:UploadImport @confidence:strong
  Scenario: An unauthenticated user cannot upload an import
    # evidence: ev-c757776e63 routes/web.php:222
    Given a user who is not signed in
    # evidence: ev-41fa6b269b routes/web.php:222
    When the user uploads an import
    # evidence: ev-c757776e63 routes/web.php:222
    Then the request is denied as unauthorized

  # evidence: ev-41fa6b269b routes/web.php:222
  @command:UploadImport @confidence:strong
  Scenario: Uploading an import is rejected when file is missing
    # evidence: ev-c757776e63 routes/web.php:222
    Given a signed-in user
    # evidence: ev-41fa6b269b routes/web.php:222
    When the user uploads an import
    # evidence: ev-5295bf4d96 app/Exports/Controllers/ImportController.php:45
    Then the request is rejected because the file is missing

  # evidence: ev-a12f69bf0c routes/web.php:225
  @command:DeleteImport @confidence:strong
  Scenario: Delete the import
    # evidence: ev-abbd26b416 routes/web.php:225
    Given a signed-in user
    # evidence: ev-a12f69bf0c routes/web.php:225
    And an existing import
    # evidence: ev-a12f69bf0c routes/web.php:225
    When the user deletes the import
    # evidence: ev-296ef4007c routes/web.php:225
    Then the import is deleted

  # evidence: ev-a12f69bf0c routes/web.php:225
  @command:DeleteImport @confidence:strong
  Scenario: An unauthenticated user cannot delete the import
    # evidence: ev-abbd26b416 routes/web.php:225
    Given a user who is not signed in
    # evidence: ev-a12f69bf0c routes/web.php:225
    When the user deletes the import
    # evidence: ev-abbd26b416 routes/web.php:225
    Then the request is denied as unauthorized

  # evidence: ev-0c39a9e0c9 routes/web.php:223
  @query:ShowImportImportFormById @confidence:strong
  Scenario: Show the import import form by id
    # evidence: ev-191af83dad routes/web.php:223
    Given a signed-in user
    # evidence: ev-0c39a9e0c9 routes/web.php:223
    And an existing import import form by id
    # evidence: ev-0c39a9e0c9 routes/web.php:223
    When the user shows the import import form by id
    # evidence: ev-b2e3128249 routes/web.php:223
    Then the import import form by id is returned

  # evidence: ev-0c39a9e0c9 routes/web.php:223
  @query:ShowImportImportFormById @confidence:strong
  Scenario: An unauthenticated user cannot show the import import form by id
    # evidence: ev-191af83dad routes/web.php:223
    Given a user who is not signed in
    # evidence: ev-0c39a9e0c9 routes/web.php:223
    When the user shows the import import form by id
    # evidence: ev-191af83dad routes/web.php:223
    Then the request is denied as unauthorized

  # evidence: ev-27a65a7528 routes/web.php:224
  @command:CreateImportImport @confidence:strong
  Scenario: Create the import import
    # evidence: ev-c8791c4077 routes/web.php:224
    Given a signed-in user
    # evidence: ev-27a65a7528 routes/web.php:224, ev-db6c558e1f app/Exports/Controllers/ImportController.php:77
    When the user creates the import import with
      | field  | rules            |
      | parent | required, string |
    # evidence: ev-e4a4c67b23 routes/web.php:224
    Then the import import is created

  # evidence: ev-27a65a7528 routes/web.php:224
  @command:CreateImportImport @confidence:strong
  Scenario Outline: Creating the import import is rejected when a field is invalid
    # evidence: ev-c8791c4077 routes/web.php:224
    Given a signed-in user
    # evidence: ev-27a65a7528 routes/web.php:224
    When the user creates the import import
    # evidence: ev-4d1ea01e65 app/Exports/Controllers/ImportController.php:85, ev-ceb2bda8ba app/Exports/Controllers/ImportController.php:85
    Then the request is rejected because the <field> is <problem>

    Examples:
      | field  | problem    |
      # evidence: ev-ceb2bda8ba app/Exports/Controllers/ImportController.php:85
      | parent | missing    |
      # evidence: ev-4d1ea01e65 app/Exports/Controllers/ImportController.php:85
      | parent | not a text |

  # evidence: ev-27a65a7528 routes/web.php:224
  @command:CreateImportImport @confidence:strong
  Scenario: An unauthenticated user cannot create the import import
    # evidence: ev-c8791c4077 routes/web.php:224
    Given a user who is not signed in
    # evidence: ev-27a65a7528 routes/web.php:224
    When the user creates the import import
    # evidence: ev-c8791c4077 routes/web.php:224
    Then the request is denied as unauthorized
