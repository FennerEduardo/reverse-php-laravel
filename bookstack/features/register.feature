# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:Register
Feature: Register
  Operations found in the code: GET /register, POST /register.

  # evidence: ev-01d3cf0add routes/web.php:352
  @query:ShowRegisterRegisterForm @confidence:inferred
  Scenario: Show a register register form
    # evidence: ev-01d3cf0add routes/web.php:352
    When the user shows a register register form
    # evidence: ev-02cd94b844 routes/web.php:352
    Then the register register form is returned

  # evidence: ev-9846a70b4e routes/web.php:358
  @command:CreateRegister @confidence:inferred
  Scenario: Create a register
    # evidence: ev-9846a70b4e routes/web.php:358
    When the user creates a register
    # evidence: ev-057834a209 routes/web.php:358
    Then the register is created
