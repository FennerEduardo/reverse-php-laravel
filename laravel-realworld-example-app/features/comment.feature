# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:Comment
Feature: Comment
  Operations found in the code: GET /api/articles/{article}/comments, POST /api/articles/{article}/comments, DELETE /api/articles/{article}/comments/{comment}.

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
  @command:CreateComment @confidence:inferred
  Scenario: Create the comment
    # evidence: ev-794b1be968 routes/api.php:36
    When the user creates the comment
    # evidence: ev-0aed83dbf2 routes/api.php:36
    Then the comment is created

  # evidence: ev-b2fcaca902 routes/api.php:36
  @command:DeleteComment @confidence:inferred
  Scenario: Delete the comment
    # evidence: ev-b2fcaca902 routes/api.php:36
    Given an existing comment
    # evidence: ev-b2fcaca902 routes/api.php:36
    When the user deletes the comment
    # evidence: ev-0aed83dbf2 routes/api.php:36
    Then the comment is deleted
