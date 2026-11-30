# Predicate Logic and Knowledge Representation

## 1. Facts

Facts represent information stored in the knowledge base.

Examples:

```prolog
location(street_a).
blocked(drain_a1).
drain(street_a, drain_a1).
heavy_rain(20261003).
standing_water(street_a, 20261003).
reported(street_a, 20261003).
waste_dumped(street_a).
resolved(street_d).
```

## 2. Predicates

| Predicate | Meaning |
|---|---|
| `location/1` | Identifies a known location |
| `drain/2` | Relates a location to a drain |
| `blocked/1` | Records a blocked drain |
| `heavy_rain/1` | Records heavy rainfall on a date |
| `standing_water/2` | Records standing water at a location and date |
| `reported/2` | Records a report for a location and date |
| `resolved/1` | Identifies a previously resolved case |
| `waste_dumped/1` | Records waste dumping at a location |

## 3. Inspection Flag Rule

A location is flagged when heavy rainfall, a blocked drain, and standing water are recorded for the same date.

```prolog
flag_for_inspection(L) :-
    heavy_rain(Date),
    drain(L, D),
    blocked(D),
    standing_water(L, Date).
```

This rule uses multiple conditions. All conditions must succeed for the rule to produce a result.

## 4. Repeated Reports

```prolog
repeated_reports(L) :-
    reported(L, Date1),
    reported(L, Date2),
    Date1 < Date2.
```

The rule identifies a location reported on two different dates. Date comparison prevents duplicate date pairs from being counted in reverse order.

## 5. Disjunction Through Multiple Rules

```prolog
flag_for_inspection(L) :-
    heavy_rain(Date),
    drain(L, D),
    blocked(D),
    standing_water(L, Date).

flag_for_inspection(L) :-
    repeated_reports(L).
```

The predicate can succeed through either of these alternative rules. This represents logical OR between the two ways of flagging a location.

## 6. Negation

```prolog
needs_inspection(L) :-
    flag_for_inspection(L),
    \+ resolved(L).
```

The location must be flagged, and Prolog must fail to prove that the location is resolved.

The operator `\+` represents Prolog's negation as failure. It is not classical mathematical negation and depends on what is currently recorded in the knowledge base.

## 7. High Priority

```prolog
high_priority(L) :-
    needs_inspection(L),
    waste_dumped(L).
```

A location is high priority when it needs inspection and waste dumping has also been recorded.

## 8. No Recorded Blocked Drains

```prolog
no_blocked_drains_recorded(L) :-
    location(L),
    \+ (drain(L, D), blocked(D)).
```

The rule succeeds when a known location has no drain recorded as blocked.

It does not prove that the drains are physically clear. It only describes the current knowledge base.

## 9. Variables

Variables in Prolog begin with uppercase letters or underscores.

Examples:

- `L` — location
- `D` — drain
- `Date` — observation date

Variables allow rules to work with different facts rather than being written for one specific location.

## 10. Querying and Backtracking

Example query:

```prolog
flag_for_inspection(L).
```

Prolog finds a solution for `L`. Pressing the semicolon in the console requests another solution through backtracking.

## 11. Conclusion

The system uses facts, rules, variables, conjunction, alternative clauses, negation as failure, and backtracking to represent and reason about drainage observations.