# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:Comment
Feature: Comment
  Operations found in the code: GET /api/articles/{article}/comments, POST /api/articles/{article}/comments, DELETE /api/articles/{article}/comments/{comment}.
  References: Article, User.

  # evidence: ev-3cdee64543 routes/api.php:36
  @query:ListComments @confidence:inferred
  Scenario: List the comments
    # evidence: ev-3cdee64543 routes/api.php:36
    Given an existing comment
    # evidence: ev-3cdee64543 routes/api.php:36
    When the user lists the comments
    # evidence: ev-0aed83dbf2 routes/api.php:36
    Then the comments are returned

  # evidence: ev-794b1be968 routes/api.php:36
  @command:CreateComment @confidence:strong
  Scenario: Create the comment
    # evidence: ev-98dd2bfe8f app/Http/Controllers/Api/CommentController.php:22
    Given a signed-in user
    # evidence: ev-794b1be968 routes/api.php:36, ev-e531d3de20 app/Http/Requests/Api/CreateComment.php:4
    When the user creates the comment with
      | field | rules            |
      | body  | required, string |
    # evidence: ev-0aed83dbf2 routes/api.php:36
    Then the comment is created

  # evidence: ev-794b1be968 routes/api.php:36
  @command:CreateComment @confidence:strong
  Scenario Outline: Creating the comment is rejected when a field is invalid
    # evidence: ev-98dd2bfe8f app/Http/Controllers/Api/CommentController.php:22
    Given a signed-in user
    # evidence: ev-794b1be968 routes/api.php:36
    When the user creates the comment
    # evidence: ev-2b9f17acbb app/Http/Requests/Api/CreateComment.php:25, ev-a7416ac25a app/Http/Requests/Api/CreateComment.php:25
    Then the request is rejected because the <field> is <problem>

    Examples:
      | field | problem    |
      # evidence: ev-a7416ac25a app/Http/Requests/Api/CreateComment.php:25
      | body  | missing    |
      # evidence: ev-2b9f17acbb app/Http/Requests/Api/CreateComment.php:25
      | body  | not a text |

  # evidence: ev-794b1be968 routes/api.php:36
  @command:CreateComment @confidence:strong
  Scenario: An unauthenticated user cannot create the comment
    # evidence: ev-98dd2bfe8f app/Http/Controllers/Api/CommentController.php:22
    Given a user who is not signed in
    # evidence: ev-794b1be968 routes/api.php:36
    When the user creates the comment
    # evidence: ev-98dd2bfe8f app/Http/Controllers/Api/CommentController.php:22
    Then the request is denied as unauthorized

  # evidence: ev-b2fcaca902 routes/api.php:36
  @command:DeleteComment @confidence:strong
  Scenario: Delete the comment
    # evidence: ev-98dd2bfe8f app/Http/Controllers/Api/CommentController.php:22
    Given a signed-in user
    # evidence: ev-b2fcaca902 routes/api.php:36
    And an existing comment
    # evidence: ev-b2fcaca902 routes/api.php:36
    When the user deletes the comment
    # evidence: ev-0aed83dbf2 routes/api.php:36
    Then the comment is deleted

  # evidence: ev-b2fcaca902 routes/api.php:36
  @command:DeleteComment @confidence:strong
  Scenario: An unauthenticated user cannot delete the comment
    # evidence: ev-98dd2bfe8f app/Http/Controllers/Api/CommentController.php:22
    Given a user who is not signed in
    # evidence: ev-b2fcaca902 routes/api.php:36
    When the user deletes the comment
    # evidence: ev-98dd2bfe8f app/Http/Controllers/Api/CommentController.php:22
    Then the request is denied as unauthorized
