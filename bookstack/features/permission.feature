# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:Permission
Feature: Permission
  Operations found in the code: GET /books/{bookSlug}/chapter/{chapterSlug}/permissions, PUT /books/{bookSlug}/chapter/{chapterSlug}/permissions, GET /books/{bookSlug}/page/{pageSlug}/permissions, PUT /books/{bookSlug}/page/{pageSlug}/permissions, GET /books/{bookSlug}/permissions, PUT /books/{bookSlug}/permissions, GET /permissions/form-row/{entityType}/{roleId}, GET /shelves/{slug}/permissions, PUT /shelves/{slug}/permissions.

  # evidence: ev-9a08b3163d routes/web.php:138
  @query:GetChapter @confidence:strong
  Scenario: Retrieve the chapter
    # evidence: ev-cd768e4562 routes/web.php:138
    Given a signed-in user
    # evidence: ev-9a08b3163d routes/web.php:138
    And an existing chapter
    # evidence: ev-9a08b3163d routes/web.php:138
    When the user retrieves the chapter
    # evidence: ev-5f30dfa511 routes/web.php:138
    Then the chapter is returned

  # evidence: ev-9a08b3163d routes/web.php:138
  @query:GetChapter @confidence:strong
  Scenario: An unauthenticated user cannot retrieve the chapter
    # evidence: ev-cd768e4562 routes/web.php:138
    Given a user who is not signed in
    # evidence: ev-9a08b3163d routes/web.php:138
    When the user retrieves the chapter
    # evidence: ev-cd768e4562 routes/web.php:138
    Then the request is denied as unauthorized

  # evidence: ev-27e90e85f4 routes/web.php:144
  @command:UpdateChapter @confidence:strong
  Scenario: Update the chapter
    # evidence: ev-3dfdde92bb routes/web.php:144
    Given a signed-in user
    # evidence: ev-27e90e85f4 routes/web.php:144
    And an existing chapter
    # evidence: ev-27e90e85f4 routes/web.php:144
    When the user updates the chapter
    # evidence: ev-1e66057a90 routes/web.php:144
    Then the chapter is updated

  # evidence: ev-27e90e85f4 routes/web.php:144
  @command:UpdateChapter @confidence:strong
  Scenario: An unauthenticated user cannot update the chapter
    # evidence: ev-3dfdde92bb routes/web.php:144
    Given a user who is not signed in
    # evidence: ev-27e90e85f4 routes/web.php:144
    When the user updates the chapter
    # evidence: ev-3dfdde92bb routes/web.php:144
    Then the request is denied as unauthorized

  # evidence: ev-16dae87507 routes/web.php:107
  @query:GetPage @confidence:strong
  Scenario: Retrieve the page
    # evidence: ev-80ea7d1172 routes/web.php:107
    Given a signed-in user
    # evidence: ev-16dae87507 routes/web.php:107
    And an existing page
    # evidence: ev-16dae87507 routes/web.php:107
    When the user retrieves the page
    # evidence: ev-694e178840 routes/web.php:107
    Then the page is returned

  # evidence: ev-16dae87507 routes/web.php:107
  @query:GetPage @confidence:strong
  Scenario: An unauthenticated user cannot retrieve the page
    # evidence: ev-80ea7d1172 routes/web.php:107
    Given a user who is not signed in
    # evidence: ev-16dae87507 routes/web.php:107
    When the user retrieves the page
    # evidence: ev-80ea7d1172 routes/web.php:107
    Then the request is denied as unauthorized

  # evidence: ev-ff06d94d23 routes/web.php:108
  @command:UpdatePage @confidence:strong
  Scenario: Update the page
    # evidence: ev-d49395d794 routes/web.php:108
    Given a signed-in user
    # evidence: ev-ff06d94d23 routes/web.php:108
    And an existing page
    # evidence: ev-ff06d94d23 routes/web.php:108
    When the user updates the page
    # evidence: ev-48ac118ee9 routes/web.php:108
    Then the page is updated

  # evidence: ev-ff06d94d23 routes/web.php:108
  @command:UpdatePage @confidence:strong
  Scenario: An unauthenticated user cannot update the page
    # evidence: ev-d49395d794 routes/web.php:108
    Given a user who is not signed in
    # evidence: ev-ff06d94d23 routes/web.php:108
    When the user updates the page
    # evidence: ev-d49395d794 routes/web.php:108
    Then the request is denied as unauthorized

  # evidence: ev-903ca49b6e routes/web.php:74
  @query:GetBook @confidence:strong
  Scenario: Retrieve the book
    # evidence: ev-7cd94bab79 routes/web.php:74
    Given a signed-in user
    # evidence: ev-903ca49b6e routes/web.php:74
    And an existing book
    # evidence: ev-903ca49b6e routes/web.php:74
    When the user retrieves the book
    # evidence: ev-1db8d7f597 routes/web.php:74
    Then the book is returned

  # evidence: ev-903ca49b6e routes/web.php:74
  @query:GetBook @confidence:strong
  Scenario: An unauthenticated user cannot retrieve the book
    # evidence: ev-7cd94bab79 routes/web.php:74
    Given a user who is not signed in
    # evidence: ev-903ca49b6e routes/web.php:74
    When the user retrieves the book
    # evidence: ev-7cd94bab79 routes/web.php:74
    Then the request is denied as unauthorized

  # evidence: ev-243eed1801 routes/web.php:75
  @command:UpdateBook @confidence:strong
  Scenario: Update the book
    # evidence: ev-15429801ee routes/web.php:75
    Given a signed-in user
    # evidence: ev-243eed1801 routes/web.php:75
    And an existing book
    # evidence: ev-243eed1801 routes/web.php:75
    When the user updates the book
    # evidence: ev-c6d7f4709c routes/web.php:75
    Then the book is updated

  # evidence: ev-243eed1801 routes/web.php:75
  @command:UpdateBook @confidence:strong
  Scenario: An unauthenticated user cannot update the book
    # evidence: ev-15429801ee routes/web.php:75
    Given a user who is not signed in
    # evidence: ev-243eed1801 routes/web.php:75
    When the user updates the book
    # evidence: ev-15429801ee routes/web.php:75
    Then the request is denied as unauthorized

  # evidence: ev-e49b64b279 routes/web.php:232
  @query:GetPermission @confidence:strong
  Scenario: Retrieve the permission
    # evidence: ev-0a91120782 routes/web.php:232
    Given a signed-in user
    # evidence: ev-e49b64b279 routes/web.php:232
    And an existing permission
    # evidence: ev-e49b64b279 routes/web.php:232
    When the user retrieves the permission
    # evidence: ev-592ac07103 routes/web.php:232
    Then the permission is returned

  # evidence: ev-e49b64b279 routes/web.php:232
  @query:GetPermission @confidence:strong
  Scenario: An unauthenticated user cannot retrieve the permission
    # evidence: ev-0a91120782 routes/web.php:232
    Given a user who is not signed in
    # evidence: ev-e49b64b279 routes/web.php:232
    When the user retrieves the permission
    # evidence: ev-0a91120782 routes/web.php:232
    Then the request is denied as unauthorized

  # evidence: ev-93e69bf72d routes/web.php:56
  @query:GetShelf @confidence:strong
  Scenario: Retrieve the shelf
    # evidence: ev-49033512f3 routes/web.php:56
    Given a signed-in user
    # evidence: ev-93e69bf72d routes/web.php:56
    And an existing shelf
    # evidence: ev-93e69bf72d routes/web.php:56
    When the user retrieves the shelf
    # evidence: ev-712ccc208a routes/web.php:56
    Then the shelf is returned

  # evidence: ev-93e69bf72d routes/web.php:56
  @query:GetShelf @confidence:strong
  Scenario: An unauthenticated user cannot retrieve the shelf
    # evidence: ev-49033512f3 routes/web.php:56
    Given a user who is not signed in
    # evidence: ev-93e69bf72d routes/web.php:56
    When the user retrieves the shelf
    # evidence: ev-49033512f3 routes/web.php:56
    Then the request is denied as unauthorized

  # evidence: ev-40526a64dd routes/web.php:57
  @command:UpdateShelf @confidence:strong
  Scenario: Update the shelf
    # evidence: ev-3e3f037e06 routes/web.php:57
    Given a signed-in user
    # evidence: ev-40526a64dd routes/web.php:57
    And an existing shelf
    # evidence: ev-40526a64dd routes/web.php:57
    When the user updates the shelf
    # evidence: ev-cd8224006e routes/web.php:57
    Then the shelf is updated

  # evidence: ev-40526a64dd routes/web.php:57
  @command:UpdateShelf @confidence:strong
  Scenario: An unauthenticated user cannot update the shelf
    # evidence: ev-3e3f037e06 routes/web.php:57
    Given a user who is not signed in
    # evidence: ev-40526a64dd routes/web.php:57
    When the user updates the shelf
    # evidence: ev-3e3f037e06 routes/web.php:57
    Then the request is denied as unauthorized
