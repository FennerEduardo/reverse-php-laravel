# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:Page
Feature: Page
  Operations found in the code: DELETE /ajax/page/{id}, GET /ajax/page/{id}, PUT /ajax/page/{id}/save-draft, GET /api/pages, POST /api/pages, DELETE /api/pages/{id}, GET /api/pages/{id}, PUT /api/pages/{id}, GET /api/pages/{id}/export/html, GET /api/pages/{id}/export/markdown, GET /api/pages/{id}/export/pdf, GET /api/pages/{id}/export/plaintext, GET /api/pages/{id}/export/zip, GET /link/{id}, GET /pages/recently-updated.

  # evidence: ev-435c805184 routes/web.php:178
  @command:DeletePage @confidence:strong
  Scenario: Delete the page
    # evidence: ev-f2d95f540c routes/web.php:178
    Given a signed-in user
    # evidence: ev-435c805184 routes/web.php:178
    And an existing page
    # evidence: ev-435c805184 routes/web.php:178
    When the user deletes the page
    # evidence: ev-226386e22d routes/web.php:178
    Then the page is deleted

  # evidence: ev-435c805184 routes/web.php:178
  @command:DeletePage @confidence:strong
  Scenario: An unauthenticated user cannot delete the page
    # evidence: ev-f2d95f540c routes/web.php:178
    Given a user who is not signed in
    # evidence: ev-435c805184 routes/web.php:178
    When the user deletes the page
    # evidence: ev-f2d95f540c routes/web.php:178
    Then the request is denied as unauthorized

  # evidence: ev-daa2e0ec88 routes/web.php:177
  @query:GetPageAjax @confidence:strong
  Scenario: Retrieve the page ajax
    # evidence: ev-d4f8b1887b routes/web.php:177
    Given a signed-in user
    # evidence: ev-daa2e0ec88 routes/web.php:177
    And an existing page ajax
    # evidence: ev-daa2e0ec88 routes/web.php:177
    When the user retrieves the page ajax
    # evidence: ev-54dafb3d75 routes/web.php:177
    Then the page ajax is returned

  # evidence: ev-daa2e0ec88 routes/web.php:177
  @query:GetPageAjax @confidence:strong
  Scenario: An unauthenticated user cannot retrieve the page ajax
    # evidence: ev-d4f8b1887b routes/web.php:177
    Given a user who is not signed in
    # evidence: ev-daa2e0ec88 routes/web.php:177
    When the user retrieves the page ajax
    # evidence: ev-d4f8b1887b routes/web.php:177
    Then the request is denied as unauthorized

  # evidence: ev-9f44f2acea routes/web.php:176
  @command:CreateDraft @confidence:strong
  Scenario: Create the draft
    # evidence: ev-2f9b6e7ef6 routes/web.php:176
    Given a signed-in user
    # evidence: ev-9f44f2acea routes/web.php:176
    When the user creates the draft
    # evidence: ev-dd905e7291 routes/web.php:176
    Then the draft is created
    # evidence: ev-f081581768 app/Entities/Controllers/PageController.php:253
    And the draft status is "success"

  # evidence: ev-9f44f2acea routes/web.php:176
  @command:CreateDraft @confidence:strong
  Scenario: An unauthenticated user cannot create the draft
    # evidence: ev-2f9b6e7ef6 routes/web.php:176
    Given a user who is not signed in
    # evidence: ev-9f44f2acea routes/web.php:176
    When the user creates the draft
    # evidence: ev-2f9b6e7ef6 routes/web.php:176
    Then the request is denied as unauthorized

  # evidence: ev-8a3ab39c75 routes/api.php:25
  @query:ListPages @confidence:inferred
  Scenario: List the pages
    # evidence: ev-8a3ab39c75 routes/api.php:25
    When the user lists the pages
    # evidence: ev-dad428ab83 routes/api.php:25
    Then the pages are returned

  # evidence: ev-195e686f3f routes/api.php:26
  @command:CreatePage @confidence:inferred
  Scenario: Create a page
    # evidence: ev-195e686f3f routes/api.php:26
    When the user creates a page
    # evidence: ev-0ae71b13a6 routes/api.php:26
    Then the page is created

  # evidence: ev-8b8248b100 routes/api.php:29
  @command:DeletePagePages @confidence:inferred
  Scenario: Delete the page pages
    # evidence: ev-8b8248b100 routes/api.php:29
    Given an existing page pages
    # evidence: ev-8b8248b100 routes/api.php:29
    When the user deletes the page pages
    # evidence: ev-0b0b8fac84 routes/api.php:29
    Then the page pages is deleted

  # evidence: ev-a3c9fa0de5 routes/api.php:27
  @query:GetPagePages @confidence:inferred
  Scenario: Retrieve the page pages
    # evidence: ev-a3c9fa0de5 routes/api.php:27
    Given an existing page pages
    # evidence: ev-a3c9fa0de5 routes/api.php:27
    When the user retrieves the page pages
    # evidence: ev-9119c64745 routes/api.php:27
    Then the page pages is returned

  # evidence: ev-abeef1785f routes/api.php:28
  @command:UpdatePage @confidence:inferred
  Scenario: Update the page
    # evidence: ev-abeef1785f routes/api.php:28
    Given an existing page
    # evidence: ev-abeef1785f routes/api.php:28
    When the user updates the page
    # evidence: ev-35991d4044 routes/api.php:28
    Then the page is updated

  # evidence: ev-a5963fcaeb routes/api.php:30
  @query:ExportPageAsHtml @confidence:inferred
  Scenario: Export the page as "html"
    # evidence: ev-a5963fcaeb routes/api.php:30
    Given an existing page
    # evidence: ev-a5963fcaeb routes/api.php:30
    When the user exports the page as "html"
    # evidence: ev-f58b60d02f routes/api.php:30
    Then the page is returned

  # evidence: ev-3b3c6b2c68 routes/api.php:33
  @query:ExportPageAsMarkdown @confidence:inferred
  Scenario: Export the page as "markdown"
    # evidence: ev-3b3c6b2c68 routes/api.php:33
    Given an existing page
    # evidence: ev-3b3c6b2c68 routes/api.php:33
    When the user exports the page as "markdown"
    # evidence: ev-7a450584b0 routes/api.php:33
    Then the page is returned

  # evidence: ev-4958b61e40 routes/api.php:31
  @query:ExportPageAsPdf @confidence:inferred
  Scenario: Export the page as "pdf"
    # evidence: ev-4958b61e40 routes/api.php:31
    Given an existing page
    # evidence: ev-4958b61e40 routes/api.php:31
    When the user exports the page as "pdf"
    # evidence: ev-b0f664968c routes/api.php:31
    Then the page is returned

  # evidence: ev-1e23e691cc routes/api.php:32
  @query:ExportPageAsPlaintext @confidence:inferred
  Scenario: Export the page as "plaintext"
    # evidence: ev-1e23e691cc routes/api.php:32
    Given an existing page
    # evidence: ev-1e23e691cc routes/api.php:32
    When the user exports the page as "plaintext"
    # evidence: ev-1320e4337e routes/api.php:32
    Then the page is returned

  # evidence: ev-b5fdb76a46 routes/api.php:34
  @query:ExportPageAsZip @confidence:inferred
  Scenario: Export the page as "zip"
    # evidence: ev-b5fdb76a46 routes/api.php:34
    Given an existing page
    # evidence: ev-b5fdb76a46 routes/api.php:34
    When the user exports the page as "zip"
    # evidence: ev-353f4524cb routes/api.php:34
    Then the page is returned

  # evidence: ev-dbd2ff3681 routes/web.php:193
  @query:GetPage @confidence:strong
  Scenario: Retrieve the page
    # evidence: ev-f28ffb02d0 routes/web.php:193
    Given a signed-in user
    # evidence: ev-dbd2ff3681 routes/web.php:193
    And an existing page
    # evidence: ev-dbd2ff3681 routes/web.php:193
    When the user retrieves the page
    # evidence: ev-4c5733f42a routes/web.php:193
    Then the page is returned

  # evidence: ev-dbd2ff3681 routes/web.php:193
  @query:GetPage @confidence:strong
  Scenario: An unauthenticated user cannot retrieve the page
    # evidence: ev-f28ffb02d0 routes/web.php:193
    Given a user who is not signed in
    # evidence: ev-dbd2ff3681 routes/web.php:193
    When the user retrieves the page
    # evidence: ev-f28ffb02d0 routes/web.php:193
    Then the request is denied as unauthorized

  # evidence: ev-08296c41c5 routes/web.php:45
  @query:GetRecentlyUpdated @confidence:strong
  Scenario: Retrieve the recently updated
    # evidence: ev-f1ed00586b routes/web.php:45
    Given a signed-in user
    # evidence: ev-08296c41c5 routes/web.php:45
    When the user retrieves the recently updated
    # evidence: ev-3915ce71c4 routes/web.php:45
    Then the recently updated is returned

  # evidence: ev-08296c41c5 routes/web.php:45
  @query:GetRecentlyUpdated @confidence:strong
  Scenario: An unauthenticated user cannot retrieve the recently updated
    # evidence: ev-f1ed00586b routes/web.php:45
    Given a user who is not signed in
    # evidence: ev-08296c41c5 routes/web.php:45
    When the user retrieves the recently updated
    # evidence: ev-f1ed00586b routes/web.php:45
    Then the request is denied as unauthorized
