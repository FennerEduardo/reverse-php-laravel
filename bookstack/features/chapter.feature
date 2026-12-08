# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:Chapter
Feature: Chapter
  Operations found in the code: GET /api/chapters, POST /api/chapters, DELETE /api/chapters/{id}, GET /api/chapters/{id}, PUT /api/chapters/{id}, GET /api/chapters/{id}/export/html, GET /api/chapters/{id}/export/markdown, GET /api/chapters/{id}/export/pdf, GET /api/chapters/{id}/export/plaintext, GET /api/chapters/{id}/export/zip, DELETE /books/{bookSlug}/chapter/{chapterSlug}, GET /books/{bookSlug}/chapter/{chapterSlug}, PUT /books/{bookSlug}/chapter/{chapterSlug}, GET /books/{bookSlug}/create-chapter, POST /books/{bookSlug}/create-chapter.
  References: Page.

  # evidence: ev-58816b4c64 routes/api.php:36
  @query:ListChapters @confidence:inferred
  Scenario: List the chapters
    # evidence: ev-58816b4c64 routes/api.php:36
    When the user lists the chapters
    # evidence: ev-0aed83dbf2 routes/api.php:36
    Then the chapters are returned

  # evidence: ev-a131d4a7dd routes/api.php:37
  @command:CreateChapter @confidence:strong
  Scenario: Create a chapter
    # evidence: ev-896206e45c app/Entities/Controllers/ChapterApiController.php:69
    Given a signed-in user
    # evidence: ev-a131d4a7dd routes/api.php:37
    When the user creates a chapter
    # evidence: ev-eb54840f99 routes/api.php:37
    Then the chapter is created

  # evidence: ev-a131d4a7dd routes/api.php:37
  @command:CreateChapter @confidence:strong
  Scenario: A user without the chapter-create permission cannot create a chapter
    # evidence: ev-896206e45c app/Entities/Controllers/ChapterApiController.php:69
    Given a user without the "chapter-create" permission
    # evidence: ev-a131d4a7dd routes/api.php:37
    When the user creates a chapter
    # evidence: ev-896206e45c app/Entities/Controllers/ChapterApiController.php:69
    Then the request is denied as forbidden

  # evidence: ev-470b4d0445 routes/api.php:40
  @command:DeleteChapter @confidence:strong
  Scenario: Delete the chapter
    # evidence: ev-5ab24e8f91 app/Entities/Controllers/ChapterApiController.php:133
    Given a signed-in user
    # evidence: ev-470b4d0445 routes/api.php:40
    And an existing chapter
    # evidence: ev-470b4d0445 routes/api.php:40
    When the user deletes the chapter
    # evidence: ev-05874e6c75 routes/api.php:40
    Then the chapter is deleted

  # evidence: ev-470b4d0445 routes/api.php:40
  @command:DeleteChapter @confidence:strong
  Scenario: A user without the chapter-delete permission cannot delete the chapter
    # evidence: ev-5ab24e8f91 app/Entities/Controllers/ChapterApiController.php:133
    Given a user without the "chapter-delete" permission
    # evidence: ev-470b4d0445 routes/api.php:40
    When the user deletes the chapter
    # evidence: ev-5ab24e8f91 app/Entities/Controllers/ChapterApiController.php:133
    Then the request is denied as forbidden

  # evidence: ev-1b6996f1c7 routes/api.php:38
  @query:GetChapter @confidence:inferred
  Scenario: Retrieve the chapter
    # evidence: ev-1b6996f1c7 routes/api.php:38
    Given an existing chapter
    # evidence: ev-1b6996f1c7 routes/api.php:38
    When the user retrieves the chapter
    # evidence: ev-0580711beb routes/api.php:38
    Then the chapter is returned

  # evidence: ev-e0b91b1943 routes/api.php:39
  @command:UpdateChapter @confidence:strong
  Scenario: Update the chapter
    # evidence: ev-32b45996fb app/Entities/Controllers/ChapterApiController.php:108, ev-67ff466d2b app/Entities/Controllers/ChapterApiController.php:105
    Given a signed-in user
    # evidence: ev-e0b91b1943 routes/api.php:39
    And an existing chapter
    # evidence: ev-e0b91b1943 routes/api.php:39
    When the user updates the chapter
    # evidence: ev-0ab1910149 routes/api.php:39
    Then the chapter is updated

  # evidence: ev-e0b91b1943 routes/api.php:39
  @command:UpdateChapter @confidence:strong
  Scenario: A user without the chapter-update permission cannot update the chapter
    # evidence: ev-32b45996fb app/Entities/Controllers/ChapterApiController.php:108, ev-67ff466d2b app/Entities/Controllers/ChapterApiController.php:105
    Given a user without the "chapter-update" permission
    # evidence: ev-e0b91b1943 routes/api.php:39
    When the user updates the chapter
    # evidence: ev-32b45996fb app/Entities/Controllers/ChapterApiController.php:108, ev-67ff466d2b app/Entities/Controllers/ChapterApiController.php:105
    Then the request is denied as forbidden

  # evidence: ev-8960c51a80 routes/api.php:41
  @query:ExportChapterAsHtml @confidence:inferred
  Scenario: Export the chapter as "html"
    # evidence: ev-8960c51a80 routes/api.php:41
    Given an existing chapter
    # evidence: ev-8960c51a80 routes/api.php:41
    When the user exports the chapter as "html"
    # evidence: ev-c54429727d routes/api.php:41
    Then the chapter is returned

  # evidence: ev-511cea5d84 routes/api.php:44
  @query:ExportChapterAsMarkdown @confidence:inferred
  Scenario: Export the chapter as "markdown"
    # evidence: ev-511cea5d84 routes/api.php:44
    Given an existing chapter
    # evidence: ev-511cea5d84 routes/api.php:44
    When the user exports the chapter as "markdown"
    # evidence: ev-fff7465f87 routes/api.php:44
    Then the chapter is returned

  # evidence: ev-79c1c67360 routes/api.php:42
  @query:ExportChapterAsPdf @confidence:inferred
  Scenario: Export the chapter as "pdf"
    # evidence: ev-79c1c67360 routes/api.php:42
    Given an existing chapter
    # evidence: ev-79c1c67360 routes/api.php:42
    When the user exports the chapter as "pdf"
    # evidence: ev-9158b01ba6 routes/api.php:42
    Then the chapter is returned

  # evidence: ev-5e4f071f43 routes/api.php:43
  @query:ExportChapterAsPlaintext @confidence:inferred
  Scenario: Export the chapter as "plaintext"
    # evidence: ev-5e4f071f43 routes/api.php:43
    Given an existing chapter
    # evidence: ev-5e4f071f43 routes/api.php:43
    When the user exports the chapter as "plaintext"
    # evidence: ev-64eb340a75 routes/api.php:43
    Then the chapter is returned

  # evidence: ev-42a22fde5d routes/api.php:45
  @query:ExportChapterAsZip @confidence:inferred
  Scenario: Export the chapter as "zip"
    # evidence: ev-42a22fde5d routes/api.php:45
    Given an existing chapter
    # evidence: ev-42a22fde5d routes/api.php:45
    When the user exports the chapter as "zip"
    # evidence: ev-dd64587def routes/api.php:45
    Then the chapter is returned

  # evidence: ev-be3dcce0c2 routes/web.php:147
  @command:DeleteChapterBooks @confidence:strong
  Scenario: Delete the chapter books
    # evidence: ev-b0bab135b7 app/Entities/Controllers/ChapterController.php:165, ev-e1e8f73065 routes/web.php:147
    Given a signed-in user
    # evidence: ev-be3dcce0c2 routes/web.php:147
    And an existing chapter books
    # evidence: ev-be3dcce0c2 routes/web.php:147
    When the user deletes the chapter books
    # evidence: ev-26304bd6ca routes/web.php:147
    Then the chapter books is deleted

  # evidence: ev-be3dcce0c2 routes/web.php:147
  @command:DeleteChapterBooks @confidence:strong
  Scenario: An unauthenticated user cannot delete the chapter books
    # evidence: ev-e1e8f73065 routes/web.php:147
    Given a user who is not signed in
    # evidence: ev-be3dcce0c2 routes/web.php:147
    When the user deletes the chapter books
    # evidence: ev-e1e8f73065 routes/web.php:147
    Then the request is denied as unauthorized

  # evidence: ev-be3dcce0c2 routes/web.php:147
  @command:DeleteChapterBooks @confidence:strong
  Scenario: A user without the chapter-delete permission cannot delete the chapter books
    # evidence: ev-b0bab135b7 app/Entities/Controllers/ChapterController.php:165
    Given a user without the "chapter-delete" permission
    # evidence: ev-be3dcce0c2 routes/web.php:147
    When the user deletes the chapter books
    # evidence: ev-b0bab135b7 app/Entities/Controllers/ChapterController.php:165
    Then the request is denied as forbidden

  # evidence: ev-953c39238b routes/web.php:130
  @query:GetChapterBooks @confidence:strong
  Scenario: Retrieve the chapter books
    # evidence: ev-4c96a3a2d8 routes/web.php:130
    Given a signed-in user
    # evidence: ev-953c39238b routes/web.php:130
    And an existing chapter books
    # evidence: ev-953c39238b routes/web.php:130
    When the user retrieves the chapter books
    # evidence: ev-7c6c1743c6 routes/web.php:130
    Then the chapter books is returned

  # evidence: ev-953c39238b routes/web.php:130
  @query:GetChapterBooks @confidence:strong
  Scenario: An unauthenticated user cannot retrieve the chapter books
    # evidence: ev-4c96a3a2d8 routes/web.php:130
    Given a user who is not signed in
    # evidence: ev-953c39238b routes/web.php:130
    When the user retrieves the chapter books
    # evidence: ev-4c96a3a2d8 routes/web.php:130
    Then the request is denied as unauthorized

  # evidence: ev-834c6da4fb routes/web.php:131
  @command:UpdateChapterBooks @confidence:strong
  Scenario: Update the chapter books
    # evidence: ev-6b0f9699bc routes/web.php:131, ev-efb9396e1b app/Entities/Controllers/ChapterController.php:134
    Given a signed-in user
    # evidence: ev-834c6da4fb routes/web.php:131
    And an existing chapter books
    # evidence: ev-834c6da4fb routes/web.php:131, ev-bb19baf50e app/Entities/Controllers/ChapterController.php:124
    When the user updates the chapter books with
      | field               | rules                     |
      | name                | required, string, max 255 |
      | description_html    | string, max 2000          |
      | tags                | array                     |
      | default_template_id | integer                   |
    # evidence: ev-6c1520ed45 routes/web.php:131
    Then the chapter books is updated

  # evidence: ev-834c6da4fb routes/web.php:131
  @command:UpdateChapterBooks @confidence:strong
  Scenario Outline: Updating the chapter books is rejected when a field is invalid
    # evidence: ev-6b0f9699bc routes/web.php:131, ev-efb9396e1b app/Entities/Controllers/ChapterController.php:134
    Given a signed-in user
    # evidence: ev-834c6da4fb routes/web.php:131
    When the user updates the chapter books
    # evidence: ev-45bf199a97 app/Entities/Controllers/ChapterController.php:127, ev-4868a0f0c3 app/Entities/Controllers/ChapterController.php:128, ev-6d28cab501 app/Entities/Controllers/ChapterController.php:127, ev-85b7638a75 app/Entities/Controllers/ChapterController.php:128, ev-99ab20ecf0 app/Entities/Controllers/ChapterController.php:127, ev-9e87c9ea4e app/Entities/Controllers/ChapterController.php:129, ev-ce67b10a07 app/Entities/Controllers/ChapterController.php:130
    Then the request is rejected because the <field> is <problem>

    Examples:
      | field               | problem                         |
      # evidence: ev-ce67b10a07 app/Entities/Controllers/ChapterController.php:130
      | default template id | not a whole number              |
      # evidence: ev-85b7638a75 app/Entities/Controllers/ChapterController.php:128
      | description html    | not a text                      |
      # evidence: ev-4868a0f0c3 app/Entities/Controllers/ChapterController.php:128
      | description html    | not small enough (at most 2000) |
      # evidence: ev-6d28cab501 app/Entities/Controllers/ChapterController.php:127
      | name                | missing                         |
      # evidence: ev-99ab20ecf0 app/Entities/Controllers/ChapterController.php:127
      | name                | not a text                      |
      # evidence: ev-45bf199a97 app/Entities/Controllers/ChapterController.php:127
      | name                | not small enough (at most 255)  |
      # evidence: ev-9e87c9ea4e app/Entities/Controllers/ChapterController.php:129
      | tags                | not a list                      |

  # evidence: ev-834c6da4fb routes/web.php:131
  @command:UpdateChapterBooks @confidence:strong
  Scenario: An unauthenticated user cannot update the chapter books
    # evidence: ev-6b0f9699bc routes/web.php:131
    Given a user who is not signed in
    # evidence: ev-834c6da4fb routes/web.php:131
    When the user updates the chapter books
    # evidence: ev-6b0f9699bc routes/web.php:131
    Then the request is denied as unauthorized

  # evidence: ev-834c6da4fb routes/web.php:131
  @command:UpdateChapterBooks @confidence:strong
  Scenario: A user without the chapter-update permission cannot update the chapter books
    # evidence: ev-efb9396e1b app/Entities/Controllers/ChapterController.php:134
    Given a user without the "chapter-update" permission
    # evidence: ev-834c6da4fb routes/web.php:131
    When the user updates the chapter books
    # evidence: ev-efb9396e1b app/Entities/Controllers/ChapterController.php:134
    Then the request is denied as forbidden

  # evidence: ev-098d8a3c3c routes/web.php:128
  @query:ShowCreateChapterForm @confidence:strong
  Scenario: Show the create chapter form
    # evidence: ev-2ac5738bf1 app/Entities/Controllers/ChapterController.php:40, ev-89c6669b7e routes/web.php:128
    Given a signed-in user
    # evidence: ev-098d8a3c3c routes/web.php:128
    And an existing chapter
    # evidence: ev-098d8a3c3c routes/web.php:128
    When the user shows the create chapter form
    # evidence: ev-180b48d702 routes/web.php:128
    Then the create chapter form is returned

  # evidence: ev-098d8a3c3c routes/web.php:128
  @query:ShowCreateChapterForm @confidence:strong
  Scenario: An unauthenticated user cannot show the create chapter form
    # evidence: ev-89c6669b7e routes/web.php:128
    Given a user who is not signed in
    # evidence: ev-098d8a3c3c routes/web.php:128
    When the user shows the create chapter form
    # evidence: ev-89c6669b7e routes/web.php:128
    Then the request is denied as unauthorized

  # evidence: ev-098d8a3c3c routes/web.php:128
  @query:ShowCreateChapterForm @confidence:strong
  Scenario: A user without the chapter-create permission cannot show the create chapter form
    # evidence: ev-2ac5738bf1 app/Entities/Controllers/ChapterController.php:40
    Given a user without the "chapter-create" permission
    # evidence: ev-098d8a3c3c routes/web.php:128
    When the user shows the create chapter form
    # evidence: ev-2ac5738bf1 app/Entities/Controllers/ChapterController.php:40
    Then the request is denied as forbidden

  # evidence: ev-83a5e412ba routes/web.php:129
  @command:CreateChapterBooksCreateChapter @confidence:strong
  Scenario: Create the chapter books create chapter
    # evidence: ev-1d8b2ce985 app/Entities/Controllers/ChapterController.php:65, ev-fcc5ebd93b routes/web.php:129
    Given a signed-in user
    # evidence: ev-83a5e412ba routes/web.php:129, ev-c1e9e3284b app/Entities/Controllers/ChapterController.php:55
    When the user creates the chapter books create chapter with
      | field               | rules                     |
      | name                | required, string, max 255 |
      | description_html    | string, max 2000          |
      | tags                | array                     |
      | default_template_id | integer                   |
    # evidence: ev-aa17256eba routes/web.php:129
    Then the chapter books create chapter is created

  # evidence: ev-83a5e412ba routes/web.php:129
  @command:CreateChapterBooksCreateChapter @confidence:strong
  Scenario Outline: Creating the chapter books create chapter is rejected when a field is invalid
    # evidence: ev-1d8b2ce985 app/Entities/Controllers/ChapterController.php:65, ev-fcc5ebd93b routes/web.php:129
    Given a signed-in user
    # evidence: ev-83a5e412ba routes/web.php:129
    When the user creates the chapter books create chapter
    # evidence: ev-29b673a866 app/Entities/Controllers/ChapterController.php:60, ev-36d0f17898 app/Entities/Controllers/ChapterController.php:61, ev-854ba92b30 app/Entities/Controllers/ChapterController.php:58, ev-8992974014 app/Entities/Controllers/ChapterController.php:58, ev-e494d5ca4c app/Entities/Controllers/ChapterController.php:59, ev-ed78c0f13d app/Entities/Controllers/ChapterController.php:59, ev-f8cad36841 app/Entities/Controllers/ChapterController.php:58
    Then the request is rejected because the <field> is <problem>

    Examples:
      | field               | problem                         |
      # evidence: ev-36d0f17898 app/Entities/Controllers/ChapterController.php:61
      | default template id | not a whole number              |
      # evidence: ev-e494d5ca4c app/Entities/Controllers/ChapterController.php:59
      | description html    | not a text                      |
      # evidence: ev-ed78c0f13d app/Entities/Controllers/ChapterController.php:59
      | description html    | not small enough (at most 2000) |
      # evidence: ev-8992974014 app/Entities/Controllers/ChapterController.php:58
      | name                | missing                         |
      # evidence: ev-854ba92b30 app/Entities/Controllers/ChapterController.php:58
      | name                | not a text                      |
      # evidence: ev-f8cad36841 app/Entities/Controllers/ChapterController.php:58
      | name                | not small enough (at most 255)  |
      # evidence: ev-29b673a866 app/Entities/Controllers/ChapterController.php:60
      | tags                | not a list                      |

  # evidence: ev-83a5e412ba routes/web.php:129
  @command:CreateChapterBooksCreateChapter @confidence:strong
  Scenario: An unauthenticated user cannot create the chapter books create chapter
    # evidence: ev-fcc5ebd93b routes/web.php:129
    Given a user who is not signed in
    # evidence: ev-83a5e412ba routes/web.php:129
    When the user creates the chapter books create chapter
    # evidence: ev-fcc5ebd93b routes/web.php:129
    Then the request is denied as unauthorized

  # evidence: ev-83a5e412ba routes/web.php:129
  @command:CreateChapterBooksCreateChapter @confidence:strong
  Scenario: A user without the chapter-create permission cannot create the chapter books create chapter
    # evidence: ev-1d8b2ce985 app/Entities/Controllers/ChapterController.php:65
    Given a user without the "chapter-create" permission
    # evidence: ev-83a5e412ba routes/web.php:129
    When the user creates the chapter books create chapter
    # evidence: ev-1d8b2ce985 app/Entities/Controllers/ChapterController.php:65
    Then the request is denied as forbidden
