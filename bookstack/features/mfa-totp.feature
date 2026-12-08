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
    # evidence: ev-1185bc7d60 routes/web.php:331, ev-e503bfe9a8 app/Access/Controllers/MfaTotpController.php:59
    When the user confirms a mfa totp with
      | field | rules                   |
      | code  | required, min 4, max 12 |
    # evidence: ev-65d3e3ad25 routes/web.php:331
    Then the mfa totp is confirmed

  # evidence: ev-1185bc7d60 routes/web.php:331
  @command:ConfirmMfaTotp @confidence:strong
  Scenario Outline: Confirming a mfa totp is rejected when a field is invalid
    # evidence: ev-1185bc7d60 routes/web.php:331
    When the user confirms a mfa totp
    # evidence: ev-692f50ffee app/Access/Controllers/MfaTotpController.php:63, ev-d07c0d1582 app/Access/Controllers/MfaTotpController.php:63, ev-fc460167ce app/Access/Controllers/MfaTotpController.php:63
    Then the request is rejected because the <field> is <problem>

    Examples:
      | field | problem                       |
      # evidence: ev-692f50ffee app/Access/Controllers/MfaTotpController.php:63
      | code  | missing                       |
      # evidence: ev-d07c0d1582 app/Access/Controllers/MfaTotpController.php:63
      | code  | not large enough (at least 4) |
      # evidence: ev-fc460167ce app/Access/Controllers/MfaTotpController.php:63
      | code  | not small enough (at most 12) |

  # evidence: ev-ab764c3b3a routes/web.php:330
  @query:GenerateMfaTotp @confidence:inferred
  Scenario: Generate a mfa totp
    # evidence: ev-ab764c3b3a routes/web.php:330
    When the user generates a mfa totp
    # evidence: ev-72a842aa94 routes/web.php:330
    Then the mfa totp is returned

  # evidence: ev-32fe1f98b7 routes/web.php:337
  @command:ViewIfy @confidence:inferred
  Scenario: View the ify
    # evidence: ev-32fe1f98b7 routes/web.php:337, ev-89d87520c8 app/Access/Controllers/MfaTotpController.php:88
    When the user views the ify with
      | field | rules                   |
      | code  | required, min 4, max 12 |
    # evidence: ev-8f8f1a4aeb routes/web.php:337
    Then the ify is viewed

  # evidence: ev-32fe1f98b7 routes/web.php:337
  @command:ViewIfy @confidence:strong
  Scenario Outline: Viewing the ify is rejected when a field is invalid
    # evidence: ev-32fe1f98b7 routes/web.php:337
    When the user views the ify
    # evidence: ev-05929db26e app/Access/Controllers/MfaTotpController.php:100, ev-30fb45009d app/Access/Controllers/MfaTotpController.php:100, ev-f9e7b5edad app/Access/Controllers/MfaTotpController.php:100
    Then the request is rejected because the <field> is <problem>

    Examples:
      | field | problem                       |
      # evidence: ev-05929db26e app/Access/Controllers/MfaTotpController.php:100
      | code  | missing                       |
      # evidence: ev-f9e7b5edad app/Access/Controllers/MfaTotpController.php:100
      | code  | not large enough (at least 4) |
      # evidence: ev-30fb45009d app/Access/Controllers/MfaTotpController.php:100
      | code  | not small enough (at most 12) |
