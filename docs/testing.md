# Testing Documentation

## 1. Purpose

The test suite checks whether the Marurui Flooding and Drainage Knowledge System produces the expected results from its sample dataset.

## 2. Testing Framework

SWI-Prolog PLUnit is used for automated unit testing.

## 3. Test Cases

| Test | Expected result |
|---|---|
| Flagged locations | Street A, Street B, Street D |
| Locations needing inspection | Street A, Street B |
| High-priority locations | Street A |
| Repeated reports at Street B | True |
| Resolved Street D | Excluded from inspection |
| No recorded blocked drains | Street C, Street E |
| Street A is a known location | True |
| Street Z is an invalid location | True for the negated existence check |

## 4. Running the Tests

From the project directory, load the test file in SWI-Prolog:

```prolog
consult('tests/flooding_tests.pl').
```

Then execute:

```prolog
run_tests.
```

## 5. Expected Output

```text
% All 8 tests passed
true.
```

## 6. Manual Testing

Individual predicates can also be tested using direct queries:

```prolog
flag_for_inspection(L).
needs_inspection(L).
high_priority(L).
all_drains_clear(L).
repeated_reports(street_b).
report_location(street_a).
report_location(street_b).
report_location(street_d).
report_location(street_z).
```

Note: If the predicate `all_drains_clear/1` has been renamed during logic refinement, use its updated replacement, `no_blocked_drains_recorded/1`.

## 7. Test Outcome

All eight automated tests have passed after the logic refinement, demonstrating that the expected outputs match the current sample knowledge base.