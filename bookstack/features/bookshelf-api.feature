# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:BookshelfApi
Feature: BookshelfApi
  Operations found in the code: GET /api/shelves, POST /api/shelves, DELETE /api/shelves/{id}, GET /api/shelves/{id}, PUT /api/shelves/{id}.

  # evidence: ev-abcde273fc routes/api.php:58, ev-f2e098d9c3 routes/web.php:49
  @query:ListBookshelfApis @confidence:strong
  Scenario: List the bookshelf apis
    # evidence: ev-67e741492d routes/web.php:49
    Given a signed-in user
    # evidence: ev-abcde273fc routes/api.php:58, ev-f2e098d9c3 routes/web.php:49
    When the user lists the bookshelf apis
    # evidence: ev-7b9bbcea48 routes/api.php:58, ev-92e2b7354d routes/web.php:49
    Then the bookshelf apis are returned

  # evidence: ev-abcde273fc routes/api.php:58, ev-f2e098d9c3 routes/web.php:49
  @query:ListBookshelfApis @confidence:strong
  Scenario: An unauthenticated user cannot list the bookshelf apis
    # evidence: ev-67e741492d routes/web.php:49
    Given a user who is not signed in
    # evidence: ev-abcde273fc routes/api.php:58, ev-f2e098d9c3 routes/web.php:49
    When the user lists the bookshelf apis
    # evidence: ev-67e741492d routes/web.php:49
    Then the request is denied as unauthorized

  # evidence: ev-03ac705784 routes/web.php:50, ev-38a0a271c5 routes/api.php:59
  @command:CreateBookshelfApi @confidence:strong
  Scenario: Create a bookshelf api
    # evidence: ev-14a2dbec88 app/Entities/Controllers/BookshelfApiController.php:49, ev-4b9faca76b routes/web.php:50, ev-c6c5a97a9e app/Entities/Controllers/BookshelfController.php:77
    Given a signed-in user
    # evidence: ev-03ac705784 routes/web.php:50, ev-38a0a271c5 routes/api.php:59, ev-fcecbeb78b app/Entities/Controllers/BookshelfController.php:75
    When the user creates a bookshelf api with
      | field            | rules                     |
      | name             | required, string, max 255 |
      | description_html | string, max 2000          |
      | tags             | array                     |
    # evidence: ev-2592d4e4c3 routes/web.php:50, ev-4dee1865e3 routes/api.php:59
    Then the bookshelf api is created

  # evidence: ev-03ac705784 routes/web.php:50, ev-38a0a271c5 routes/api.php:59
  @command:CreateBookshelfApi @confidence:strong
  Scenario Outline: Creating a bookshelf api is rejected when a field is invalid
    # evidence: ev-14a2dbec88 app/Entities/Controllers/BookshelfApiController.php:49, ev-4b9faca76b routes/web.php:50, ev-c6c5a97a9e app/Entities/Controllers/BookshelfController.php:77
    Given a signed-in user
    # evidence: ev-03ac705784 routes/web.php:50, ev-38a0a271c5 routes/api.php:59
    When the user creates a bookshelf api
    # evidence: ev-44239f742b app/Entities/Controllers/BookshelfController.php:79, ev-5740b0a86a app/Entities/Controllers/BookshelfController.php:79, ev-879973d9a6 app/Entities/Controllers/BookshelfController.php:80, ev-a67b9bb373 app/Entities/Controllers/BookshelfController.php:80, ev-a691392ef1 app/Entities/Controllers/BookshelfController.php:82, ev-bdae050ae1 app/Entities/Controllers/BookshelfController.php:79
    Then the request is rejected because the <field> is <problem>

    Examples:
      | field            | problem                         |
      # evidence: ev-a67b9bb373 app/Entities/Controllers/BookshelfController.php:80
      | description html | not a text                      |
      # evidence: ev-879973d9a6 app/Entities/Controllers/BookshelfController.php:80
      | description html | not small enough (at most 2000) |
      # evidence: ev-bdae050ae1 app/Entities/Controllers/BookshelfController.php:79
      | name             | missing                         |
      # evidence: ev-5740b0a86a app/Entities/Controllers/BookshelfController.php:79
      | name             | not a text                      |
      # evidence: ev-44239f742b app/Entities/Controllers/BookshelfController.php:79
      | name             | not small enough (at most 255)  |
      # evidence: ev-a691392ef1 app/Entities/Controllers/BookshelfController.php:82
      | tags             | not a list                      |

  # evidence: ev-03ac705784 routes/web.php:50, ev-38a0a271c5 routes/api.php:59
  @command:CreateBookshelfApi @confidence:strong
  Scenario: An unauthenticated user cannot create a bookshelf api
    # evidence: ev-4b9faca76b routes/web.php:50
    Given a user who is not signed in
    # evidence: ev-03ac705784 routes/web.php:50, ev-38a0a271c5 routes/api.php:59
    When the user creates a bookshelf api
    # evidence: ev-4b9faca76b routes/web.php:50
    Then the request is denied as unauthorized

  # evidence: ev-03ac705784 routes/web.php:50, ev-38a0a271c5 routes/api.php:59
  @command:CreateBookshelfApi @confidence:strong
  Scenario: A user without the bookshelf-create-all permission cannot create a bookshelf api
    # evidence: ev-14a2dbec88 app/Entities/Controllers/BookshelfApiController.php:49, ev-c6c5a97a9e app/Entities/Controllers/BookshelfController.php:77
    Given a user without the "bookshelf-create-all" permission
    # evidence: ev-03ac705784 routes/web.php:50, ev-38a0a271c5 routes/api.php:59
    When the user creates a bookshelf api
    # evidence: ev-14a2dbec88 app/Entities/Controllers/BookshelfApiController.php:49, ev-c6c5a97a9e app/Entities/Controllers/BookshelfController.php:77
    Then the request is denied as forbidden

  # evidence: ev-15439336e2 routes/api.php:62, ev-e5fd261977 routes/web.php:55
  @command:DeleteBookshelfApi @confidence:strong
  Scenario: Delete the bookshelf api
    # evidence: ev-2e042a400f app/Entities/Controllers/BookshelfApiController.php:107, ev-d1a87db3dd routes/web.php:55, ev-de38cef2a5 app/Entities/Controllers/BookshelfController.php:212
    Given a signed-in user
    # evidence: ev-15439336e2 routes/api.php:62, ev-e5fd261977 routes/web.php:55
    And an existing bookshelf api
    # evidence: ev-15439336e2 routes/api.php:62, ev-e5fd261977 routes/web.php:55
    When the user deletes the bookshelf api
    # evidence: ev-1de7cb62af routes/api.php:62, ev-5229fcdda9 routes/web.php:55
    Then the bookshelf api is deleted

  # evidence: ev-15439336e2 routes/api.php:62, ev-e5fd261977 routes/web.php:55
  @command:DeleteBookshelfApi @confidence:strong
  Scenario: An unauthenticated user cannot delete the bookshelf api
    # evidence: ev-d1a87db3dd routes/web.php:55
    Given a user who is not signed in
    # evidence: ev-15439336e2 routes/api.php:62, ev-e5fd261977 routes/web.php:55
    When the user deletes the bookshelf api
    # evidence: ev-d1a87db3dd routes/web.php:55
    Then the request is denied as unauthorized

  # evidence: ev-15439336e2 routes/api.php:62, ev-e5fd261977 routes/web.php:55
  @command:DeleteBookshelfApi @confidence:strong
  Scenario: A user without the bookshelf-delete permission cannot delete the bookshelf api
    # evidence: ev-2e042a400f app/Entities/Controllers/BookshelfApiController.php:107, ev-de38cef2a5 app/Entities/Controllers/BookshelfController.php:212
    Given a user without the "bookshelf-delete" permission
    # evidence: ev-15439336e2 routes/api.php:62, ev-e5fd261977 routes/web.php:55
    When the user deletes the bookshelf api
    # evidence: ev-2e042a400f app/Entities/Controllers/BookshelfApiController.php:107, ev-de38cef2a5 app/Entities/Controllers/BookshelfController.php:212
    Then the request is denied as forbidden

  # evidence: ev-058a67b352 routes/web.php:53, ev-7cfde04843 routes/api.php:60
  @query:GetBookshelfApi @confidence:strong
  Scenario: Retrieve the bookshelf api
    # evidence: ev-a3f91bfc36 routes/web.php:53, ev-daa4a5520a app/Entities/Controllers/BookshelfController.php:108
    Given a signed-in user
    # evidence: ev-058a67b352 routes/web.php:53, ev-7cfde04843 routes/api.php:60
    And an existing bookshelf api
    # evidence: ev-058a67b352 routes/web.php:53, ev-7cfde04843 routes/api.php:60
    When the user retrieves the bookshelf api
    # evidence: ev-42b5ec39af routes/web.php:53, ev-9e6f02257a routes/api.php:60
    Then the bookshelf api is returned

  # evidence: ev-058a67b352 routes/web.php:53, ev-7cfde04843 routes/api.php:60
  @query:GetBookshelfApi @confidence:strong
  Scenario: An unauthenticated user cannot retrieve the bookshelf api
    # evidence: ev-a3f91bfc36 routes/web.php:53
    Given a user who is not signed in
    # evidence: ev-058a67b352 routes/web.php:53, ev-7cfde04843 routes/api.php:60
    When the user retrieves the bookshelf api
    # evidence: ev-a3f91bfc36 routes/web.php:53
    Then the request is denied as unauthorized

  # evidence: ev-058a67b352 routes/web.php:53, ev-7cfde04843 routes/api.php:60
  @query:GetBookshelfApi @confidence:strong
  Scenario: A user without the bookshelf-view permission cannot retrieve the bookshelf api
    # evidence: ev-daa4a5520a app/Entities/Controllers/BookshelfController.php:108
    Given a user without the "bookshelf-view" permission
    # evidence: ev-058a67b352 routes/web.php:53, ev-7cfde04843 routes/api.php:60
    When the user retrieves the bookshelf api
    # evidence: ev-daa4a5520a app/Entities/Controllers/BookshelfController.php:108
    Then the request is denied as forbidden

  # evidence: ev-44cb11c894 routes/web.php:54, ev-6476e4f872 routes/api.php:61
  @command:UpdateBookshelfApi @confidence:strong
  Scenario: Update the bookshelf api
    # evidence: ev-23457833e9 routes/web.php:54, ev-2eddf03101 app/Entities/Controllers/BookshelfController.php:171, ev-8bf1241216 app/Entities/Controllers/BookshelfApiController.php:88
    Given a signed-in user
    # evidence: ev-44cb11c894 routes/web.php:54, ev-6476e4f872 routes/api.php:61
    And an existing bookshelf api
    # evidence: ev-44cb11c894 routes/web.php:54, ev-6476e4f872 routes/api.php:61, ev-c1cd41fe9c app/Entities/Controllers/BookshelfController.php:168
    When the user updates the bookshelf api with
      | field            | rules                     |
      | name             | required, string, max 255 |
      | description_html | string, max 2000          |
      | tags             | array                     |
    # evidence: ev-37211b02cc routes/web.php:54, ev-e857948b1b routes/api.php:61
    Then the bookshelf api is updated

  # evidence: ev-44cb11c894 routes/web.php:54, ev-6476e4f872 routes/api.php:61
  @command:UpdateBookshelfApi @confidence:strong
  Scenario Outline: Updating the bookshelf api is rejected when a field is invalid
    # evidence: ev-23457833e9 routes/web.php:54, ev-2eddf03101 app/Entities/Controllers/BookshelfController.php:171, ev-8bf1241216 app/Entities/Controllers/BookshelfApiController.php:88
    Given a signed-in user
    # evidence: ev-44cb11c894 routes/web.php:54, ev-6476e4f872 routes/api.php:61
    When the user updates the bookshelf api
    # evidence: ev-07172281f3 app/Entities/Controllers/BookshelfController.php:173, ev-1ac883630e app/Entities/Controllers/BookshelfController.php:174, ev-ba0f019b41 app/Entities/Controllers/BookshelfController.php:173, ev-e2ec899305 app/Entities/Controllers/BookshelfController.php:174, ev-f617a7c0a9 app/Entities/Controllers/BookshelfController.php:176, ev-f97ae285e9 app/Entities/Controllers/BookshelfController.php:173
    Then the request is rejected because the <field> is <problem>

    Examples:
      | field            | problem                         |
      # evidence: ev-e2ec899305 app/Entities/Controllers/BookshelfController.php:174
      | description html | not a text                      |
      # evidence: ev-1ac883630e app/Entities/Controllers/BookshelfController.php:174
      | description html | not small enough (at most 2000) |
      # evidence: ev-07172281f3 app/Entities/Controllers/BookshelfController.php:173
      | name             | missing                         |
      # evidence: ev-ba0f019b41 app/Entities/Controllers/BookshelfController.php:173
      | name             | not a text                      |
      # evidence: ev-f97ae285e9 app/Entities/Controllers/BookshelfController.php:173
      | name             | not small enough (at most 255)  |
      # evidence: ev-f617a7c0a9 app/Entities/Controllers/BookshelfController.php:176
      | tags             | not a list                      |

  # evidence: ev-44cb11c894 routes/web.php:54, ev-6476e4f872 routes/api.php:61
  @command:UpdateBookshelfApi @confidence:strong
  Scenario: An unauthenticated user cannot update the bookshelf api
    # evidence: ev-23457833e9 routes/web.php:54
    Given a user who is not signed in
    # evidence: ev-44cb11c894 routes/web.php:54, ev-6476e4f872 routes/api.php:61
    When the user updates the bookshelf api
    # evidence: ev-23457833e9 routes/web.php:54
    Then the request is denied as unauthorized

  # evidence: ev-44cb11c894 routes/web.php:54, ev-6476e4f872 routes/api.php:61
  @command:UpdateBookshelfApi @confidence:strong
  Scenario: A user without the bookshelf-update permission cannot update the bookshelf api
    # evidence: ev-2eddf03101 app/Entities/Controllers/BookshelfController.php:171, ev-8bf1241216 app/Entities/Controllers/BookshelfApiController.php:88
    Given a user without the "bookshelf-update" permission
    # evidence: ev-44cb11c894 routes/web.php:54, ev-6476e4f872 routes/api.php:61
    When the user updates the bookshelf api
    # evidence: ev-2eddf03101 app/Entities/Controllers/BookshelfController.php:171, ev-8bf1241216 app/Entities/Controllers/BookshelfApiController.php:88
    Then the request is denied as forbidden
