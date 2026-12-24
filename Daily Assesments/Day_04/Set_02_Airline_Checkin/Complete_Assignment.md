
# DAY 04 – SET 02
# AIRLINE WEB CHECK-IN – BLOCKED DEPENDENCY

**Hexaware Python Track | Doing Scrum – Sprint Simulation**

---

## 1. BUSINESS SCENARIO

An airline's web check-in development team is in the middle of a Sprint.

The team is developing a seat-upgrade feature that requires access to a payment-gateway sandbox.

However, the payment-gateway sandbox becomes unavailable, blocking development and testing.

The Scrum team must calculate its capacity, prepare the Sprint Plan, record the impediment, refine upcoming stories and coordinate work across distributed time zones.

### Project Information

| Parameter | Details |
|---|---|
| Application | Airline Web Check-in |
| Team Size | 6 Members |
| Working Days | 8 Days |
| Focus Factor | 70% |
| Major Dependency | Payment-Gateway Sandbox |
| Blocked Feature | Seat Upgrade |
| Sprint Type | Scrum |

---

## 2. TASK 1 – TEAM CAPACITY CALCULATION

### 2.1 What is Team Capacity?

Team capacity represents the available working time of the team during a Sprint after considering the focus factor.

The focus factor accounts for meetings, discussions, administrative activities and other interruptions.

### 2.2 Capacity Formula

Team Capacity = Team Members × Working Days × Focus Factor

Calculation:

= 6 × 8 × 70%

= 48 × 0.70

**Team Capacity = 33.6 Focused Person-Days**

Assuming 8 working hours per person per day:

Focused Capacity = 33.6 × 8

**Total Capacity = 268.8 Focused Working Hours**

### Capacity Summary

| Parameter | Value |
|---|---:|
| Team Members | 6 |
| Working Days | 8 |
| Focus Factor | 70% |
| Total Available Person-Days | 48 |
| Focused Person-Days | 33.6 |
| Working Hours per Day | 8 |
| Focused Working Hours | 268.8 |

### 2.3 Decide the Story Points to Commit

Capacity in hours cannot be directly converted into Story Points.

Story Points represent relative complexity, effort and uncertainty.

Since historical team velocity is not provided in the scenario, use the following illustrative planning assumption:

**Proposed Sprint Commitment: 24 Story Points**

This is a planning assumption, not a value calculated directly from the capacity formula.

---

## 3. TASK 2 – SPRINT GOAL AND STORY SELECTION

### 3.1 Illustrative Product Backlog

The original supplied backlog is not included in the uploaded assignment document. The following stories are representative examples for this case study.

| ID | User Story | Story Points | Priority |
|---|---|---:|---|
| AC-01 | Enter Passenger Details | 3 | Must Have |
| AC-02 | Retrieve Booking Details | 5 | Must Have |
| AC-03 | Select Available Seat | 3 | Must Have |
| AC-04 | Validate Travel Documents | 5 | Must Have |
| AC-05 | Generate Boarding Pass | 5 | Must Have |
| AC-06 | Upgrade Seat Through Payment | 8 | Should Have |
| AC-07 | Send Check-in Confirmation | 2 | Should Have |
| AC-08 | Download Boarding Pass | 3 | Should Have |

### 3.2 Selected Sprint Backlog

| ID | Selected Story | Story Points |
|---|---|---:|
| AC-01 | Enter Passenger Details | 3 |
| AC-02 | Retrieve Booking Details | 5 |
| AC-03 | Select Available Seat | 3 |
| AC-04 | Validate Travel Documents | 5 |
| AC-05 | Generate Boarding Pass | 5 |
| AC-07 | Send Check-in Confirmation | 2 |
| | **Total** | **23** |

The team selects 23 points, within the illustrative commitment of 24 points.

The blocked seat-upgrade story is excluded from the initial Sprint selection because its external dependency is unavailable.

### 3.3 Sprint Goal

**Sprint Goal:**

Enable passengers to complete the essential web check-in process by retrieving booking details, entering passenger information, selecting available seats, validating travel documents and generating boarding passes.

### 3.4 Definition of Ready Check

Each selected story must satisfy the following readiness conditions.

| Story ID | Story Clearly Defined | Acceptance Criteria | Dependencies Known | Estimated | Ready |
|---|---|---|---|---|---|
| AC-01 | ✓ | ✓ | ✓ | ✓ | ✓ |
| AC-02 | ✓ | ✓ | ✓ | ✓ | ✓ |
| AC-03 | ✓ | ✓ | ✓ | ✓ | ✓ |
| AC-04 | ✓ | ✓ | ✓ | ✓ | ✓ |
| AC-05 | ✓ | ✓ | ✓ | ✓ | ✓ |
| AC-07 | ✓ | ✓ | ✓ | ✓ | ✓ |

### DoR Checklist

- [ ] User story is clearly written.
- [ ] Business value is understood.
- [ ] Acceptance criteria are documented.
- [ ] Dependencies are identified.
- [ ] Story points are estimated.
- [ ] Required designs and information are available.

---

## 4. TASK 3 – IMPEDIMENT LOG AND RESOLUTION

### 4.1 Impediment Description

The payment-gateway sandbox required for developing and testing the seat-upgrade feature becomes unavailable.

As a result, Developers cannot complete payment integration testing.

### 4.2 Impediment Log

| Field | Details |
|---|---|
| Impediment ID | IMP-AC-01 |
| Description | Payment-gateway sandbox unavailable. |
| Impact | Seat-upgrade development and payment testing are blocked. |
| Owner | Scrum Master |
| Technical Contact | Payment Integration Team |
| Escalation Path | Scrum Master → Payment Team Lead → Vendor Support |
| Expected Resolution | Restore sandbox access or provide an alternative test environment. |
| Status | Open / Under Investigation |

### 4.3 Impact Analysis

| Area | Impact |
|---|---|
| Seat Upgrade | Development and payment validation blocked. |
| Boarding Pass | No direct impact on the independent functionality. |
| Passenger Details | No direct impact. |
| Document Validation | No direct impact. |
| Sprint Goal | Can still be achieved without seat upgrade. |

### 4.4 How the Scrum Master Removes the Impediment

1. Identify and record the sandbox outage.
2. Contact the payment integration team.
3. Escalate the issue to the payment vendor if necessary.
4. Request an expected restoration time.
5. Coordinate access to an alternative test environment.
6. Help Developers continue with independent Sprint work.
7. Communicate the resolution status to the team.

### 4.5 Alternative Development Approach

While waiting for the sandbox, Developers can:

- Prepare payment request and response models.
- Write unit tests using mock payment responses.
- Implement independent validation logic.
- Review payment integration documentation.
- Continue other selected Sprint stories.

Mock testing must not be treated as proof that real payment integration works.

---

## 5. TASK 4 – BACKLOG REFINEMENT

Backlog Refinement is an ongoing activity in which the Scrum team reviews and improves upcoming Product Backlog items.

The team conducts a refinement session for the next Sprint's top five stories.

### 5.1 Next Sprint – Top Five Stories

| ID | Story | Initial Points | Priority |
|---|---|---:|---|
| AC-06 | Upgrade Seat Through Payment | 8 | High |
| AC-08 | Download Boarding Pass | 3 | High |
| AC-09 | Modify Passenger Details | 5 | Medium |
| AC-10 | Add Baggage Selection | 8 | Medium |
| AC-11 | Send Flight Status Notifications | 3 | Medium |

### 5.2 Identify Oversized Story

**AC-10 – Add Baggage Selection**

Original Story:

As a passenger, I want to add baggage during check-in so that I can carry additional luggage on my flight.

The story is relatively large because it combines baggage selection, fee calculation and payment confirmation.

### 5.3 Split the Story

| New Story | Description | Points |
|---|---|---:|
| AC-10A | Select Additional Baggage | 3 |
| AC-10B | Calculate Additional Baggage Charges | 2 |
| AC-10C | Confirm Baggage Selection | 3 |
| | **Total** | **8** |

### 5.4 Re-estimation

Original Estimate: 8 Story Points.

Revised Estimates:

3 + 2 + 3 = 8 Story Points.

The overall estimate remains 8 points, but the functionality is divided into smaller and more manageable stories.

### 5.5 Refinement Outcomes

- [x] Five upcoming stories reviewed.
- [x] Oversized story identified.
- [x] Large story split into three smaller stories.
- [x] Story-point estimates assigned.
- [x] Acceptance criteria to be clarified before Sprint Planning.
- [x] Dependencies identified.

---

## 6. TASK 5 – SPRINT REVIEW AGENDA AND DEMONSTRATION SCRIPT

### 6.1 Sprint Review Agenda

| Activity | Duration | Responsible Person |
|---|---:|---|
| Welcome and Sprint Goal Review | 5 minutes | Scrum Master |
| Demonstrate Booking Retrieval | 5 minutes | Developer |
| Demonstrate Passenger Details | 5 minutes | Developer |
| Demonstrate Seat Selection | 5 minutes | Developer |
| Demonstrate Document Validation | 5 minutes | Developer |
| Demonstrate Boarding Pass Generation | 5 minutes | Developer |
| Stakeholder Feedback | 10 minutes | Product Owner |
| Discuss Future Improvements | 5 minutes | Entire Team |

**Total Duration: 45 Minutes**

### 6.2 Demonstration Script

**Step 1 – Retrieve Booking Details**

- Given a passenger has a valid booking reference.
- When the passenger enters the booking reference and required identification details.
- Then the application retrieves the correct booking information.

**Step 2 – Enter Passenger Details**

- Given the booking information is displayed.
- When the passenger enters the required personal information.
- Then the application validates and saves the details.

**Step 3 – Select Available Seat**

- Given the passenger has completed the required details.
- When the passenger selects an available seat.
- Then the application reserves the selected seat for check-in.

**Step 4 – Validate Travel Documents**

- Given the passenger has entered travel document details.
- When the passenger submits the information.
- Then the application validates the required document details.

**Step 5 – Generate Boarding Pass**

- Given the check-in requirements are satisfied.
- When the passenger completes check-in.
- Then the application generates the boarding pass.

### 6.3 Sprint Review Feedback Template

| Feedback Area | Stakeholder Feedback | Follow-up |
|---|---|---|
| Booking Retrieval | To be collected | Review if needed |
| Passenger Details | To be collected | Review if needed |
| Seat Selection | To be collected | Review if needed |
| Document Validation | To be collected | Review if needed |
| Boarding Pass | To be collected | Review if needed |

Note: These are proposed demonstration scenarios. Actual acceptance criteria and completed functionality must be verified before the review.

---

## 7. TASK 6 – ASYNCHRONOUS DAILY STAND-UP

The airline team works across two different time zones.

An asynchronous stand-up allows Developers to provide updates through a shared written platform without requiring everyone to attend a meeting simultaneously.

### 7.1 Distributed Team Example

| Team Member | Time Zone | Local Update Time |
|---|---|---|
| Developer A | IST | 9:00 AM |
| Developer B | GMT | 9:00 AM |
| Developer C | IST | 9:00 AM |
| Developer D | GMT | 9:00 AM |

### 7.2 Written Asynchronous Stand-up

**Developer A – IST**

| Question | Update |
|---|---|
| Yesterday | Completed passenger booking retrieval functionality. |
| Today | Work on passenger information validation. |
| Blocker | No current blockers. |

**Developer B – GMT**

| Question | Update |
|---|---|
| Yesterday | Implemented seat-selection interface. |
| Today | Continue seat availability validation. |
| Blocker | Waiting for confirmation of seat availability API details. |

**Developer C – IST**

| Question | Update |
|---|---|
| Yesterday | Completed boarding pass layout. |
| Today | Integrate boarding pass generation. |
| Blocker | Requires clarification on final boarding pass data fields. |

### 7.3 Scrum Master Follow-up

- Review all written updates.
- Identify impediments.
- Contact the relevant team members.
- Escalate unresolved dependencies.
- Ensure updates are visible to the entire team.
- Arrange a focused discussion when synchronous communication is necessary.

### 7.4 Asynchronous vs Live Daily Stand-up

| Aspect | Asynchronous Stand-up | Live Stand-up |
|---|---|---|
| Communication | Written updates | Real-time discussion |
| Scheduling | Flexible | Fixed meeting time |
| Time Zones | Suitable for distributed teams | Difficult across large time differences |
| Immediate Clarification | Limited | Easy |
| Documentation | Written record available | Notes must be recorded separately |
| Team Interaction | Less direct | More interactive |

### Conclusion

Asynchronous stand-ups improve flexibility for distributed teams and reduce scheduling conflicts.

However, live stand-ups support immediate clarification and direct interaction.

A combination of written updates and focused discussions provides an effective approach for distributed Scrum teams.

---

## 8. FINAL DELIVERABLES CHECKLIST

- [x] Team capacity calculated.
- [x] Focus factor applied.
- [x] Sprint commitment proposed.
- [x] Sprint Goal prepared.
- [x] Selected Sprint stories documented.
- [x] Definition of Ready checked for selected stories.
- [x] Impediment log prepared.
- [x] Impediment impact analysed.
- [x] Scrum Master resolution approach documented.
- [x] Top five stories refined.
- [x] Oversized story split.
- [x] Revised estimation completed.
- [x] Sprint Review agenda prepared.
- [x] Demonstration script created.
- [x] Written asynchronous stand-up prepared.
- [x] Asynchronous versus live stand-up compared.

---

## 9. CONCLUSION

The Airline Web Check-in simulation demonstrates how Scrum teams manage external dependencies and maintain Sprint progress.

Team capacity helps establish a realistic work commitment. The impediment log improves transparency, while backlog refinement ensures upcoming stories are clear and manageable.

Sprint Reviews provide stakeholder feedback, and asynchronous stand-ups support collaboration across different time zones.

