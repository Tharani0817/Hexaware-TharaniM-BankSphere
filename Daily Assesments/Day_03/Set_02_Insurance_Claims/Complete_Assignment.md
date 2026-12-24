
# SET 02 – INSURANCE CLAIMS PORTAL

**Hexaware Python Track – Day 3: Agile and Scrum**

---

## 1. PRODUCT VISION

### Product Name
Insurance Claims Portal

### Business Scenario
An insurance company is developing a self-service portal where customers can register insurance claims, upload supporting documents, track claim progress and receive settlement notifications.

### Product Vision Statement

To develop a secure, reliable and user-friendly insurance claims portal that enables policyholders to register claims, upload supporting documents, monitor claim progress and receive settlement updates. The application aims to reduce manual processing, improve transparency, accelerate claim handling and enhance customer satisfaction.

---

## 2. WATERFALL VS AGILE COMPARISON

| Aspect | Waterfall | Agile |
|---|---|---|
| Development | Sequential phases | Iterative development |
| Requirements | Defined initially | Can evolve |
| Customer Feedback | Mainly at milestones | Continuous |
| Testing | Often performed in later phases | Throughout development |
| Delivery | Usually one major release | Incremental releases |
| Changes | Difficult to accommodate | Easier to accommodate |

### Why Agile Suits This Programme

Agile is suitable for the insurance claims portal because customer expectations, regulatory requirements and business processes may change during development.

The team can develop claim registration, document upload, tracking and notifications incrementally. Regular Sprint Reviews allow stakeholders to provide feedback, while continuous testing helps identify validation and security issues early.

Therefore, Agile supports flexibility, faster feedback, continuous improvement and incremental delivery of customer value.

---

## 3. EPICS AND USER STORIES

Four Epics are defined with twelve user stories.

### Epic 1 – Claim Registration

| ID | User Story |
|---|---|
| IC-01 | As a policyholder, I want to log in securely so that I can access my insurance account. |
| IC-02 | As a policyholder, I want to submit a claim with incident details so that I can initiate the claim process. |
| IC-03 | As a policyholder, I want to receive a claim reference number so that I can identify and track my claim. |

### Epic 2 – Document Upload

| ID | User Story |
|---|---|
| IC-04 | As a policyholder, I want to upload supporting documents so that I can provide evidence for my insurance claim. |
| IC-05 | As a policyholder, I want to preview uploaded documents so that I can verify them before submission. |
| IC-06 | As a policyholder, I want to replace an incorrect document so that I can provide the correct supporting evidence. |

### Epic 3 – Claim Tracking

| ID | User Story |
|---|---|
| IC-07 | As a policyholder, I want to view my claim status so that I can understand its current progress. |
| IC-08 | As a policyholder, I want to view claim assessment details so that I can understand the review outcome. |
| IC-09 | As a policyholder, I want to view the settlement decision so that I know whether my claim has been approved or rejected. |

### Epic 4 – Settlement Notifications

| ID | User Story |
|---|---|
| IC-10 | As a policyholder, I want to receive claim submission confirmation so that I know my claim was registered successfully. |
| IC-11 | As a policyholder, I want to receive notifications when my claim status changes so that I remain informed. |
| IC-12 | As a policyholder, I want to receive settlement notifications so that I know the final payment or rejection decision. |

---

## 4. INVEST ANALYSIS

INVEST is used to evaluate the quality of user stories.

| Principle | Meaning |
|---|---|
| I – Independent | Story can be developed independently. |
| N – Negotiable | Details can be discussed and refined. |
| V – Valuable | Provides customer or business value. |
| E – Estimable | Development effort can be estimated. |
| S – Small | Can be completed within a Sprint. |
| T – Testable | Has verifiable expected results. |

### INVEST Evaluation Table

Legend: ✓ = Satisfies the principle | ⚠ = Requires refinement

| Story ID | I | N | V | E | S | T |
|---|:---:|:---:|:---:|:---:|:---:|:---:|
| IC-01 | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ |
| IC-02 | ✓ | ✓ | ✓ | ⚠ | ⚠ | ✓ |
| IC-03 | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ |
| IC-04 | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ |
| IC-05 | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ |
| IC-06 | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ |
| IC-07 | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ |
| IC-08 | ✓ | ✓ | ✓ | ⚠ | ⚠ | ✓ |
| IC-09 | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ |
| IC-10 | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ |
| IC-11 | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ |
| IC-12 | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ |

### Stories Requiring Improvement

**IC-02 – Submit a Claim**

Original Story:

As a policyholder, I want to submit a claim with incident details so that I can initiate the claim process.

Problem: The story may combine incident entry, policy validation and claim submission.

Improved Vertical Stories:

1. As a policyholder, I want to enter incident details so that the insurer understands the reported incident.
2. As a policyholder, I want to submit my validated claim details so that my claim can be registered for processing.

**IC-08 – View Claim Assessment Details**

Original Story:

As a policyholder, I want to view claim assessment details so that I can understand the review outcome.

Problem: It combines assessment status and detailed assessment remarks.

Improved Vertical Stories:

1. As a policyholder, I want to view the assessment status so that I know whether my claim is under review or completed.
2. As a policyholder, I want to view the assessment remarks so that I understand the assessor's findings.

### Why Vertical Splitting?

Vertical splitting divides a large story into smaller customer-valued functionalities rather than separating it into frontend, backend and database tasks.

---

## 5. ACCEPTANCE CRITERIA – CLAIM REGISTRATION

Acceptance criteria are written using Given / When / Then format.

### IC-01 – Secure Customer Login

**Scenario 1: Successful Login**

- Given the customer has a registered account.
- When the customer enters valid login credentials.
- Then the portal authenticates the customer and displays the account dashboard.

**Scenario 2: Invalid Login**

- Given the customer is on the login page.
- When the customer enters incorrect credentials.
- Then the portal displays an authentication error and denies access.

### IC-02 – Submit Claim Details

**Scenario 1: Valid Claim Submission**

- Given the customer is authenticated.
- When the customer enters valid policy and incident details and submits the claim.
- Then the portal accepts the details for claim registration.

**Scenario 2: Validation Failure**

- Given the customer is filling in the claim registration form.
- When the customer submits the form with missing mandatory fields or invalid policy details.
- Then the portal rejects the submission and displays appropriate validation messages.

### IC-03 – Generate Claim Reference Number

**Scenario 1: Successful Registration**

- Given the claim details have passed validation.
- When the portal successfully registers the claim.
- Then the portal generates and displays a unique claim reference number.

**Scenario 2: Registration Failure**

- Given the customer has submitted claim details.
- When the claim registration process fails.
- Then the portal displays an error message without displaying a false registration confirmation.

---

## 6. BACKLOG PRIORITISATION AND ESTIMATION

### 6.1 MoSCoW Prioritisation

| Priority | Meaning |
|---|---|
| Must Have | Essential functionality |
| Should Have | Important functionality |
| Could Have | Optional enhancement |
| Won't Have | Excluded from the current release |

### 6.2 Fibonacci Story Points

Planning Poker values: 1, 2, 3, 5, 8, 13.

| Story ID | User Story | Priority | Story Points |
|---|---|---|---:|
| IC-01 | Secure Customer Login | Must Have | 3 |
| IC-02 | Submit Claim Details | Must Have | 8 |
| IC-03 | Generate Claim Reference | Must Have | 3 |
| IC-04 | Upload Supporting Documents | Must Have | 5 |
| IC-05 | Preview Uploaded Documents | Should Have | 3 |
| IC-06 | Replace Incorrect Document | Should Have | 3 |
| IC-07 | View Claim Status | Must Have | 5 |
| IC-08 | View Assessment Details | Should Have | 5 |
| IC-09 | View Settlement Decision | Must Have | 3 |
| IC-10 | Claim Submission Confirmation | Must Have | 2 |
| IC-11 | Claim Status Notifications | Should Have | 5 |
| IC-12 | Settlement Notifications | Should Have | 3 |
| | **TOTAL** | | **48** |

### 6.3 Reference Story Justification

**Reference Story:** IC-03 – Generate Claim Reference Number.

**Estimated Size:** 3 Story Points.

Justification:

- It has a clearly defined requirement.
- It involves relatively straightforward functionality.
- It provides a useful baseline for comparing other stories.
- Its scope is small and measurable.

### 6.4 Planning Poker Discussion

Story selected: IC-02 – Submit Claim Details.

| Developer | Initial Estimate |
|---|---:|
| Developer A | 5 |
| Developer B | 8 |
| Developer C | 13 |

Discussion:

- Developer A considered basic form submission.
- Developer B considered form submission and policy validation.
- Developer C considered additional validation and different claim scenarios.

After discussion, the team agreed on **8 Story Points**.

Final Estimate: 8 Story Points.

### 6.5 Total Backlog Size

| Metric | Value |
|---|---:|
| Total Epics | 4 |
| Total User Stories | 12 |
| Total Story Points | 48 |

---

## 7. JIRA PROJECT CONFIGURATION

| Configuration | Value |
|---|---|
| Project Name | Insurance Claims Portal |
| Project Key | INSURE |
| Project Type | Scrum |
| Board Type | Scrum Board |

### Epics to Create

1. Claim Registration
2. Document Upload
3. Claim Tracking
4. Settlement Notifications

### Story Workflow

| Status | Description |
|---|---|
| To Do | Work is waiting to start. |
| In Progress | Development is underway. |
| In Review | Work is being reviewed and tested. |
| Done | Work meets the Definition of Done. |

### Definition of Done (DoD)

- [ ] Required functionality is implemented.
- [ ] All acceptance criteria are satisfied.
- [ ] Unit and functional tests pass.
- [ ] Code review is completed.
- [ ] No critical or high-severity defects remain open.
- [ ] Documentation is updated and the feature is integrated.

---

## 8. SCRUM ROLES, EVENTS AND ARTIFACTS

### Scrum Roles

| Role | Responsibility |
|---|---|
| Product Owner | Manages and prioritises the Product Backlog. |
| Scrum Master | Facilitates Scrum and removes impediments. |
| Developers | Design, develop, test and deliver product increments. |

### Scrum Events

| Event | Purpose |
|---|---|
| Sprint | Fixed-length development cycle. |
| Sprint Planning | Defines the Sprint Goal and selected work. |
| Daily Scrum | Inspects progress and adapts the plan. |
| Sprint Review | Demonstrates the increment and gathers feedback. |
| Sprint Retrospective | Identifies improvements for future Sprints. |

### Scrum Artifacts

| Artifact | Purpose |
|---|---|
| Product Backlog | Ordered list of product requirements. |
| Sprint Backlog | Selected Sprint work and delivery plan. |
| Increment | Usable product outcome meeting the Definition of Done. |

---

## 9. CONCLUSION

The Insurance Claims Portal demonstrates how Agile and Scrum can be applied to a real-world insurance business scenario.

Using Epics, User Stories, INVEST, acceptance criteria, MoSCoW and Planning Poker helps the team organise requirements, estimate development effort and deliver customer value incrementally.

---

## 10. SUBMISSION CHECKLIST

- [x] Product vision statement.
- [x] Waterfall versus Agile comparison.
- [x] Four Epics created.
- [x] Twelve User Stories created.
- [x] INVEST analysis completed.
- [x] Oversized stories identified and vertically split.
- [x] Claim Registration acceptance criteria prepared.
- [x] Validation failure scenario included.
- [x] MoSCoW prioritisation completed.
- [x] Fibonacci estimation completed.
- [x] Planning Poker outlier discussion documented.
- [x] Total backlog calculated.
- [x] Jira workflow defined.
- [x] Scrum roles, events and artifacts documented.
- [ ] Jira board screenshot/export to be added.
