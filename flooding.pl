
% ============================================================
% PROJECT: MARURUI FLOODING AND DRAINAGE REPORTING SYSTEM
% COURSE: KRR 2210 - KNOWLEDGE REPRESENTATION AND REASONING
% LANGUAGE: PROLOG (SWI-PROLOG)
% ============================================================


% ------------------------------------------------------------
% SECTION 1: DYNAMIC PREDICATE DECLARATIONS
% ------------------------------------------------------------

:- dynamic blocked/1.
:- dynamic standing_water/2.
:- dynamic reported/2.
:- dynamic resolved/1.
:- dynamic waste_dumped/1.
:- dynamic heavy_rain/1.


% ------------------------------------------------------------
% SECTION 2: KNOWLEDGE BASE - FACTS
% ------------------------------------------------------------

% 2.1 Locations in the Marurui area

location(street_a).
location(street_b).
location(street_c).
location(street_d).
location(street_e).


% 2.2 Drain-location relationships

drain(street_a, drain_a1).

drain(street_b, drain_b1).
drain(street_b, drain_b2).

drain(street_c, drain_c1).

drain(street_d, drain_d1).

drain(street_e, drain_e1).


% 2.3 Blocked drainage observations

blocked(drain_a1).
blocked(drain_b2).
blocked(drain_d1).


% 2.4 Heavy rainfall observations (YYYYMMDD)

heavy_rain(20261003).
heavy_rain(20261010).


% 2.5 Standing water observations (Location, Date)

standing_water(street_a, 20261003).
standing_water(street_c, 20261010).
standing_water(street_d, 20261003).


% 2.6 Residents' drainage reports (Location, Date)

reported(street_a, 20261003).

reported(street_b, 20261003).
reported(street_b, 20261010).

reported(street_c, 20261010).

reported(street_d, 20261003).


% 2.7 Waste-dumping observations

waste_dumped(street_a).
waste_dumped(street_d).


% 2.8 Resolved drainage problem

resolved(street_d).


% ------------------------------------------------------------
% SECTION 3: KNOWLEDGE-BASED REASONING RULES
% ------------------------------------------------------------

% RULE 1:
% Flag a location when heavy rainfall, a blocked drain,
% and standing water are recorded for the same date.

flag_for_inspection(L) :-
    heavy_rain(Date),
    drain(L, D),
    blocked(D),
    standing_water(L, Date).


% RULE 2:
% Repeated reports independently flag a location.

flag_for_inspection(L) :-
    repeated_reports(L).


% RULE 3:
% Identify locations reported on two different dates.
% Date ordering prevents duplicate pairs.

repeated_reports(L) :-
    reported(L, Date1),
    reported(L, Date2),
    Date1 < Date2.


% RULE 4:
% A flagged location needs inspection if unresolved.

needs_inspection(L) :-
    flag_for_inspection(L),
    \+ resolved(L).


% RULE 5:
% An unresolved location needing inspection with
% a waste-dumping report is considered high priority.

high_priority(L) :-
    needs_inspection(L),
    waste_dumped(L).


% RULE 6:
% A location is considered to have all drains clear
% when no drain there is recorded as blocked.

% A location has no recorded blocked drains
no_blocked_drains_recorded(L) :-
    location(L),
    \+ (drain(L, D), blocked(D)).

% ------------------------------------------------------------
% SECTION 4: REPORTING PREDICATES
% ------------------------------------------------------------

% 4.1 Display all known locations

list_locations :-
    location(L),
    write(L),
    nl,
    fail.

list_locations.


% 4.2 Display all locations flagged for inspection

list_flagged_locations :-
    flag_for_inspection(L),
    write(L),
    nl,
    fail.

list_flagged_locations.


% 4.3 Display locations needing inspection

list_inspection_locations :-
    needs_inspection(L),
    write(L),
    nl,
    fail.

list_inspection_locations.


% 4.4 Display high-priority locations

list_high_priority :-
    high_priority(L),
    write(L),
    nl,
    fail.

list_high_priority.


% 4.5 Display locations with no recorded blocked drains

list_clear_locations :-
    no_blocked_drains_recorded(L),
    write(L),
    nl,
    fail.

list_clear_locations.


% ============================================================
% END OF KNOWLEDGE BASE
% ============================================================

% ============================================================
% SECTION 5: HUMAN-READABLE REPORTING SYSTEM
% ============================================================

% 5.1 Generate a report for a specific location

report_location(L) :-
    location(L),
    nl,
    write('========================================'), nl,
    write(' FLOODING AND DRAINAGE REPORT'), nl,
    write('========================================'), nl,
    write('Location: '),
    write(L), nl,
    report_status(L),
    report_evidence(L),
    report_action(L),
    write('========================================'), nl,
    nl.

% Handle locations that do not exist in our knowledge base

report_location(L) :-
    \+ location(L),
    write('Error: Location not found in knowledge base.'), nl.


% 5.2 Determine the location status

report_status(L) :-
    resolved(L),
    write('Status: PREVIOUSLY FLAGGED - RESOLVED'), nl.

report_status(L) :-
    high_priority(L),
    write('Status: HIGH PRIORITY'), nl.

report_status(L) :-
    needs_inspection(L),
    \+ high_priority(L),
    write('Status: NEEDS INSPECTION'), nl.

report_status(L) :-
    \+ flag_for_inspection(L),
    write('Status: NO INSPECTION FLAG RECORDED'), nl.


% 5.3 Display recorded evidence

report_evidence(L) :-
    write('--- Recorded Evidence ---'), nl,

    ( blocked_drain_at(L)
    -> write('Blocked drainage: YES'), nl
    ;  write('Blocked drainage: NOT RECORDED'), nl
    ),

    ( standing_water_recorded(L)
    -> write('Standing water: YES'), nl
    ;  write('Standing water: NOT RECORDED'), nl
    ),

    ( repeated_reports(L)
    -> write('Repeated reports: YES'), nl
    ;  write('Repeated reports: NO'), nl
    ),

    ( waste_dumped(L)
    -> write('Waste dumping: RECORDED'), nl
    ;  write('Waste dumping: NOT RECORDED'), nl
    ).


% Helper: a location has a recorded blocked drain

blocked_drain_at(L) :-
    drain(L, D),
    blocked(D).


% Helper: standing water has been recorded at a location

standing_water_recorded(L) :-
    standing_water(L, _).


% 5.4 Provide recommended action

report_action(L) :-
    write('--- Recommended Action ---'), nl,

    ( resolved(L)
    -> write('Status indicates a previous issue was marked resolved.'), nl
    ;  high_priority(L)
    -> write('Priority inspection recommended.'), nl,
       write('Check drainage, standing water and waste dumping.'), nl
    ;  needs_inspection(L)
    -> write('Inspection recommended.'), nl,
       write('Verify the reported drainage conditions physically.'), nl
    ;  flag_for_inspection(L)
    -> write('Review the recorded reports and verify conditions.'), nl
    ;  write('Continue routine monitoring and reporting.'), nl
    ).

% ============================================================
% END OF REPORTING SYSTEM
% ============================================================