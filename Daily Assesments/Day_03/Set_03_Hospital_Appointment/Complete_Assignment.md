
# SET 03 – HOSPITAL APPOINTMENT BOOKING APPLICATION

**Hexaware Python Track – Day 3: Agile and Scrum**

---

## 1. PRODUCT VISION

### Product Name
Hospital Appointment Booking Application

### Business Scenario
A hospital group wants to develop a mobile application that allows patients to book, reschedule and cancel doctor appointments, with automated reminder notifications.

### Product Vision Statement

To develop a convenient, reliable and user-friendly hospital appointment booking application that enables patients to book, reschedule and cancel doctor appointments, view available schedules and receive timely reminders.

The application aims to reduce waiting time, simplify appointment management and improve the overall patient experience.

---

## 2. STAKEHOLDER IDENTIFICATION AND ROLE MAPPING

| Stakeholder | Responsibility | Mapping |
|---|---|---|
| Hospital Management | Defines business objectives and requirements. | Product Owner |
| Project Coordinator | Facilitates Scrum activities and removes impediments. | Scrum Master |
| Software Developers | Develop application functionality. | Developer |
| UI/UX Designer | Designs the application interface. | Developer |
| QA Engineer | Tests application functionality. | Developer |
| Patients | Book and manage appointments. | Customer |
| Doctors | Provide consultation and availability information. | Customer |
| Receptionists | Assist with appointment coordination. | Customer |

Note: Patients, doctors and receptionists are stakeholders/customers, not automatically Scrum accountabilities. The mapping identifies their closest relationship to the requested categories.

---

## 3. EPICS AND USER STORIES

Four Epics are defined with twelve User Stories.

### Epic 1 – Booking

| ID | User Story |
|---|---|
| HAB-01 | As a patient, I want to view available doctors so that I can choose a suitable doctor. |
| HAB-02 | As a patient, I want to view available appointment slots so that I can select a convenient time. |
| HAB-03 | As a patient, I want to book an appointment so that I can consult a doctor. |

### Epic 2 – Rescheduling and Cancellation

| ID | User Story |
|---|---|
| HAB-04 | As a patient, I want to view my existing appointments so that I can manage my bookings. |
| HAB-05 | As a patient, I want to reschedule an appointment so that I can choose another suitable time. |
| HAB-06 | As a patient, I want to cancel an appointment so that I can release an unused time slot. |

### Epic 3 – Reminders

| ID | User Story |
|---|---|
| HAB-07 | As a patient, I want to receive appointment confirmation so that I know my booking is successful. |
| HAB-08 | As a patient, I want to receive appointment reminders so that I do not forget my scheduled consultation. |
| HAB-09 | As a patient, I want to receive appointment change notifications so that I remain informed about updates. |

### Epic 4 – Doctor Schedule Management

| ID | User Story |
|---|---|
| HAB-10 | As a doctor, I want to view my daily appointments so that I can prepare for consultations. |
| HAB-11 | As a doctor, I want to update my availability so that patients can book appropriate time slots. |
| HAB-12 | As a doctor, I want to block unavailable time slots so that patients cannot book appointments during those periods. |

---

## 4. INVEST ANALYSIS

### INVEST Principles

| Principle | Meaning |
|---|---|
| I – Independent | Story can be developed independently. |
| N – Negotiable | Requirements can be discussed and refined. |
| V – Valuable | Provides customer or business value. |
| E – Estimable | Development effort can be estimated. |
| S – Small | Can be completed within a Sprint. |
| T – Testable | Has verifiable expected results. |

### INVEST Evaluation Table

Legend: ✓ = Satisfies the principle | ⚠ = Requires refinement

| Story ID | I | N | V | E | S | T |
|---|:---:|:---:|:---:|:---:|:---:|:---:|
| HAB-01 | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ |
| HAB-02 | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ |
| HAB-03 | ⚠ | ✓ | ✓ | ⚠ | ⚠ | ✓ |
| HAB-04 | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ |
| HAB-05 | ✓ | ✓ | ✓ | ⚠ | ⚠ | ✓ |
| HAB-06 | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ |
| HAB-07 | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ |
| HAB-08 | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ |
| HAB-09 | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ |
| HAB-10 | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ |
| HAB-11 | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ |
| HAB-12 | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ |

### Stories Requiring Improvement

**HAB-03 – Book an Appointment**

Original Story:

As a patient, I want to book an appointment so that I can consult a doctor.

Problem: The story may combine doctor selection, slot selection, patient details and booking confirmation.

Improved Vertical Stories:

1. As a patient, I want to select an available doctor so that I can choose whom to consult.
2. As a patient, I want to select an available appointment slot so that I can choose a convenient consultation time.
3. As a patient, I want to confirm my appointment so that my selected time is reserved.

**HAB-05 – Reschedule an Appointment**

Original Story:

As a patient, I want to reschedule an appointment so that I can choose another suitable time.

Problem: The story may combine viewing available slots, selecting a new time and confirming the change.

Improved Vertical Stories:

1. As a patient, I want to view alternative available slots so that I can choose another appointment time.
2. As a patient, I want to confirm a new appointment slot so that my existing appointment is rescheduled.

### Why Vertical Splitting?

Vertical splitting divides a large story into smaller, independently valuable functionalities that can be delivered to customers.

It does not divide the work into separate technical layers such as frontend, backend and database.

---

## 5. ACCEPTANCE CRITERIA

Acceptance criteria are written using the Given / When / Then format.

### HAB-01 – View Available Doctors

**Scenario 1: Display Available Doctors**

- Given the patient opens the appointment application.
- When the patient selects a medical speciality.
- Then the application displays available doctors under that speciality.

### HAB-02 – View Appointment Slots

**Scenario 1: Display Available Slots**

- Given the patient has selected a doctor.
- When the patient opens the doctor's schedule.
- Then the application displays available appointment slots.

**Scenario 2: No Available Slots**

- Given the selected doctor has no available slots.
- When the patient views the schedule.
- Then the application displays a message indicating that no slots are available.

### HAB-03 – Book an Appointment

**Scenario 1: Successful Booking**

- Given the patient has selected an available doctor and appointment slot.
- When the patient confirms the booking with valid details.
- Then the application confirms the appointment and generates a booking reference.

**Scenario 2: Slot Already Taken – Negative Scenario**

- Given the patient has selected an appointment slot that has become unavailable because another patient booked it.
- When the patient attempts to confirm the booking.
- Then the application rejects the booking and displays a message stating that the selected slot is no longer available.

### HAB-05 – Reschedule an Appointment

**Scenario 1: Successful Rescheduling**

- Given the patient has an existing appointment.
- When the patient selects and confirms another available slot.
- Then the application updates the appointment with the new date and time.

### HAB-06 – Cancel an Appointment

**Scenario 1: Successful Cancellation**

- Given the patient has an active appointment.
- When the patient confirms the cancellation.
- Then the application cancels the appointment and releases the reserved slot.

**Scenario 2: Already Cancelled Appointment**

- Given the appointment has already been cancelled.
- When the patient attempts to cancel it again.
- Then the application displays a message indicating that the appointment is already cancelled.

---

## 6. BUSINESS VALUE VS EFFORT PRIORITISATION

### Prioritisation Scale

| Level | Meaning |
|---|---|
| High | Essential for core application functionality. |
| Medium | Improves usability and customer experience. |
| Low | Optional enhancement. |

### Prioritisation Table

| ID | User Story | Business Value | Effort | Priority |
|---|---|---|---|---|
| HAB-01 | View Available Doctors | High | Low | High |
| HAB-02 | View Appointment Slots | High | Medium | High |
| HAB-03 | Book Appointment | High | High | High |
| HAB-04 | View Existing Appointments | High | Low | High |
| HAB-05 | Reschedule Appointment | High | Medium | High |
| HAB-06 | Cancel Appointment | High | Low | High |
| HAB-07 | Booking Confirmation | Medium | Low | Medium |
| HAB-08 | Appointment Reminders | Medium | Medium | Medium |
| HAB-09 | Appointment Change Notifications | Medium | Medium | Medium |
| HAB-10 | Doctor Daily Schedule | High | Medium | High |
| HAB-11 | Update Doctor Availability | High | Medium | High |
| HAB-12 | Block Unavailable Slots | High | Medium | High |

### Prioritisation Justification

Booking, doctor availability, rescheduling and cancellation are high-priority functionalities because they form the main purpose of the application.

Appointment reminders and change notifications improve the customer experience and can be delivered after essential booking functionality.

---

## 7. FIBONACCI ESTIMATION AND PLANNING POKER

### Fibonacci Story Point Scale

| Story Points | Complexity |
|---:|---|
| 1 | Very Simple |
| 2 | Simple |
| 3 | Moderate |
| 5 | Medium |
| 8 | Complex |
| 13 | Very Complex |

### Estimated Backlog

| ID | User Story | Priority | Story Points |
|---|---|---|---:|
| HAB-01 | View Available Doctors | High | 2 |
| HAB-02 | View Available Appointment Slots | High | 3 |
| HAB-03 | Book an Appointment | High | 8 |
| HAB-04 | View Existing Appointments | High | 2 |
| HAB-05 | Reschedule an Appointment | High | 5 |
| HAB-06 | Cancel an Appointment | High | 3 |
| HAB-07 | Booking Confirmation | Medium | 2 |
| HAB-08 | Appointment Reminders | Medium | 5 |
| HAB-09 | Appointment Change Notifications | Medium | 3 |
| HAB-10 | Doctor Daily Schedule | High | 3 |
| HAB-11 | Update Doctor Availability | High | 5 |
| HAB-12 | Block Unavailable Slots | High | 3 |
| | **TOTAL** | | **44** |

### Planning Poker Discussion

Selected Story: HAB-03 – Book an Appointment.

| Developer | Initial Estimate |
|---|---:|
| Developer A | 5 |
| Developer B | 8 |
| Developer C | 13 |

Discussion:

- Developer A considered basic appointment booking.
- Developer B considered slot validation and booking confirmation.
- Developer C considered additional scenarios such as duplicate bookings and simultaneous booking attempts.

After discussion, the team agreed on 8 story points.

**Final Estimate: 8 Story Points.**

### Difference Between Story Points and Hours

| Story Points | Hours |
|---|---|
| Measure relative complexity and effort. | Measure actual time spent. |
| Include uncertainty and risk. | Represent time duration. |
| Used for backlog estimation. | Used for time tracking. |
| Cannot be directly converted into hours. | Expressed in hours or minutes. |

Example:

A story estimated at 5 points does not necessarily require five hours. Story points represent relative effort, not a fixed duration.

---

## 8. DEFINITION OF READY (DoR)

A user story is ready for Sprint Planning when:

- [ ] User story is clearly written.
- [ ] Business value is identified.
- [ ] Acceptance criteria are documented.
- [ ] Dependencies are identified.
- [ ] Story is estimated using story points.
- [ ] Required designs and information are available.

---

## 9. DEFINITION OF DONE (DoD)

A user story is considered complete when:

- [ ] Required functionality is implemented.
- [ ] All acceptance criteria are satisfied.
- [ ] Unit and functional tests pass.
- [ ] Code review is completed.
- [ ] No critical or high-severity defects remain open.
- [ ] Documentation is updated and the feature is integrated.

---

## 10. JIRA PROJECT CONFIGURATION

### Project Details

| Configuration | Value |
|---|---|
| Project Name | Hospital Appointment Booking |
| Project Key | HOSPITAL |
| Project Type | Scrum |
| Board Type | Scrum Board |

### Epics to Create

1. Booking
2. Rescheduling and Cancellation
3. Reminders
4. Doctor Schedule Management

### Story Workflow

| Status | Description |
|---|---|
| To Do | Work is waiting to start. |
| In Progress | Development is underway. |
| In Review | Work is being reviewed and tested. |
| Done | Work meets the Definition of Done. |

Publish the 12 stories under their respective Epics and record the team's DoR and DoD checklists.

---

## 11. CONCLUSION

The Hospital Appointment Booking Application demonstrates how Agile and Scrum can be applied to healthcare appointment management.

By using Epics, User Stories, INVEST, acceptance criteria, business-value prioritisation and Planning Poker, the team can organise requirements, estimate work and deliver valuable functionality incrementally.

The DoR and DoD checklists further ensure that stories are properly prepared and completed according to agreed quality standards.

---

## 12. SUBMISSION CHECKLIST

- [x] Product vision statement.
- [x] Stakeholder identification.
- [x] Stakeholder-to-role mapping.
- [x] Four Epics created.
- [x] Twelve User Stories created.
- [x] INVEST analysis completed.
- [x] Stories requiring improvement identified.
- [x] Vertical splitting demonstrated.
- [x] Booking acceptance criteria prepared.
- [x] Cancellation acceptance criteria prepared.
- [x] Slot already taken negative scenario included.
- [x] Business value versus effort prioritisation completed.
- [x] Fibonacci estimation completed.
- [x] Planning Poker discussion documented.
- [x] Story points versus hours explained.
- [x] DoR checklist with six items.
- [x] DoD checklist with six items.
- [x] Jira project configuration documented.
- [ ] Jira board screenshot to be added.

