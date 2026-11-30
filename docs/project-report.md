# MARURUI FLOODING AND DRAINAGE REPORTING SYSTEM

## 1. Introduction

Flooding and drainage problems can affect accessibility, infrastructure, and community safety. Monitoring drainage conditions requires collecting observations and identifying locations that may require attention.

This project implements a rule-based knowledge system using Prolog. The system represents drainage-related observations as facts and applies logical rules to identify locations that may need inspection.

## 2. Problem Statement

Drainage information such as blocked drains, standing water, repeated complaints, rainfall, and waste dumping may be recorded independently. Without a structured way of combining this information, it can be difficult to identify which locations should be prioritized for inspection.

The system addresses this problem by storing observations in a knowledge base and applying inference rules to derive inspection classifications.

## 3. Objectives

1. Represent drainage-related information using logical facts.
2. Develop rules for identifying locations flagged for inspection.
3. Identify repeated reports.
4. Classify unresolved inspection cases.
5. Determine high-priority locations.
6. Generate readable reports for individual locations.
7. Test the correctness of the system using automated tests.

## 4. Methodology

The project uses a rule-based approach implemented in SWI-Prolog.

The knowledge base contains:
- Locations
- Drain relationships
- Blocked drainage records
- Heavy rainfall records
- Standing water observations
- Residents' reports
- Waste dumping records
- Resolved cases

Prolog rules use these facts to derive inspection results.

## 5. System Design

The system consists of four main components.

### 5.1 Knowledge Base

Stores facts about locations, drains, environmental observations, and reports.

### 5.2 Inference Engine

Applies Prolog rules to determine inspection flags, repeated reports, unresolved cases, and high-priority cases.

### 5.3 Reporting Component

Produces readable reports for individual locations, including status, recorded evidence, and recommended action.

### 5.4 Testing Component

Uses PLUnit to verify that expected reasoning outcomes are produced.

## 6. Reasoning Rules

The system applies rules including:

- Flagging a location when heavy rainfall, a blocked drain, and standing water are recorded for the same date.
- Flagging a location when it has reports on multiple dates.
- Identifying unresolved locations requiring inspection.
- Assigning high priority to unresolved inspection cases associated with recorded waste dumping.
- Identifying locations where no blocked drains have been recorded.

## 7. Results

The current sample dataset produces the following reasoning results:

| Category | Locations |
|---|---|
| Flagged for inspection | Street A, Street B, Street D |
| Need inspection | Street A, Street B |
| High priority | Street A |
| Previously resolved | Street D |
| No blocked drains recorded | Street C, Street E |

These results are derived from the project's fictional sample facts.

## 8. Testing

Eight automated tests were implemented using PLUnit. The tests verify flagged locations, inspection locations, high-priority locations, repeated reports, resolved cases, locations without recorded blockages, valid locations, and invalid locations.

The current test results are 8/8 passed.

## 9. Limitations

- The dataset is fictional and limited in size.
- The system does not collect live weather data.
- The system does not use physical sensors or GPS.
- It depends on facts manually entered into the knowledge base.
- Absence of a recorded blockage does not prove a drain is physically clear.
- The rules are simplified and should not replace professional field assessment.

## 10. Future Improvements

Possible future improvements include:
- A user interface for entering reports.
- Expanding the location and drainage dataset.
- Incorporating real and verified observations.
- Adding date-based report management.
- Connecting the system to external weather information.
- Improving the classification and recommendation rules.

## 11. Conclusion

The Marurui Flooding and Drainage Reporting System demonstrates how Knowledge Representation and Reasoning can be applied to a practical problem. Through facts, rules, logical inference, and automated testing, the system identifies locations that may need inspection and generates reports to support decision-making.

The project demonstrates fundamental Prolog concepts and provides a foundation for further development.