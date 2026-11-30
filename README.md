# Marurui Flooding and Drainage Knowledge System

A rule-based knowledge system developed using SWI-Prolog for representing drainage-related observations and identifying locations that may require inspection in a fictional Marurui-area dataset.

## Project Overview

The system applies Knowledge Representation and Reasoning (KRR) concepts to drainage and flooding reports. It stores facts about locations, drains, blocked drainage, standing water, rainfall, resident reports, and resolved cases. Prolog rules use these facts to infer locations requiring inspection and determine inspection priorities.

## Objectives

- Represent drainage information using Prolog facts.
- Apply logical rules to infer locations requiring inspection.
- Identify repeated reports and high-priority cases.
- Generate location-specific reports.
- Demonstrate logical reasoning, negation, and automated testing.

## Features

- Location and drain knowledge base
- Flooding and rainfall observations
- Blockage detection
- Repeated-report detection
- Inspection classification
- High-priority classification
- Resolved-case handling
- Human-readable reports
- Automated PLUnit tests

## Technologies

- SWI-Prolog
- Prolog
- PLUnit testing
- Visual Studio Code

## Sample Queries

```prolog
flag_for_inspection(L).
needs_inspection(L).
high_priority(L).
repeated_reports(street_b).
report_location(street_a).
list_locations.
list_high_priority.
run_tests.
```

## Testing

The system has an automated test suite containing eight tests. All eight tests currently pass.

## Dataset Disclaimer

The location names and observation records are sample data created for demonstrating the knowledge system. They are not verified real-world flood reports.

## Author

Computer Science student project — Knowledge Representation and Reasoning.