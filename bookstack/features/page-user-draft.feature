# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:PageUserDraft
Feature: PageUserDraft
  Operations found in the code: DELETE /page-user-drafts/{pageId}.

  # evidence: ev-f9c6bd7628 routes/web.php:113
  @command:DeletePageUserDraft @confidence:strong
  Scenario: Delete the page user draft
    # evidence: ev-84efc15e9e routes/web.php:113
    Given a signed-in user
    # evidence: ev-f9c6bd7628 routes/web.php:113
    And an existing page user draft
    # evidence: ev-f9c6bd7628 routes/web.php:113
    When the user deletes the page user draft
    # evidence: ev-17db9a5549 routes/web.php:113
    Then the page user draft is deleted

  # evidence: ev-f9c6bd7628 routes/web.php:113
  @command:DeletePageUserDraft @confidence:strong
  Scenario: An unauthenticated user cannot delete the page user draft
    # evidence: ev-84efc15e9e routes/web.php:113
    Given a user who is not signed in
    # evidence: ev-f9c6bd7628 routes/web.php:113
    When the user deletes the page user draft
    # evidence: ev-84efc15e9e routes/web.php:113
    Then the request is denied as unauthorized
