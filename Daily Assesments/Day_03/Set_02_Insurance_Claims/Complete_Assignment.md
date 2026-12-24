1. Product Vision
Product Name: Insurance Claims Portal

Product Vision Statement:

To develop a secure, user-friendly self-service insurance claims portal that enables customers to register claims, upload supporting documents, monitor claim progress and receive settlement notifications. The portal aims to reduce manual processing, improve transparency, accelerate claim handling and enhance customer satisfaction.
2. Waterfall vs Agile Comparison
Aspect	Waterfall	Agile
Approach	Sequential development	Iterative development
Requirements	Fixed initially	Can evolve
Customer feedback	Mainly at milestones	Continuous
Testing	Often later phases	Throughout development
Delivery	Usually one major release	Incremental releases
Changes	Difficult and costly	Easier to accommodate
Why Agile suits this programme:

Agile is suitable because insurance requirements, regulatory expectations and customer feedback can change during development. The team can deliver claim registration, document upload, tracking and notifications incrementally. Regular reviews help identify usability and validation issues early. Continuous testing also improves reliability and security. Therefore, Agile provides flexibility, faster feedback and continuous value delivery.
3. Epics and User Stories
We need four epics and 12–14 user stories. We'll create 12 stories, with three under each epic.
Epic 1 – Claim Registration
ID	User Story
IC-01	As a policyholder, I want to log in securely so that I can access my insurance account.
IC-02	As a policyholder, I want to submit a claim with incident details so that I can initiate the claim process.
IC-03	As a policyholder, I want to receive a claim reference number after submission so that I can identify and track my claim.
Epic 2 – Document Upload
ID	User Story
IC-04	As a policyholder, I want to upload supporting documents so that I can provide evidence for my insurance claim.
IC-05	As a policyholder, I want to preview uploaded documents so that I can verify them before submission.
IC-06	As a policyholder, I want to replace an incorrect document so that I can provide the correct supporting evidence.
Epic 3 – Claim Tracking
ID	User Story
IC-07	As a policyholder, I want to view my claim status so that I can understand its current progress.
IC-08	As a policyholder, I want to view the claim assessment details so that I can understand the review outcome.
IC-09	As a policyholder, I want to view the settlement decision so that I know whether my claim has been approved or rejected.
Epic 4 – Settlement Notifications
ID	User Story
IC-10	As a policyholder, I want to receive claim submission confirmation so that I know my claim was registered successfully.
IC-11	As a policyholder, I want to receive notifications when my claim status changes so that I remain informed.
IC-12	As a policyholder, I want to receive settlement notifications so that I know the final payment or rejection decision.
4. INVEST Analysis
INVEST evaluates whether stories are Independent, Negotiable, Valuable, Estimable, Small and Testable.
ID	Independent	Negotiable	Valuable	Estimable	Small	Testable
IC-01	✓	✓	✓	✓	✓	✓
IC-02	✓	✓	✓	✓	⚠	✓
IC-03	✓	✓	✓	✓	✓	✓
IC-04	✓	✓	✓	✓	✓	✓
IC-05	✓	✓	✓	✓	✓	✓
IC-06	✓	✓	✓	✓	✓	✓
IC-07	✓	✓	✓	✓	✓	✓
IC-08	✓	✓	✓	✓	⚠	✓
IC-09	✓	✓	✓	✓	✓	✓
IC-10	✓	✓	✓	✓	✓	✓
IC-11	✓	✓	✓	✓	✓	✓
IC-12	✓	✓	✓	✓	✓	✓
Stories requiring refinement
IC-02 – Submit a Claim

Original story:

As a policyholder, I want to submit a claim with incident details so that I can initiate the claim process.

This may become too large if it includes multiple incident types, policy validation, document submission and claim registration.

Vertical split:
1. As a policyholder, I want to enter incident details so that the insurer understands the reported incident.
2. As a policyholder, I want to submit my claim details so that my claim is registered for processing.
IC-08 – View Claim Assessment Details

Original story:

As a policyholder, I want to view the claim assessment details so that I can understand the review outcome.

Improved vertical split:
1. As a policyholder, I want to view the assessment status so that I know whether my claim is under review or completed.
2. As a policyholder, I want to view the assessment remarks so that I understand the assessor's findings.
Why vertical splitting?

Vertical splitting delivers a usable piece of functionality to the customer rather than dividing work into frontend, backend and database tasks.
5. Acceptance Criteria – Claim Registration
IC-01: Secure Customer Login
Scenario 1 – Successful login
- Given the customer has a registered account.
- When the customer enters valid login credentials.
- Then the portal authenticates the customer and displays the account dashboard.
Scenario 2 – Invalid login
- Given the customer is on the login page.
- When the customer enters incorrect credentials.
- Then the portal displays an appropriate authentication error and does not grant access.
IC-02: Enter and Submit Claim Details
Scenario 1 – Valid claim details
- Given the customer is authenticated.
- When the customer enters valid policy and incident details and submits the claim.
- Then the portal accepts the claim details for registration.
Scenario 2 – Validation failure
- Given the customer is filling in the claim registration form.
- When the customer submits the form with mandatory fields missing or invalid policy details.
- Then the portal rejects the submission and displays appropriate validation messages beside the relevant fields.
IC-03: Receive Claim Reference Number
Scenario 1 – Claim successfully registered
- Given the claim details have passed validation.
- When the portal successfully registers the claim.
- Then the portal generates and displays a unique claim reference number.
Scenario 2 – Registration failure
- Given the customer has submitted claim details.
- When the claim registration process fails.
- Then the portal displays an error message and does not display a false confirmation.
6. MoSCoW Prioritisation and Fibonacci Estimation
Estimation scale: 1, 2, 3, 5, 8, 13.
ID	User Story	Priority	Points
IC-01	Secure Customer Login	Must	3
IC-02	Submit Claim Details	Must	8
IC-03	Generate Claim Reference	Must	3
IC-04	Upload Supporting Documents	Must	5
IC-05	Preview Uploaded Documents	Should	3
IC-06	Replace Incorrect Document	Should	3
IC-07	View Claim Status	Must	5
IC-08	View Assessment Details	Should	5
IC-09	View Settlement Decision	Must	3
IC-10	Claim Submission Confirmation	Must	2
IC-11	Claim Status Notifications	Should	5
IC-12	Settlement Notifications	Should	3
	Total		48
Reference Story: IC-03 – Generate Claim Reference Number (3 points).

Reason: It represents a relatively straightforward, clearly defined functionality and provides a baseline for comparing other stories.
Planning Poker – Outlier Discussion
For IC-02, Submit Claim Details:
Developer	Estimate
Developer A	5
Developer B	8
Developer C	13
Discussion: Developer C considered policy validation, incident information and multiple claim scenarios. Developer A considered only basic form submission. After discussing the full business requirements, the team agreed on 8 story points.

Final agreed estimate: 8 points.

The team uses discussion and consensus rather than automatically calculating an average.
7. Jira Workflow
Create a Scrum project named Insurance Claims Portal.

Project key: INSURE

Create these four Epics:
1. Claim Registration
2. Document Upload
3. Claim Tracking
4. Settlement Notifications
Configure the following story workflow:
To Do
Waiting for development

In Progress
Development started

In Review
Review and testing

Done
Acceptance criteria and DoD satisfied


Attach the team's Definition of Done checklist to the project.
8. Scrum Roles, Events and Artifacts – One-page Note
Scrum Roles
Role	Responsibility
Product Owner	Prioritises the backlog and maximises product value.
Scrum Master	Facilitates Scrum and removes impediments.
Developers	Design, build, test and deliver the product increment.
Scrum Events
Event	Purpose
Sprint	Fixed-length development cycle.
Sprint Planning	Establishes the Sprint Goal and selected work.
Daily Scrum	Inspects progress and adapts the plan.
Sprint Review	Demonstrates the increment and gathers feedback.
Sprint Retrospective	Identifies improvements for the next Sprint.
Scrum Artifacts
Artifact	Purpose
Product Backlog	Ordered list of product requirements.
Sprint Backlog	Selected work and delivery plan for the Sprint.
Increment	Usable product outcome meeting the Definition of Done.
Conclusion: Scrum provides transparency, inspection and adaptation. The Scrum roles, events and artifacts help the insurance portal team deliver customer value through incremental development.
9. Deliverables Checklist
- [x] Product vision statement.
- [x] Waterfall versus Agile comparison.
- [x] Four epics.
- [x] Twelve user stories.
- [x] INVEST analysis and vertical splitting.
- [x] Given / When / Then acceptance criteria.
- [x] Validation failure scenario.
- [x] Fibonacci estimation and Planning Poker discussion.
- [x] Total backlog calculation.
- [x] Jira workflow definition.
- [x] Scrum roles, events and artifacts note.