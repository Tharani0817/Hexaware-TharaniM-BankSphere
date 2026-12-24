
# DAY 04 – SET 03
# E-LEARNING PLATFORM – SCOPE CHANGE HANDLING

**Hexaware Python Track | Doing Scrum – Sprint Simulation**

---

## 1. BUSINESS SCENARIO

An e-learning company's development team is working on a 10-day Sprint.

On Day 6, the Product Owner requests a new feature called Certificate Download for an upcoming product launch.

The team must evaluate the new requirement, understand its impact on the Sprint, protect the Sprint Goal and manage partially completed work.

### Project Information

| Parameter | Details |
|---|---|
| Application | E-Learning Platform |
| Sprint Duration | 10 Working Days |
| Current Sprint Day | Day 6 |
| Team Velocity | 30 Story Points |
| New Requirement | Certificate Download |
| Change Type | Mid-Sprint Scope Change |

---

## 2. TASK 1 – SPRINT PLANNING USING BACKLOG AND VELOCITY

### 2.1 Understanding Velocity

Velocity represents the number of Story Points completed by a Scrum team during a Sprint.

Given Velocity = 30 Story Points.

The team should plan approximately 30 Story Points, considering capacity and other relevant factors.

### 2.2 Illustrative Product Backlog

The uploaded assignment does not include the supplied backlog table. The following is an illustrative backlog created for the simulation.

| ID | User Story | Story Points | Priority |
|---|---|---:|---|
| EL-01 | Register Student Account | 3 | Must Have |
| EL-02 | Browse Available Courses | 5 | Must Have |
| EL-03 | Enrol in a Course | 5 | Must Have |
| EL-04 | Access Learning Materials | 5 | Must Have |
| EL-05 | Track Learning Progress | 3 | Must Have |
| EL-06 | Complete Course Assessment | 5 | Must Have |
| EL-07 | Download Course Certificate | 5 | Should Have |
| EL-08 | Submit Course Feedback | 3 | Could Have |
| EL-09 | View Course Recommendations | 2 | Could Have |

### 2.3 Selected Sprint Backlog

The team selects stories totalling 30 points.

| ID | Selected Story | Story Points |
|---|---|---:|
| EL-01 | Register Student Account | 3 |
| EL-02 | Browse Available Courses | 5 |
| EL-03 | Enrol in a Course | 5 |
| EL-04 | Access Learning Materials | 5 |
| EL-05 | Track Learning Progress | 3 |
| EL-06 | Complete Course Assessment | 5 |
| EL-08 | Submit Course Feedback | 3 |
| | **Total** | **29** |

The selected backlog totals 29 points, which is within the team's velocity of 30 points.

### 2.4 Sprint Goal

**Sprint Goal:**

Enable students to register, discover courses, enrol in learning programmes, access learning materials, monitor progress and complete course assessments during the Sprint.

### 2.5 Sprint Success Criteria

- [ ] Students can register successfully.
- [ ] Students can browse available courses.
- [ ] Students can enrol in courses.
- [ ] Students can access learning materials.
- [ ] Students can track their learning progress.
- [ ] Students can complete course assessments.
- [ ] Students can submit course feedback.

---

## 3. TASK 2 – IMPACT OF THE NEW SCOPE REQUEST

On Day 6, the Product Owner requests a Certificate Download feature for an upcoming launch.

### 3.1 New User Story

**Story ID:** EL-07

**Summary:** Download Course Certificate

**User Story:**

As a student, I want to download my course completion certificate so that I can save and share proof of successfully completing the course.

**Illustrative Estimate:** 5 Story Points.

### 3.2 Impact Analysis

| Area | Impact |
|---|---|
| Sprint Scope | New functionality requested. |
| Development Effort | Additional development and testing required. |
| Existing Sprint Goal | Must remain the primary focus. |
| Testing | Certificate generation and download require validation. |
| Team Capacity | Additional work may exceed available capacity. |
| Product Backlog | New story must be prioritised. |

### 3.3 What Can Be Swapped Out?

If the new certificate feature is essential for the launch and the team has enough capacity to deliver it, the Product Owner and Developers may negotiate replacing an equivalent amount of lower-priority Sprint work.

For example:

| Story | Points | Decision |
|---|---:|---|
| Submit Course Feedback | 3 | Consider removing from current Sprint. |
| View Course Recommendations | 2 | Keep in future backlog. |
| Download Course Certificate | 5 | Consider adding after discussion. |

The 3-point feedback story alone does not fully offset the 5-point certificate story. The team must assess the remaining effort and dependencies before agreeing to a change.

### 3.4 What Must Wait?

- Non-essential course recommendation enhancements.
- Additional feedback improvements.
- Other optional interface enhancements.

These can remain in the Product Backlog for future prioritisation.

### 3.5 How to Protect the Sprint Goal

1. Review the business value of the certificate feature.
2. Discuss the impact with Developers.
3. Check available capacity and remaining Sprint work.
4. Identify lower-priority work that may be exchanged.
5. Ensure the original Sprint Goal remains achievable.
6. Negotiate any changes with the Product Owner.
7. If the Sprint Goal becomes obsolete, the Product Owner may cancel the Sprint.

**Final Decision:**

Add the Certificate Download story to the Product Backlog with high business priority.

If the team and Product Owner agree that it can be delivered without endangering the Sprint Goal, they may negotiate an appropriate scope adjustment.

Otherwise, schedule it for the next Sprint.

---

## 4. TASK 3 – BLOCKED DEVELOPER AND SCRUM MASTER FOLLOW-UP

### 4.1 Blocked Developer Scenario

A Developer is implementing the course certificate functionality but cannot proceed because the required API contract is missing.

An API contract defines how systems communicate, including request fields, response fields, endpoints and expected error handling.

### 4.2 Developer's Daily Stand-up Update

| Category | Update |
|---|---|
| Yesterday | Completed the certificate download interface design and started integration preparation. |
| Today | Continue certificate generation logic and review available API documentation. |
| Impediment | The certificate-generation API contract has not been provided by the backend team. |

### 4.3 Impediment Log

| Field | Details |
|---|---|
| Impediment ID | IMP-EL-01 |
| Description | Missing certificate-generation API contract. |
| Impact | Developer cannot complete backend integration. |
| Owner | Scrum Master |
| Technical Contact | Backend API Team |
| Escalation Path | Scrum Master → Backend Lead → Project Manager |
| Expected Resolution | API contract provided and reviewed. |
| Status | Open |

### 4.4 Scrum Master's Follow-up Actions

1. Record the missing API contract as an impediment.
2. Contact the backend development team.
3. Request the API specification and expected response structure.
4. Escalate the delay to the backend lead if necessary.
5. Arrange a technical discussion between Developers.
6. Help the blocked Developer continue with independent tasks.
7. Follow up until the API contract is available.
8. Update the impediment status for the team.

### 4.5 Alternative Work During the Blocker

The Developer can:

- Complete frontend interface implementation.
- Prepare request and response data models.
- Write unit tests using mock API responses.
- Review certificate-generation requirements.
- Prepare error-handling logic.

Mock responses help development continue but do not replace actual integration testing.

---

## 5. TASK 4 – SPRINT VELOCITY CALCULATION

### 5.1 Understanding Velocity

Velocity is the total Story Points of completed Product Backlog Items during a Sprint.

Important rule:

**Only fully completed stories that satisfy the Definition of Done count towards Sprint Velocity.**

A story that is 80% complete cannot contribute 80% of its Story Points to velocity.

### 5.2 Illustrative Completed-Points Table

The uploaded assignment refers to a completed-points table, but its numerical values are not included.

The following is an illustrative dataset.

| Story ID | Story Points | Completion Status | Points Counted |
|---|---:|---|---:|
| EL-01 | 3 | 100% Done | 3 |
| EL-02 | 5 | 100% Done | 5 |
| EL-03 | 5 | 100% Done | 5 |
| EL-04 | 5 | 80% Complete | 0 |
| EL-05 | 3 | 100% Done | 3 |
| EL-06 | 5 | 100% Done | 5 |
| | **Total** | | **21** |

### 5.3 Velocity Calculation

Velocity = Total Story Points of Fully Completed Stories

Velocity = 3 + 5 + 5 + 0 + 3 + 5

**Sprint Velocity = 21 Story Points**

### 5.4 How Is Partially Completed Work Counted?

Consider EL-04:

- Total Story Points = 5.
- Completion Status = 80%.
- Work remaining = 20%.

Even though the Developer completed 80% of the implementation, the story has not satisfied all Definition of Done requirements.

Therefore:

Points Counted = 0.

The remaining work stays in the Product Backlog and can be re-estimated or refined if necessary.

### 5.5 Velocity Summary

| Metric | Value |
|---|---:|
| Planned Velocity Reference | 30 Points |
| Fully Completed Story Points | 21 Points |
| Partially Completed Story | 5 Points |
| Actual Sprint Velocity | 21 Points |
| Difference from Planned Reference | 9 Points |

### 5.6 Interpretation

The team completed 21 Story Points out of its 30-point planning reference.

One 5-point story remained 80% complete but did not satisfy the Definition of Done.

This demonstrates why Scrum teams count only completed stories when calculating velocity.

---

## 6. TASK 5 – SPRINT RETROSPECTIVE

The Sprint Retrospective helps the team inspect its working process and identify improvements.

For this case study, the team uses the Start-Stop-Continue technique.

### 6.1 Start

Activities the team should begin.

- Start validating API dependencies before Sprint Planning.
- Start documenting integration contracts earlier.
- Start reviewing new business requests for capacity impact.

### 6.2 Stop

Activities the team should discontinue.

- Stop starting development without clear API requirements.
- Stop accepting additional Sprint work without assessing its impact.
- Stop delaying communication about blockers.

### 6.3 Continue

Activities the team should maintain.

- Continue conducting regular Daily Scrums.
- Continue collaborating across development teams.
- Continue reviewing Sprint progress.
- Continue maintaining clear Product Backlog priorities.

### 6.4 Start-Stop-Continue Table

| Start | Stop | Continue |
|---|---|---|
| Validate dependencies early. | Starting work with unclear API contracts. | Daily team communication. |
| Review capacity before scope changes. | Accepting unplanned work without discussion. | Collaborative problem-solving. |
| Track blockers regularly. | Delaying escalation. | Regular Sprint Reviews. |

### 6.5 Three SMART Action Items

SMART means Specific, Measurable, Achievable, Relevant and Time-bound.

| ID | Action Item | Owner | Deadline | Success Measurement |
|---|---|---|---|---|
| A01 | Document and review API contracts before development begins. | Backend Lead | Before next Sprint | All selected integration stories have approved API contracts. |
| A02 | Review new requests against Sprint capacity before accepting scope changes. | Product Owner | Before next Sprint Planning | Every proposed change has documented impact assessment. |
| A03 | Record and review impediments during every Daily Scrum. | Scrum Master | Every working day | All identified blockers have owners and follow-up actions. |

### 6.6 Retrospective Outcome

The team identified missing API documentation and unplanned scope changes as major improvement areas.

The three SMART actions aim to improve technical preparation, scope management and impediment resolution in future Sprints.

---

## 7. TASK 6 – HOW AUTOMATION SUPPORTS DEFINITION OF DONE

Automation helps ensure that software quality checks are performed consistently before a feature is considered complete.

### 7.1 Automation Components

| Automation | Purpose | DoD Contribution |
|---|---|---|
| Unit Tests | Verify individual functions and components. | Ensures required functionality works correctly. |
| Linting | Detects coding-style and quality issues. | Maintains coding standards. |
| Build Pipeline | Automates build and test execution. | Ensures the application builds and passes automated checks. |
| Code Review | Checks code quality and maintainability. | Ensures changes are reviewed and approved. |
| Integration Tests | Verify interactions between components. | Helps identify integration defects. |

### 7.2 Automated Pipeline

```text
Developer Commits Code
        |
        v
     BUILD
        |
        v
   UNIT TESTS
        |
        v
     LINTING
        |
        v
 INTEGRATION TESTS
        |
        v
   CODE REVIEW
        |
        v
      MERGE
        |
        v
  APPROVED INCREMENT
```

### 7.3 How Automation Improves Quality

**Unit Testing**

- Identifies errors in individual components.
- Helps prevent regressions.
- Provides quick feedback to Developers.

**Linting**

- Identifies coding-style violations.
- Improves consistency.
- Helps maintain readable code.

**Build Pipeline**

- Automates repetitive quality checks.
- Ensures code can be built successfully.
- Provides consistent validation before integration.

### 7.4 Definition of Done Checklist

- [ ] Required functionality is implemented.
- [ ] All acceptance criteria are satisfied.
- [ ] Unit tests pass.
- [ ] Linting checks pass.
- [ ] Integration tests pass.
- [ ] Code review is completed.
- [ ] Changes are successfully merged.
- [ ] Documentation is updated.

### 7.5 Conclusion

Automation supports the Definition of Done by providing consistent and repeatable validation.

It reduces manual errors, detects defects early, improves code quality and helps the team deliver reliable product increments.

Automation does not replace Developer responsibility, testing judgement or code review.

---

## 8. FINAL DELIVERABLES CHECKLIST

- [x] Sprint planned using 30-point velocity reference.
- [x] Sprint Goal documented.
- [x] Illustrative Product Backlog prepared.
- [x] Mid-Sprint Certificate Download request analysed.
- [x] Scope change impact documented.
- [x] Work that can be swapped or postponed identified.
- [x] Sprint Goal protection explained.
- [x] Blocked Developer stand-up statement prepared.
- [x] Scrum Master follow-up actions documented.
- [x] Sprint velocity calculated.
- [x] Partially completed story counted correctly as zero points.
- [x] Start-Stop-Continue retrospective prepared.
- [x] Three SMART action items created.
- [x] Automation and Definition of Done relationship explained.

---

## 9. CONCLUSION

The E-Learning Platform simulation demonstrates how Scrum teams handle changing requirements and technical impediments during a Sprint.

The team uses velocity to plan its work, evaluates new requests based on business value and protects the Sprint Goal through collaborative scope management.

The velocity calculation demonstrates that partially completed stories do not count towards completed Sprint velocity.

The Start-Stop-Continue retrospective and SMART action items support continuous improvement, while automation helps maintain the Definition of Done and overall software quality.

