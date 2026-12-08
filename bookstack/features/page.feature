# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:Page
Feature: Page
  Operations found in the code: DELETE /ajax/page/{id}, GET /ajax/page/{id}, PUT /ajax/page/{id}/save-draft, GET /api/pages, POST /api/pages, DELETE /api/pages/{id}, GET /api/pages/{id}, PUT /api/pages/{id}, GET /api/pages/{id}/export/html, GET /api/pages/{id}/export/markdown, GET /api/pages/{id}/export/pdf, GET /api/pages/{id}/export/plaintext, GET /api/pages/{id}/export/zip, POST /books/{bookSlug}/chapter/{chapterSlug}/create-guest-page, GET /books/{bookSlug}/chapter/{chapterSlug}/create-page, DELETE /books/{bookSlug}/page/{pageSlug}, GET /books/{bookSlug}/page/{pageSlug}, PUT /books/{bookSlug}/page/{pageSlug}, GET /link/{id}, GET /pages/recently-updated.
  References: Attachment, Chapter, EntityPageData, PageRevision, PageUpdateDraft.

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
    # evidence: ev-2f9b6e7ef6 routes/web.php:176, ev-3bbf090019 app/Entities/Controllers/PageController.php:239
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

  # evidence: ev-9f44f2acea routes/web.php:176
  @command:CreateDraft @confidence:strong
  Scenario: A user without the page-update permission cannot create the draft
    # evidence: ev-3bbf090019 app/Entities/Controllers/PageController.php:239
    Given a user without the "page-update" permission
    # evidence: ev-9f44f2acea routes/web.php:176
    When the user creates the draft
    # evidence: ev-3bbf090019 app/Entities/Controllers/PageController.php:239
    Then the request is denied as forbidden

  # evidence: ev-8a3ab39c75 routes/api.php:25
  @query:ListPages @confidence:inferred
  Scenario: List the pages
    # evidence: ev-8a3ab39c75 routes/api.php:25
    When the user lists the pages
    # evidence: ev-dad428ab83 routes/api.php:25
    Then the pages are returned

  # evidence: ev-195e686f3f routes/api.php:26
  @command:CreatePage @confidence:strong
  Scenario: Create a page
    # evidence: ev-4eb9feacb3 app/Entities/Controllers/PageApiController.php:87
    Given a signed-in user
    # evidence: ev-195e686f3f routes/api.php:26
    When the user creates a page
    # evidence: ev-0ae71b13a6 routes/api.php:26
    Then the page is created

  # evidence: ev-195e686f3f routes/api.php:26
  @command:CreatePage @confidence:strong
  Scenario: A user without the page-create permission cannot create a page
    # evidence: ev-4eb9feacb3 app/Entities/Controllers/PageApiController.php:87
    Given a user without the "page-create" permission
    # evidence: ev-195e686f3f routes/api.php:26
    When the user creates a page
    # evidence: ev-4eb9feacb3 app/Entities/Controllers/PageApiController.php:87
    Then the request is denied as forbidden

  # evidence: ev-8b8248b100 routes/api.php:29
  @command:DeletePagePages @confidence:strong
  Scenario: Delete the page pages
    # evidence: ev-933d785bf7 app/Entities/Controllers/PageApiController.php:173
    Given a signed-in user
    # evidence: ev-8b8248b100 routes/api.php:29
    And an existing page pages
    # evidence: ev-8b8248b100 routes/api.php:29
    When the user deletes the page pages
    # evidence: ev-0b0b8fac84 routes/api.php:29
    Then the page pages is deleted

  # evidence: ev-8b8248b100 routes/api.php:29
  @command:DeletePagePages @confidence:strong
  Scenario: A user without the page-delete permission cannot delete the page pages
    # evidence: ev-933d785bf7 app/Entities/Controllers/PageApiController.php:173
    Given a user without the "page-delete" permission
    # evidence: ev-8b8248b100 routes/api.php:29
    When the user deletes the page pages
    # evidence: ev-933d785bf7 app/Entities/Controllers/PageApiController.php:173
    Then the request is denied as forbidden

  # evidence: ev-a3c9fa0de5 routes/api.php:27
  @query:GetPage @confidence:inferred
  Scenario: Retrieve the page
    # evidence: ev-a3c9fa0de5 routes/api.php:27
    Given an existing page
    # evidence: ev-a3c9fa0de5 routes/api.php:27
    When the user retrieves the page
    # evidence: ev-9119c64745 routes/api.php:27
    Then the page is returned

  # evidence: ev-abeef1785f routes/api.php:28
  @command:UpdatePage @confidence:strong
  Scenario: Update the page
    # evidence: ev-99eba0380f app/Entities/Controllers/PageApiController.php:148, ev-c53fd73e79 app/Entities/Controllers/PageApiController.php:138
    Given a signed-in user
    # evidence: ev-abeef1785f routes/api.php:28
    And an existing page
    # evidence: ev-abeef1785f routes/api.php:28
    When the user updates the page
    # evidence: ev-35991d4044 routes/api.php:28
    Then the page is updated

  # evidence: ev-abeef1785f routes/api.php:28
  @command:UpdatePage @confidence:strong
  Scenario: A user without the page-update permission cannot update the page
    # evidence: ev-99eba0380f app/Entities/Controllers/PageApiController.php:148, ev-c53fd73e79 app/Entities/Controllers/PageApiController.php:138
    Given a user without the "page-update" permission
    # evidence: ev-abeef1785f routes/api.php:28
    When the user updates the page
    # evidence: ev-99eba0380f app/Entities/Controllers/PageApiController.php:148, ev-c53fd73e79 app/Entities/Controllers/PageApiController.php:138
    Then the request is denied as forbidden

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

  # evidence: ev-0fb95da801 routes/web.php:127, ev-6bad3a28a9 routes/web.php:91
  @command:CreateAsGuest @confidence:strong
  Scenario: Create the as guest
    # evidence: ev-8bc6f435e3 routes/web.php:91, ev-90df859fbf routes/web.php:127, ev-c01ed9737e app/Entities/Controllers/PageController.php:85
    Given a signed-in user
    # evidence: ev-0fb95da801 routes/web.php:127, ev-6bad3a28a9 routes/web.php:91, ev-d05bfa7d1f app/Entities/Controllers/PageController.php:73
    When the user creates the as guest with
      | field | rules                     |
      | name  | required, string, max 255 |
    # evidence: ev-014a257a33 routes/web.php:91, ev-14ec0e9cb3 routes/web.php:127
    Then the as guest is created

  # evidence: ev-0fb95da801 routes/web.php:127, ev-6bad3a28a9 routes/web.php:91
  @command:CreateAsGuest @confidence:strong
  Scenario Outline: Creating the as guest is rejected when a field is invalid
    # evidence: ev-8bc6f435e3 routes/web.php:91, ev-90df859fbf routes/web.php:127, ev-c01ed9737e app/Entities/Controllers/PageController.php:85
    Given a signed-in user
    # evidence: ev-0fb95da801 routes/web.php:127, ev-6bad3a28a9 routes/web.php:91
    When the user creates the as guest
    # evidence: ev-60a63b260f app/Entities/Controllers/PageController.php:76, ev-657a44f0a6 app/Entities/Controllers/PageController.php:76, ev-b57b803fc8 app/Entities/Controllers/PageController.php:76
    Then the request is rejected because the <field> is <problem>

    Examples:
      | field | problem                        |
      # evidence: ev-657a44f0a6 app/Entities/Controllers/PageController.php:76
      | name  | missing                        |
      # evidence: ev-60a63b260f app/Entities/Controllers/PageController.php:76
      | name  | not a text                     |
      # evidence: ev-b57b803fc8 app/Entities/Controllers/PageController.php:76
      | name  | not small enough (at most 255) |

  # evidence: ev-0fb95da801 routes/web.php:127, ev-6bad3a28a9 routes/web.php:91
  @command:CreateAsGuest @confidence:strong
  Scenario: An unauthenticated user cannot create the as guest
    # evidence: ev-8bc6f435e3 routes/web.php:91, ev-90df859fbf routes/web.php:127
    Given a user who is not signed in
    # evidence: ev-0fb95da801 routes/web.php:127, ev-6bad3a28a9 routes/web.php:91
    When the user creates the as guest
    # evidence: ev-8bc6f435e3 routes/web.php:91, ev-90df859fbf routes/web.php:127
    Then the request is denied as unauthorized

  # evidence: ev-0fb95da801 routes/web.php:127, ev-6bad3a28a9 routes/web.php:91
  @command:CreateAsGuest @confidence:strong
  Scenario: A user without the page-create permission cannot create the as guest
    # evidence: ev-c01ed9737e app/Entities/Controllers/PageController.php:85
    Given a user without the "page-create" permission
    # evidence: ev-0fb95da801 routes/web.php:127, ev-6bad3a28a9 routes/web.php:91
    When the user creates the as guest
    # evidence: ev-c01ed9737e app/Entities/Controllers/PageController.php:85
    Then the request is denied as forbidden

  # evidence: ev-8c20439fb8 routes/web.php:90, ev-990cd31e42 routes/web.php:126
  @query:ShowCreatePageForm @confidence:strong
  Scenario: Show the create page form
    # evidence: ev-30d93e9b86 routes/web.php:90, ev-b89dc20389 routes/web.php:126, ev-fe67a96bbb app/Entities/Controllers/PageController.php:53
    Given a signed-in user
    # evidence: ev-8c20439fb8 routes/web.php:90, ev-990cd31e42 routes/web.php:126
    And an existing page
    # evidence: ev-8c20439fb8 routes/web.php:90, ev-990cd31e42 routes/web.php:126
    When the user shows the create page form
    # evidence: ev-0786b3ddda routes/web.php:90, ev-6214361c09 routes/web.php:126
    Then the create page form is returned

  # evidence: ev-8c20439fb8 routes/web.php:90, ev-990cd31e42 routes/web.php:126
  @query:ShowCreatePageForm @confidence:strong
  Scenario: An unauthenticated user cannot show the create page form
    # evidence: ev-30d93e9b86 routes/web.php:90, ev-b89dc20389 routes/web.php:126
    Given a user who is not signed in
    # evidence: ev-8c20439fb8 routes/web.php:90, ev-990cd31e42 routes/web.php:126
    When the user shows the create page form
    # evidence: ev-30d93e9b86 routes/web.php:90, ev-b89dc20389 routes/web.php:126
    Then the request is denied as unauthorized

  # evidence: ev-8c20439fb8 routes/web.php:90, ev-990cd31e42 routes/web.php:126
  @query:ShowCreatePageForm @confidence:strong
  Scenario: A user without the page-create permission cannot show the create page form
    # evidence: ev-fe67a96bbb app/Entities/Controllers/PageController.php:53
    Given a user without the "page-create" permission
    # evidence: ev-8c20439fb8 routes/web.php:90, ev-990cd31e42 routes/web.php:126
    When the user shows the create page form
    # evidence: ev-fe67a96bbb app/Entities/Controllers/PageController.php:53
    Then the request is denied as forbidden

  # evidence: ev-6e808bafb0 routes/web.php:111
  @command:DeletePageBooks @confidence:strong
  Scenario: Delete the page books
    # evidence: ev-175a73d074 app/Entities/Controllers/PageController.php:328, ev-bf00d2e11d routes/web.php:111
    Given a signed-in user
    # evidence: ev-6e808bafb0 routes/web.php:111
    And an existing page books
    # evidence: ev-6e808bafb0 routes/web.php:111
    When the user deletes the page books
    # evidence: ev-78bdf8f1ed routes/web.php:111
    Then the page books is deleted

  # evidence: ev-6e808bafb0 routes/web.php:111
  @command:DeletePageBooks @confidence:strong
  Scenario: An unauthenticated user cannot delete the page books
    # evidence: ev-bf00d2e11d routes/web.php:111
    Given a user who is not signed in
    # evidence: ev-6e808bafb0 routes/web.php:111
    When the user deletes the page books
    # evidence: ev-bf00d2e11d routes/web.php:111
    Then the request is denied as unauthorized

  # evidence: ev-6e808bafb0 routes/web.php:111
  @command:DeletePageBooks @confidence:strong
  Scenario: A user without the page-delete permission cannot delete the page books
    # evidence: ev-175a73d074 app/Entities/Controllers/PageController.php:328
    Given a user without the "page-delete" permission
    # evidence: ev-6e808bafb0 routes/web.php:111
    When the user deletes the page books
    # evidence: ev-175a73d074 app/Entities/Controllers/PageController.php:328
    Then the request is denied as forbidden

  # evidence: ev-8ddffe3b65 routes/web.php:94
  @query:GetPageBooks @confidence:strong
  Scenario: Retrieve the page books
    # evidence: ev-5363aef03e routes/web.php:94
    Given a signed-in user
    # evidence: ev-8ddffe3b65 routes/web.php:94
    And an existing page books
    # evidence: ev-8ddffe3b65 routes/web.php:94
    When the user retrieves the page books
    # evidence: ev-a862998330 routes/web.php:94
    Then the page books is returned

  # evidence: ev-8ddffe3b65 routes/web.php:94
  @query:GetPageBooks @confidence:strong
  Scenario: An unauthenticated user cannot retrieve the page books
    # evidence: ev-5363aef03e routes/web.php:94
    Given a user who is not signed in
    # evidence: ev-8ddffe3b65 routes/web.php:94
    When the user retrieves the page books
    # evidence: ev-5363aef03e routes/web.php:94
    Then the request is denied as unauthorized

  # evidence: ev-572135871d routes/web.php:110
  @command:UpdatePageBooks @confidence:strong
  Scenario: Update the page books
    # evidence: ev-a7927390fd app/Entities/Controllers/PageController.php:223, ev-deae6abb1d routes/web.php:110
    Given a signed-in user
    # evidence: ev-572135871d routes/web.php:110
    And an existing page books
    # evidence: ev-572135871d routes/web.php:110, ev-c615f93552 app/Entities/Controllers/PageController.php:217
    When the user updates the page books with
      | field | rules                     |
      | name  | required, string, max 255 |
    # evidence: ev-bb14cf6f21 routes/web.php:110
    Then the page books is updated

  # evidence: ev-572135871d routes/web.php:110
  @command:UpdatePageBooks @confidence:strong
  Scenario Outline: Updating the page books is rejected when a field is invalid
    # evidence: ev-a7927390fd app/Entities/Controllers/PageController.php:223, ev-deae6abb1d routes/web.php:110
    Given a signed-in user
    # evidence: ev-572135871d routes/web.php:110
    When the user updates the page books
    # evidence: ev-0d54e1f888 app/Entities/Controllers/PageController.php:220, ev-163e783abf app/Entities/Controllers/PageController.php:220, ev-f102a3b450 app/Entities/Controllers/PageController.php:220
    Then the request is rejected because the <field> is <problem>

    Examples:
      | field | problem                        |
      # evidence: ev-0d54e1f888 app/Entities/Controllers/PageController.php:220
      | name  | missing                        |
      # evidence: ev-f102a3b450 app/Entities/Controllers/PageController.php:220
      | name  | not a text                     |
      # evidence: ev-163e783abf app/Entities/Controllers/PageController.php:220
      | name  | not small enough (at most 255) |

  # evidence: ev-572135871d routes/web.php:110
  @command:UpdatePageBooks @confidence:strong
  Scenario: An unauthenticated user cannot update the page books
    # evidence: ev-deae6abb1d routes/web.php:110
    Given a user who is not signed in
    # evidence: ev-572135871d routes/web.php:110
    When the user updates the page books
    # evidence: ev-deae6abb1d routes/web.php:110
    Then the request is denied as unauthorized

  # evidence: ev-572135871d routes/web.php:110
  @command:UpdatePageBooks @confidence:strong
  Scenario: A user without the page-update permission cannot update the page books
    # evidence: ev-a7927390fd app/Entities/Controllers/PageController.php:223
    Given a user without the "page-update" permission
    # evidence: ev-572135871d routes/web.php:110
    When the user updates the page books
    # evidence: ev-a7927390fd app/Entities/Controllers/PageController.php:223
    Then the request is denied as forbidden

  # evidence: ev-dbd2ff3681 routes/web.php:193
  @query:ShowLinkPageForm @confidence:strong
  Scenario: Show the link page form
    # evidence: ev-f28ffb02d0 routes/web.php:193
    Given a signed-in user
    # evidence: ev-dbd2ff3681 routes/web.php:193
    And an existing page
    # evidence: ev-dbd2ff3681 routes/web.php:193
    When the user shows the link page form
    # evidence: ev-4c5733f42a routes/web.php:193
    Then the link page form is returned

  # evidence: ev-dbd2ff3681 routes/web.php:193
  @query:ShowLinkPageForm @confidence:strong
  Scenario: An unauthenticated user cannot show the link page form
    # evidence: ev-f28ffb02d0 routes/web.php:193
    Given a user who is not signed in
    # evidence: ev-dbd2ff3681 routes/web.php:193
    When the user shows the link page form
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
