# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:MfaTotp
Feature: MfaTotp
  Operations found in the code: POST /mfa/totp/confirm, GET /mfa/totp/generate, POST /mfa/totp/verify.

  # evidence: ev-1185bc7d60 routes/web.php:331
  @command:ConfirmMfaTotp @confidence:inferred
  Scenario: Confirm a mfa totp
    # evidence: ev-1185bc7d60 routes/web.php:331
    When the user confirms a mfa totp
    # evidence: ev-65d3e3ad25 routes/web.php:331
    Then the mfa totp is confirmed

  # evidence: ev-ab764c3b3a routes/web.php:330
  @query:GenerateMfaTotp @confidence:inferred
  Scenario: Generate a mfa totp
    # evidence: ev-ab764c3b3a routes/web.php:330
    When the user generates a mfa totp
    # evidence: ev-72a842aa94 routes/web.php:330
    Then the mfa totp is returned

  # evidence: ev-32fe1f98b7 routes/web.php:337
  @command:VerifyMfaTotp @confidence:inferred
  Scenario: Verify a mfa totp
    # evidence: ev-32fe1f98b7 routes/web.php:337
    When the user verifies a mfa totp
    # evidence: ev-8f8f1a4aeb routes/web.php:337
    Then the mfa totp is verified
