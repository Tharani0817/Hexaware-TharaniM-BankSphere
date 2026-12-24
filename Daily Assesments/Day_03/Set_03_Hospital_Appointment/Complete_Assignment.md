1. Product Vision Statement
Product Name: Hospital Appointment Booking Application

Product Vision:

To develop a convenient and reliable mobile application that enables patients to book, reschedule and cancel doctor appointments, view available schedules and receive appointment reminders. The application aims to reduce waiting time, simplify appointment management and improve the overall patient experience.
2. Stakeholder Identification and Scrum Role Mapping
The assignment asks us to identify stakeholders and map them to Product Owner, Scrum Master, Developer or Customer.
Stakeholder	Responsibility	Scrum Mapping
Hospital Management	Defines business objectives and requirements	Product Owner
Project Coordinator	Facilitates Scrum activities and removes blockers	Scrum Master
Software Developers	Develop the mobile application	Developer
UI/UX Designer	Designs the application interface	Developer
QA Engineer	Tests application functionality	Developer
Patients	Book and manage appointments	Customer
Doctors	Provide availability and appointment schedules	Customer
Receptionists	Assist with appointment coordination	Customer
Note: Scrum roles are formally held by the Scrum Team. Patients, doctors and receptionists are stakeholders/customers, not automatically Scrum accountabilities. The mapping above identifies their closest relationship to the requested categories.
3. Epics and User Stories
We'll create four epics with three stories each.
Epic 1 – Booking
ID	User Story
HAB-01	As a patient, I want to view available doctors so that I can choose a suitable doctor.
HAB-02	As a patient, I want to view available appointment slots so that I can select a convenient time.
HAB-03	As a patient, I want to book an appointment so that I can consult a doctor.
Epic 2 – Rescheduling and Cancellation
ID	User Story
HAB-04	As a patient, I want to view my existing appointments so that I can manage my bookings.
HAB-05	As a patient, I want to reschedule an appointment so that I can choose another suitable time.
HAB-06	As a patient, I want to cancel an appointment so that I can release an unused time slot.
Epic 3 – Reminders
ID	User Story
HAB-07	As a patient, I want to receive appointment confirmation so that I know my booking is successful.
HAB-08	As a patient, I want to receive appointment reminders so that I do not forget my scheduled consultation.
HAB-09	As a patient, I want to receive appointment change notifications so that I remain informed about updates.
Epic 4 – Doctor Schedule Management
ID	User Story
HAB-10	As a doctor, I want to view my daily appointments so that I can prepare for consultations.
HAB-11	As a doctor, I want to update my availability so that patients can book appropriate time slots.
HAB-12	As a doctor, I want to block unavailable time slots so that patients cannot book appointments during those periods.
4. INVEST Analysis
ID	Independent	Negotiable	Valuable	Estimable	Small	Testable
HAB-01	✓	✓	✓	✓	✓	✓
HAB-02	✓	✓	✓	✓	✓	✓
HAB-03	⚠	✓	✓	⚠	⚠	✓
HAB-04	✓	✓	✓	✓	✓	✓
HAB-05	✓	✓	✓	✓	✓	✓
HAB-06	✓	✓	✓	✓	✓	✓
HAB-07	✓	✓	✓	✓	✓	✓
HAB-08	✓	✓	✓	✓	✓	✓
HAB-09	✓	✓	✓	✓	✓	✓
HAB-10	✓	✓	✓	✓	✓	✓
HAB-11	✓	✓	✓	✓	✓	✓
HAB-12	✓	✓	✓	✓	✓	✓
Stories requiring refinement
HAB-03 – Book an Appointment

Original:

As a patient, I want to book an appointment so that I can consult a doctor.

This may combine doctor selection, slot selection, patient details and booking confirmation.

Vertical split:
1. As a patient, I want to select an available doctor so that I can choose whom to consult.
2. As a patient, I want to select an available appointment slot so that I can choose a convenient consultation time.
3. As a patient, I want to confirm my appointment so that my selected time is reserved.
HAB-05 – Reschedule an Appointment

Original:

As a patient, I want to reschedule an appointment so that I can choose another suitable time.

Improved vertical split:
1. As a patient, I want to view alternative available slots so that I can choose another appointment time.
2. As a patient, I want to confirm a new appointment slot so that my existing appointment is rescheduled.
Vertical splitting allows each story to provide a usable outcome to the customer.
5. Acceptance Criteria – Booking and Cancellation
HAB-01 – View Available Doctors
Scenario 1: Display doctors
- Given the patient opens the appointment application.
- When the patient selects a medical speciality.
- Then the application displays doctors available under that speciality.
HAB-02 – View Available Appointment Slots
Scenario 1: Display available slots
- Given the patient has selected a doctor.
- When the patient opens the doctor's appointment schedule.
- Then the application displays available appointment slots.
Scenario 2: No available slots
- Given the selected doctor has no available slots.
- When the patient views the schedule.
- Then the application displays a message indicating that no slots are available.
HAB-03 – Book an Appointment
Scenario 1: Successful booking
- Given the patient has selected an available doctor and appointment slot.
- When the patient confirms the booking with valid details.
- Then the application confirms the appointment and generates a booking reference.
Scenario 2: Slot already taken (Negative scenario)
- Given a patient has selected an appointment slot that has become unavailable because another patient booked it.
- When the patient attempts to confirm the booking.
- Then the application rejects the booking and displays a message that the selected slot is no longer available.
HAB-05 – Reschedule an Appointment
Scenario 1: Successful rescheduling
- Given the patient has an existing appointment.
- When the patient selects and confirms another available slot.
- Then the application updates the appointment with the new date and time.
HAB-06 – Cancel an Appointment
Scenario 1: Successful cancellation
- Given the patient has an active appointment.
- When the patient confirms the cancellation.
- Then the application cancels the appointment and releases the reserved slot.
Scenario 2: Cancellation of an already cancelled appointment
- Given the appointment has already been cancelled.
- When the patient attempts to cancel it again.
- Then the application displays an appropriate message indicating that the appointment is already cancelled.
6. Business Value vs Effort Prioritisation
We use business value and development effort to decide which stories should be implemented first.

Scale:
- Business Value: High, Medium, Low.
- Development Effort: High, Medium, Low.
ID	User Story	Business Value	Effort	Priority
HAB-01	View Available Doctors	High	Low	High
HAB-02	View Available Slots	High	Medium	High
HAB-03	Book Appointment	High	High	High
HAB-04	View Existing Appointments	High	Low	High
HAB-05	Reschedule Appointment	High	Medium	High
HAB-06	Cancel Appointment	High	Low	High
HAB-07	Booking Confirmation	Medium	Low	Medium
HAB-08	Appointment Reminders	Medium	Medium	Medium
HAB-09	Appointment Change Notifications	Medium	Medium	Medium
HAB-10	Doctor Daily Schedule	High	Medium	High
HAB-11	Update Doctor Availability	High	Medium	High
HAB-12	Block Unavailable Slots	High	Medium	High
Explanation:

High-value stories such as booking, viewing slots and cancellation are prioritised because they directly support the primary purpose of the application.

Reminder and notification functionality improves the experience but can follow the essential appointment workflow.
7. Planning Poker and Story Point Estimation
We use Fibonacci values: 1, 2, 3, 5, 8 and 13.
ID	User Story	Priority	Story Points
HAB-01	View Available Doctors	High	2
HAB-02	View Available Appointment Slots	High	3
HAB-03	Book an Appointment	High	8
HAB-04	View Existing Appointments	High	2
HAB-05	Reschedule an Appointment	High	5
HAB-06	Cancel an Appointment	High	3
HAB-07	Booking Confirmation	Medium	2
HAB-08	Appointment Reminders	Medium	5
HAB-09	Appointment Change Notifications	Medium	3
HAB-10	Doctor Daily Schedule	High	3
HAB-11	Update Doctor Availability	High	5
HAB-12	Block Unavailable Slots	High	3
	Total		44
Total estimated backlog
44 story points
Planning Poker Discussion
For HAB-03 – Book an Appointment:
Developer	Estimate
Developer A	5
Developer B	8
Developer C	13
Discussion:

Developer A considered only selecting and confirming a slot. Developer C considered slot availability validation, duplicate booking prevention and concurrent booking risks.

After discussion, the team agreed that the story requires 8 points.

Final estimate: 8 story points.
Difference Between Story Points and Hours
Story Points	Hours
Measure relative complexity and effort.	Measure actual time spent.
Include uncertainty and risk.	Represent time duration.
Used for backlog estimation.	Used for scheduling and time tracking.
Do not directly convert into hours.	Expressed in hours or minutes.
Example:

A story estimated at 5 points does not automatically mean five hours of work. Two stories with the same points may require different amounts of actual time.
8. Definition of Ready (DoR)
A story is ready for Sprint Planning when:
- [ ] User story is clearly written.
- [ ] Business value is identified.
- [ ] Acceptance criteria are documented.
- [ ] Dependencies are identified.
- [ ] Story is estimated.
- [ ] Required designs and information are available.
9. Definition of Done (DoD)
A story is considered done when:
- [ ] All required functionality is implemented.
- [ ] Acceptance criteria are satisfied.
- [ ] Unit and functional tests pass.
- [ ] Code review is completed.
- [ ] No critical or high-severity defects remain open.
- [ ] Documentation is updated and the feature is integrated.
10. Jira Project Configuration
Project Name: Hospital Appointment Booking

Project Key: HOSPITAL

Project Type: Scrum

Create four Epics:
1. Booking
2. Rescheduling and Cancellation
3. Reminders
4. Doctor Schedule Management
Configure story states:
Status	Purpose
To Do	Work not started
In Progress	Development underway
In Review	Work under review
Done	Work completed according to DoD
Publish the 12 user stories under their respective Epics and record the DoR and DoD checklists.
11. Final Deliverables Checklist
- [x] Product vision statement.
- [x] Stakeholder identification and mapping.
- [x] Four Epics.
- [x] Twelve user stories.
- [x] INVEST review.
- [x] Improved stories with vertical splitting.
- [x] Booking and cancellation acceptance criteria.
- [x] Slot already taken negative scenario.
- [x] Business value versus effort prioritisation.
- [x] Fibonacci story-point estimation.
- [x] Planning Poker discussion.
- [x] Difference between story points and hours.
- [x] DoR checklist with six items.
- [x] DoD checklist with six items.
- [x] Jira configuration requirements.
Source basis: Hexaware Day 3 assignment, Set 3, page 3. Day_03_Agile_and_Scrum (1).docx


