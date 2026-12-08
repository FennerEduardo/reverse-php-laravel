# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:Article
Feature: Article
  Operations found in the code: GET /api/articles, POST /api/articles, DELETE /api/articles/{article}, GET /api/articles/{article}, PATCH /api/articles/{article}, PUT /api/articles/{article}.
  References: Comment, Tag, User.

  # evidence: ev-181c2e3e10 routes/api.php:30
  @query:ListArticles @confidence:inferred
  Scenario: List the articles
    # evidence: ev-181c2e3e10 routes/api.php:30
    When the user lists the articles
    # evidence: ev-f58b60d02f routes/api.php:30
    Then the articles are returned

  # evidence: ev-7470fc9ef0 routes/api.php:30
  @command:CreateArticle @confidence:strong
  Scenario: Create an article
    # evidence: ev-74690742a3 app/Http/Controllers/Api/ArticleController.php:25
    Given a signed-in user
    # evidence: ev-7470fc9ef0 routes/api.php:30, ev-a542af059e app/Http/Requests/Api/CreateArticle.php:4
    When the user creates an article with
      | field       | rules                     |
      | title       | required, string, max 255 |
      | description | required, string, max 255 |
      | body        | required, string          |
      | tagList     | array                     |
    # evidence: ev-f58b60d02f routes/api.php:30
    Then the article is created

  # evidence: ev-7470fc9ef0 routes/api.php:30
  @command:CreateArticle @confidence:strong
  Scenario Outline: Creating an article is rejected when a field is invalid
    # evidence: ev-74690742a3 app/Http/Controllers/Api/ArticleController.php:25
    Given a signed-in user
    # evidence: ev-7470fc9ef0 routes/api.php:30
    When the user creates an article
    # evidence: ev-28583b0932 app/Http/Requests/Api/CreateArticle.php:28, ev-2a9972bfba app/Http/Requests/Api/CreateArticle.php:25, ev-3bc79e0117 app/Http/Requests/Api/CreateArticle.php:26, ev-5a22835939 app/Http/Requests/Api/CreateArticle.php:27, ev-65397e55c7 app/Http/Requests/Api/CreateArticle.php:27, ev-783ca47321 app/Http/Requests/Api/CreateArticle.php:26, ev-abe289b173 app/Http/Requests/Api/CreateArticle.php:25, ev-c37cac6189 app/Http/Requests/Api/CreateArticle.php:25, ev-d38cadf050 app/Http/Requests/Api/CreateArticle.php:26
    Then the request is rejected because the <field> is <problem>

    Examples:
      | field       | problem                        |
      # evidence: ev-5a22835939 app/Http/Requests/Api/CreateArticle.php:27
      | body        | missing                        |
      # evidence: ev-65397e55c7 app/Http/Requests/Api/CreateArticle.php:27
      | body        | not a text                     |
      # evidence: ev-3bc79e0117 app/Http/Requests/Api/CreateArticle.php:26
      | description | missing                        |
      # evidence: ev-d38cadf050 app/Http/Requests/Api/CreateArticle.php:26
      | description | not a text                     |
      # evidence: ev-783ca47321 app/Http/Requests/Api/CreateArticle.php:26
      | description | not small enough (at most 255) |
      # evidence: ev-28583b0932 app/Http/Requests/Api/CreateArticle.php:28
      | tag list    | not a list                     |
      # evidence: ev-abe289b173 app/Http/Requests/Api/CreateArticle.php:25
      | title       | missing                        |
      # evidence: ev-2a9972bfba app/Http/Requests/Api/CreateArticle.php:25
      | title       | not a text                     |
      # evidence: ev-c37cac6189 app/Http/Requests/Api/CreateArticle.php:25
      | title       | not small enough (at most 255) |

  # evidence: ev-7470fc9ef0 routes/api.php:30
  @command:CreateArticle @confidence:strong
  Scenario: An unauthenticated user cannot create an article
    # evidence: ev-74690742a3 app/Http/Controllers/Api/ArticleController.php:25
    Given a user who is not signed in
    # evidence: ev-7470fc9ef0 routes/api.php:30
    When the user creates an article
    # evidence: ev-74690742a3 app/Http/Controllers/Api/ArticleController.php:25
    Then the request is denied as unauthorized

  # evidence: ev-43493a011f routes/api.php:30
  @command:DeleteArticle @confidence:strong
  Scenario: Delete the article
    # evidence: ev-74690742a3 app/Http/Controllers/Api/ArticleController.php:25
    Given a signed-in user
    # evidence: ev-43493a011f routes/api.php:30
    And an existing article
    # evidence: ev-43493a011f routes/api.php:30
    When the user deletes the article
    # evidence: ev-f58b60d02f routes/api.php:30
    Then the article is deleted

  # evidence: ev-43493a011f routes/api.php:30
  @command:DeleteArticle @confidence:strong
  Scenario: An unauthenticated user cannot delete the article
    # evidence: ev-74690742a3 app/Http/Controllers/Api/ArticleController.php:25
    Given a user who is not signed in
    # evidence: ev-43493a011f routes/api.php:30
    When the user deletes the article
    # evidence: ev-74690742a3 app/Http/Controllers/Api/ArticleController.php:25
    Then the request is denied as unauthorized

  # evidence: ev-d1a4dbc3a2 routes/api.php:30
  @query:GetArticle @confidence:inferred
  Scenario: Retrieve the article
    # evidence: ev-d1a4dbc3a2 routes/api.php:30
    Given an existing article
    # evidence: ev-d1a4dbc3a2 routes/api.php:30
    When the user retrieves the article
    # evidence: ev-f58b60d02f routes/api.php:30
    Then the article is returned

  # evidence: ev-b475d168fd routes/api.php:30
  @command:PatchArticle @confidence:strong
  Scenario: Patch the article
    # evidence: ev-74690742a3 app/Http/Controllers/Api/ArticleController.php:25
    Given a signed-in user
    # evidence: ev-b475d168fd routes/api.php:30
    And an existing article
    # evidence: ev-95776f2959 app/Http/Requests/Api/UpdateArticle.php:4, ev-b475d168fd routes/api.php:30
    When the user patches the article with
      | field       | rules           |
      | title       | string, max 255 |
      | description | string, max 255 |
      | body        | string          |
    # evidence: ev-f58b60d02f routes/api.php:30
    Then the article is patched

  # evidence: ev-b475d168fd routes/api.php:30
  @command:PatchArticle @confidence:strong
  Scenario Outline: Patching the article is rejected when a field is invalid
    # evidence: ev-74690742a3 app/Http/Controllers/Api/ArticleController.php:25
    Given a signed-in user
    # evidence: ev-b475d168fd routes/api.php:30
    When the user patches the article
    # evidence: ev-30b8a42071 app/Http/Requests/Api/UpdateArticle.php:39, ev-38e669be2a app/Http/Requests/Api/UpdateArticle.php:38, ev-428a9f5e90 app/Http/Requests/Api/UpdateArticle.php:37, ev-71ad4d7572 app/Http/Requests/Api/UpdateArticle.php:37, ev-efb9d0925e app/Http/Requests/Api/UpdateArticle.php:38
    Then the request is rejected because the <field> is <problem>

    Examples:
      | field       | problem                        |
      # evidence: ev-30b8a42071 app/Http/Requests/Api/UpdateArticle.php:39
      | body        | not a text                     |
      # evidence: ev-efb9d0925e app/Http/Requests/Api/UpdateArticle.php:38
      | description | not a text                     |
      # evidence: ev-38e669be2a app/Http/Requests/Api/UpdateArticle.php:38
      | description | not small enough (at most 255) |
      # evidence: ev-428a9f5e90 app/Http/Requests/Api/UpdateArticle.php:37
      | title       | not a text                     |
      # evidence: ev-71ad4d7572 app/Http/Requests/Api/UpdateArticle.php:37
      | title       | not small enough (at most 255) |

  # evidence: ev-b475d168fd routes/api.php:30
  @command:PatchArticle @confidence:strong
  Scenario: An unauthenticated user cannot patch the article
    # evidence: ev-74690742a3 app/Http/Controllers/Api/ArticleController.php:25
    Given a user who is not signed in
    # evidence: ev-b475d168fd routes/api.php:30
    When the user patches the article
    # evidence: ev-74690742a3 app/Http/Controllers/Api/ArticleController.php:25
    Then the request is denied as unauthorized

  # evidence: ev-1bb114df32 routes/api.php:30
  @command:UpdateArticle @confidence:strong
  Scenario: Update the article
    # evidence: ev-74690742a3 app/Http/Controllers/Api/ArticleController.php:25
    Given a signed-in user
    # evidence: ev-1bb114df32 routes/api.php:30
    And an existing article
    # evidence: ev-1bb114df32 routes/api.php:30, ev-95776f2959 app/Http/Requests/Api/UpdateArticle.php:4
    When the user updates the article with
      | field       | rules           |
      | title       | string, max 255 |
      | description | string, max 255 |
      | body        | string          |
    # evidence: ev-f58b60d02f routes/api.php:30
    Then the article is updated

  # evidence: ev-1bb114df32 routes/api.php:30
  @command:UpdateArticle @confidence:strong
  Scenario Outline: Updating the article is rejected when a field is invalid
    # evidence: ev-74690742a3 app/Http/Controllers/Api/ArticleController.php:25
    Given a signed-in user
    # evidence: ev-1bb114df32 routes/api.php:30
    When the user updates the article
    # evidence: ev-30b8a42071 app/Http/Requests/Api/UpdateArticle.php:39, ev-38e669be2a app/Http/Requests/Api/UpdateArticle.php:38, ev-428a9f5e90 app/Http/Requests/Api/UpdateArticle.php:37, ev-71ad4d7572 app/Http/Requests/Api/UpdateArticle.php:37, ev-efb9d0925e app/Http/Requests/Api/UpdateArticle.php:38
    Then the request is rejected because the <field> is <problem>

    Examples:
      | field       | problem                        |
      # evidence: ev-30b8a42071 app/Http/Requests/Api/UpdateArticle.php:39
      | body        | not a text                     |
      # evidence: ev-efb9d0925e app/Http/Requests/Api/UpdateArticle.php:38
      | description | not a text                     |
      # evidence: ev-38e669be2a app/Http/Requests/Api/UpdateArticle.php:38
      | description | not small enough (at most 255) |
      # evidence: ev-428a9f5e90 app/Http/Requests/Api/UpdateArticle.php:37
      | title       | not a text                     |
      # evidence: ev-71ad4d7572 app/Http/Requests/Api/UpdateArticle.php:37
      | title       | not small enough (at most 255) |

  # evidence: ev-1bb114df32 routes/api.php:30
  @command:UpdateArticle @confidence:strong
  Scenario: An unauthenticated user cannot update the article
    # evidence: ev-74690742a3 app/Http/Controllers/Api/ArticleController.php:25
    Given a user who is not signed in
    # evidence: ev-1bb114df32 routes/api.php:30
    When the user updates the article
    # evidence: ev-74690742a3 app/Http/Controllers/Api/ArticleController.php:25
    Then the request is denied as unauthorized
