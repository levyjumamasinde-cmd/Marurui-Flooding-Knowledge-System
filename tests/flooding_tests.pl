% ============================================================
% AUTOMATED TESTS
% MARURUI FLOODING AND DRAINAGE KNOWLEDGE SYSTEM
% ============================================================

:- begin_tests(flooding_knowledge_base).

% Load the main knowledge base into the normal user module
:- user:consult('../flooding.pl').


% TEST 1: Verify flagged locations

test(flagged_locations) :-
    setof(L, user:flag_for_inspection(L), Locations),
    assertion(Locations == [street_a, street_b, street_d]).


% TEST 2: Verify locations needing inspection

test(locations_needing_inspection) :-
    setof(L, user:needs_inspection(L), Locations),
    assertion(Locations == [street_a, street_b]).


% TEST 3: Verify high-priority locations

test(high_priority_locations) :-
    setof(L, user:high_priority(L), Locations),
    assertion(Locations == [street_a]).


% TEST 4: Verify repeated-report reasoning

test(repeated_reports_street_b) :-
    assertion(user:repeated_reports(street_b)).


% TEST 5: Verify resolved location is excluded from inspection

test(resolved_street_d) :-
    assertion(user:resolved(street_d)),
    assertion(\+ user:needs_inspection(street_d)).


% TEST 6: Verify locations with no recorded blocked drains

test(no_recorded_blocked_drains) :-
    setof(L, user:no_blocked_drains_recorded(L), Locations),
    assertion(Locations == [street_c, street_e]).


% TEST 7: Verify known location

test(known_location_street_a) :-
    assertion(user:location(street_a)).


% TEST 8: Verify invalid location

test(invalid_location) :-
    assertion(\+ user:location(street_z)).


:- end_tests(flooding_knowledge_base).