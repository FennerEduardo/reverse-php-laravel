# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:Chapter
Feature: Chapter
  Operations found in the code: GET /api/chapters, POST /api/chapters, DELETE /api/chapters/{id}, GET /api/chapters/{id}, PUT /api/chapters/{id}, GET /api/chapters/{id}/export/html, GET /api/chapters/{id}/export/markdown, GET /api/chapters/{id}/export/pdf, GET /api/chapters/{id}/export/plaintext, GET /api/chapters/{id}/export/zip.

  # evidence: ev-58816b4c64 routes/api.php:36
  @query:ListChapters @confidence:inferred
  Scenario: List the chapters
    # evidence: ev-58816b4c64 routes/api.php:36
    When the user lists the chapters
    # evidence: ev-0aed83dbf2 routes/api.php:36
    Then the chapters are returned

  # evidence: ev-a131d4a7dd routes/api.php:37
  @command:CreateChapter @confidence:inferred
  Scenario: Create a chapter
    # evidence: ev-a131d4a7dd routes/api.php:37
    When the user creates a chapter
    # evidence: ev-eb54840f99 routes/api.php:37
    Then the chapter is created

  # evidence: ev-470b4d0445 routes/api.php:40
  @command:DeleteChapter @confidence:inferred
  Scenario: Delete the chapter
    # evidence: ev-470b4d0445 routes/api.php:40
    Given an existing chapter
    # evidence: ev-470b4d0445 routes/api.php:40
    When the user deletes the chapter
    # evidence: ev-05874e6c75 routes/api.php:40
    Then the chapter is deleted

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
  @command:UpdateChapter @confidence:inferred
  Scenario: Update the chapter
    # evidence: ev-e0b91b1943 routes/api.php:39
    Given an existing chapter
    # evidence: ev-e0b91b1943 routes/api.php:39
    When the user updates the chapter
    # evidence: ev-0ab1910149 routes/api.php:39
    Then the chapter is updated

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
