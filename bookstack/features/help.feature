# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:Help
Feature: Help
  Operations found in the code: GET /help/tinymce, GET /help/wysiwyg.

  # evidence: ev-f67abd9eae routes/web.php:390
  @query:ListHelps @confidence:inferred
  Scenario: List the helps
    # evidence: ev-f67abd9eae routes/web.php:390
    When the user lists the helps
    # evidence: ev-4c98f91525 routes/web.php:390
    Then the helps are returned

  # evidence: ev-f6a6f9358f routes/web.php:391
  @query:ListWysiwygHelps @confidence:inferred
  Scenario: List the wysiwyg helps
    # evidence: ev-f6a6f9358f routes/web.php:391
    When the user lists the wysiwyg helps
    # evidence: ev-f7d2de4be1 routes/web.php:391
    Then the wysiwyg helps are returned
