# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:Theme
Feature: Theme
  Operations found in the code: GET /theme/{theme}/{path}.

  # evidence: ev-78834bbbb6 routes/web.php:394
  @query:GetTheme @confidence:inferred
  Scenario: Retrieve the theme
    # evidence: ev-78834bbbb6 routes/web.php:394
    Given an existing theme
    # evidence: ev-78834bbbb6 routes/web.php:394
    When the user retrieves the theme
    # evidence: ev-ceb6ce8475 routes/web.php:394
    Then the theme is returned
