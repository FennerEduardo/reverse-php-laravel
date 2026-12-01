# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:Article
Feature: Article
  Operations found in the code: GET /api/articles, POST /api/articles, DELETE /api/articles/{article}, GET /api/articles/{article}, PATCH /api/articles/{article}, PUT /api/articles/{article}, DELETE /api/articles/{article}/favorite, POST /api/articles/{article}/favorite, GET /api/articles/feed.

  # evidence: ev-181c2e3e10 routes/api.php:30
  @query:ListArticles @confidence:inferred
  Scenario: List the articles
    # evidence: ev-181c2e3e10 routes/api.php:30
    When the user lists the articles
    # evidence: ev-f58b60d02f routes/api.php:30
    Then the articles are returned

  # evidence: ev-7470fc9ef0 routes/api.php:30
  @command:CreateArticle @confidence:inferred
  Scenario: Create an article
    # evidence: ev-7470fc9ef0 routes/api.php:30
    When the user creates an article
    # evidence: ev-f58b60d02f routes/api.php:30
    Then the article is created

  # evidence: ev-43493a011f routes/api.php:30
  @command:DeleteArticle @confidence:inferred
  Scenario: Delete the article
    # evidence: ev-43493a011f routes/api.php:30
    Given an existing article
    # evidence: ev-43493a011f routes/api.php:30
    When the user deletes the article
    # evidence: ev-f58b60d02f routes/api.php:30
    Then the article is deleted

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
  @command:PatchArticle @confidence:inferred
  Scenario: Patch the article
    # evidence: ev-b475d168fd routes/api.php:30
    Given an existing article
    # evidence: ev-b475d168fd routes/api.php:30
    When the user patches the article
    # evidence: ev-f58b60d02f routes/api.php:30
    Then the article is patched

  # evidence: ev-1bb114df32 routes/api.php:30
  @command:UpdateArticle @confidence:inferred
  Scenario: Update the article
    # evidence: ev-1bb114df32 routes/api.php:30
    Given an existing article
    # evidence: ev-1bb114df32 routes/api.php:30
    When the user updates the article
    # evidence: ev-f58b60d02f routes/api.php:30
    Then the article is updated

  # evidence: ev-c61a3f120d routes/api.php:28
  @command:DeleteArticleFavorite @confidence:inferred
  Scenario: Delete the article favorite
    # evidence: ev-c61a3f120d routes/api.php:28
    Given an existing article favorite
    # evidence: ev-c61a3f120d routes/api.php:28
    When the user deletes the article favorite
    # evidence: ev-35991d4044 routes/api.php:28
    Then the article favorite is deleted

  # evidence: ev-3cf47eef8f routes/api.php:27
  @command:AddArticle @confidence:inferred
  Scenario: Add the article
    # evidence: ev-3cf47eef8f routes/api.php:27
    Given an existing article
    # evidence: ev-3cf47eef8f routes/api.php:27
    When the user adds the article
    # evidence: ev-9119c64745 routes/api.php:27
    Then the article is added

  # evidence: ev-c540ba71d7 routes/api.php:26
  @query:ListFeedArticles @confidence:inferred
  Scenario: List the feed articles
    # evidence: ev-c540ba71d7 routes/api.php:26
    When the user lists the feed articles
    # evidence: ev-0ae71b13a6 routes/api.php:26
    Then the feed articles are returned
