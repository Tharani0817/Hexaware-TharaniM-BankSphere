
# DAY 04 – SET 01
# DIGITAL WALLET APPLICATION – MID-SPRINT CHANGE

**Hexaware Python Track | Doing Scrum – Sprint Simulation**

---

## 1. BUSINESS SCENARIO

A fintech development team consists of five developers working in a 10-day Sprint.

The team's previous Sprint velocities were 21, 24 and 23 Story Points.

On Day 4 of the current Sprint, the business requests a new feature called Refund-to-Wallet.

The Scrum team must evaluate the request, manage the change without compromising the Sprint Goal, update the backlog and monitor Sprint progress.

### Key Project Information

| Parameter | Details |
|---|---|
| Application | Digital Wallet |
| Team Size | 5 Developers |
| Sprint Duration | 10 Working Days |
| Previous Sprint 1 Velocity | 21 Points |
| Previous Sprint 2 Velocity | 24 Points |
| Previous Sprint 3 Velocity | 23 Points |
| New Business Request | Refund-to-Wallet |
| Change Requested | Day 4 |

---

## 2. TASK 1 – AVERAGE VELOCITY AND SPRINT PLANNING

### 2.1 Calculate Average Velocity

Velocity represents the number of Story Points completed by a Scrum team during a Sprint.

Formula:

Average Velocity = (Velocity 1 + Velocity 2 + Velocity 3) / 3

Calculation:

Average Velocity = (21 + 24 + 23) / 3

Average Velocity = 68 / 3

**Average Velocity = 22.67 Story Points**

For Sprint Planning, the team can use approximately 23 Story Points as its planning reference.

### 2.2 Supplied Backlog Representation

The uploaded assignment does not contain the actual supplied backlog. The following is an illustrative backlog created for this exercise.

| ID | User Story | Story Points | Priority |
|---|---|---:|---|
| DW-01 | Secure Customer Login | 3 | Must Have |
| DW-02 | View Wallet Balance | 2 | Must Have |
| DW-03 | Add Money to Wallet | 5 | Must Have |
| DW-04 | View Transaction History | 3 | Must Have |
| DW-05 | Transfer Money | 5 | Must Have |
| DW-06 | Download Transaction Statement | 3 | Should Have |
| DW-07 | Manage Saved Beneficiaries | 5 | Should Have |
| DW-08 | Refund-to-Wallet | 5 | New Request |

### 2.3 Selected Sprint Backlog

The team selects stories totalling approximately 23 Story Points.

| ID | Selected Story | Story Points |
|---|---|---:|
| DW-01 | Secure Customer Login | 3 |
| DW-02 | View Wallet Balance | 2 |
| DW-03 | Add Money to Wallet | 5 |
| DW-04 | View Transaction History | 3 |
| DW-05 | Transfer Money | 5 |
| DW-06 | Download Transaction Statement | 3 |
| | **Total** | **21** |

The team commits to 21 points in this illustrative plan, remaining below its historical average of 22.67 points.

### 2.4 Measurable Sprint Goal

**Sprint Goal:**

Enable registered customers to securely access their digital wallets, view wallet balances, add money, transfer funds and review transaction history, with downloadable transaction statements by the end of the 10-day Sprint.

### Sprint Goal Success Criteria

- [ ] Customers can log in securely.
- [ ] Customers can view their current wallet balance.
- [ ] Customers can add money successfully.
- [ ] Customers can transfer funds.
- [ ] Customers can view transaction history.
- [ ] Customers can download transaction statements.

---

## 3. TASK 2 – BREAK SELECTED STORIES INTO TASKS

Three selected stories are broken into development tasks with estimated working hours.

### Story DW-01 – Secure Customer Login

**Story Points:** 3

| Task ID | Development Task | Estimated Hours |
|---|---|---:|
| T01 | Design login interface | 2 |
| T02 | Implement authentication logic | 4 |
| T03 | Implement input validation | 2 |
| T04 | Perform login testing | 2 |
| | **Total** | **10 Hours** |

### Story DW-03 – Add Money to Wallet

**Story Points:** 5

| Task ID | Development Task | Estimated Hours |
|---|---|---:|
| T05 | Design add-money interface | 2 |
| T06 | Implement payment integration | 5 |
| T07 | Implement wallet balance update | 3 |
| T08 | Handle payment failures | 3 |
| T09 | Perform functional testing | 3 |
| | **Total** | **16 Hours** |

### Story DW-05 – Transfer Money

**Story Points:** 5

| Task ID | Development Task | Estimated Hours |
|---|---|---:|
| T10 | Design money transfer interface | 2 |
| T11 | Implement transfer functionality | 5 |
| T12 | Validate recipient details | 3 |
| T13 | Implement transaction confirmation | 3 |
| T14 | Perform transfer testing | 3 |
| | **Total** | **16 Hours** |

### Sprint Board Representation

| Task | Status | Assignee |
|---|---|---|
| Design login interface | Done | Developer 1 |
| Authentication logic | In Progress | Developer 2 |
| Login validation | To Do | Developer 3 |
| Add-money interface | Done | Developer 3 |
| Payment integration | In Progress | Developer 4 |
| Wallet balance update | To Do | Developer 5 |
| Transfer functionality | In Progress | Developer 2 |
| Transfer validation | To Do | Developer 4 |

**Total Estimated Task Effort: 42 Hours**

Note: Story Points represent relative effort, while task hours represent estimated working time. These are separate estimation measures.

---

## 4. TASK 3 – DAILY STAND-UP UPDATE

A Daily Scrum is a short event where Developers inspect progress towards the Sprint Goal and adapt their plan.

The following updates represent Day 3 of the Sprint.

### Developer 1 – Authentication

| Category | Update |
|---|---|
| Yesterday | Completed login interface design and basic validation. |
| Today | Integrate authentication logic and test login functionality. |
| Impediment | Waiting for confirmation of the authentication API response format. |

### Developer 2 – Money Transfer

| Category | Update |
|---|---|
| Yesterday | Completed the transfer interface and initial backend implementation. |
| Today | Implement recipient validation and transaction confirmation. |
| Impediment | Requires clarification on transaction failure handling. |

### Developer 3 – Wallet Balance

| Category | Update |
|---|---|
| Yesterday | Completed wallet balance display and started add-money interface. |
| Today | Integrate the wallet balance update functionality. |
| Impediment | Waiting for the payment integration test credentials. |

### Impediment Log

| ID | Impediment | Owner | Resolution Action |
|---|---|---|---|
| IMP-01 | Authentication API response unclear | Scrum Master | Coordinate with API team. |
| IMP-02 | Transaction failure handling unclear | Product Owner | Clarify expected business rules. |
| IMP-03 | Payment test credentials unavailable | Scrum Master | Escalate to payment integration team. |

---

## 5. TASK 4 – BACKLOG RE-PRIORITISATION AFTER NEW REQUEST

On Day 4, the business requests a Refund-to-Wallet feature.

The Scrum team must assess the request without automatically disturbing the existing Sprint commitment.

### 5.1 New Requirement

**New User Story – Refund-to-Wallet**

As a customer, I want approved refunds to be credited to my digital wallet so that I can reuse the refunded amount for future transactions.

**Estimated Story Points:** 5 (illustrative estimate).

### 5.2 Backlog Changes

| Category | Story | Action |
|---|---|---|
| Added | Refund-to-Wallet | Add to Product Backlog. |
| Retained | Secure Customer Login | Remains in Sprint. |
| Retained | View Wallet Balance | Remains in Sprint. |
| Retained | Add Money to Wallet | Remains in Sprint. |
| Retained | View Transaction History | Remains in Sprint. |
| Retained | Transfer Money | Remains in Sprint. |
| Retained | Download Transaction Statement | Remains in Sprint. |
| Removed from current Sprint | None initially | Reassess only if necessary. |

### 5.3 Who Decides?

| Role | Responsibility |
|---|---|
| Product Owner | Decides the priority and ordering of the Product Backlog. |
| Developers | Assess technical feasibility and negotiate Sprint scope with the Product Owner. |
| Scrum Master | Facilitates discussion and helps protect Scrum practices. |
| Stakeholders | Explain business needs and provide feedback. |

### 5.4 How Should the Team Handle the Request?

1. Understand the business value of the refund feature.
2. Add the new story to the Product Backlog.
3. Estimate its complexity and effort.
4. Discuss the impact with Developers.
5. If the new work is essential, the Product Owner and Developers negotiate scope without endangering the Sprint Goal.
6. If the Sprint Goal becomes obsolete, the Product Owner may cancel the Sprint.

**Decision:** Add Refund-to-Wallet to the Product Backlog and prioritise it for future Sprint Planning unless the Product Owner and Developers agree on a suitable in-Sprint scope adjustment.

---

## 6. TASK 5 – SPRINT BURNDOWN

A Sprint Burndown Chart shows the remaining work throughout a Sprint.

### 6.1 Initial Sprint Information

| Parameter | Value |
|---|---:|
| Sprint Duration | 10 Days |
| Initial Sprint Backlog | 21 Story Points |
| Total Committed Points | 21 |
| Ideal Daily Reduction | 2.1 Points |

### 6.2 Illustrative Completed-Points Table

The assignment refers to a supplied completed-points table, but it is not included in the uploaded document. The following is an illustrative dataset.

| Day | Points Completed That Day | Remaining Points |
|---|---:|---:|
| Day 0 | 0 | 21 |
| Day 1 | 2 | 19 |
| Day 2 | 3 | 16 |
| Day 3 | 2 | 14 |
| Day 4 | 2 | 12 |
| Day 5 | 3 | 9 |
| Day 6 | 2 | 7 |
| Day 7 | 3 | 4 |
| Day 8 | 2 | 2 |
| Day 9 | 1 | 1 |
| Day 10 | 1 | 0 |

### 6.3 Burndown Interpretation

- The team starts with 21 remaining Story Points.
- Work is completed incrementally throughout the Sprint.
- Progress reduces the remaining workload from 21 to 12 points by Day 4.
- The team has only one remaining point by Day 9.
- All 21 points are completed by Day 10.

### 6.4 Burndown Observations

| Observation | Interpretation |
|---|---|
| Remaining points decrease consistently | Work is progressing. |
| Remaining points stay unchanged | No completed stories were recorded. |
| Remaining points increase | Scope may have increased or estimates were adjusted. |
| Remaining points reach zero | All planned work is completed. |

**Conclusion:** The illustrative burndown indicates that the team completed the planned Sprint work by Day 10.

---

## 7. TASK 6 – SPRINT RETROSPECTIVE

A Sprint Retrospective allows the Scrum team to inspect how the Sprint went and identify improvements.

### 7.1 What Went Well?

- Team members communicated regularly.
- Core wallet functionalities progressed as planned.
- Developers collaborated to resolve technical issues.
- The team maintained visibility of Sprint progress.

### 7.2 What Needs Improvement?

- API requirements should be clarified earlier.
- Payment integration credentials should be available before development begins.
- Technical dependencies should be identified during Sprint Planning.
- Business change requests should be communicated through the Product Owner.

### 7.3 Retrospective Action Items

| ID | Improvement Action | Owner | Expected Outcome |
|---|---|---|---|
| A01 | Confirm API contracts before Sprint starts. | Developer Lead | Reduce integration blockers. |
| A02 | Arrange payment sandbox credentials before development. | Scrum Master | Avoid payment integration delays. |

### 7.4 Retrospective Summary

The team demonstrated good collaboration and made steady progress towards the Sprint Goal. However, API clarification and external payment dependencies caused delays.

The team agreed to improve dependency identification and technical preparation before future Sprints.

---

## 8. DEFINITION OF DONE MAPPED TO BUILD PIPELINE

Definition of Done ensures that completed work satisfies agreed quality standards.

The build pipeline automates and verifies several completion activities.

### 8.1 Pipeline Mapping

| Pipeline Stage | Activity | Definition of Done |
|---|---|---|
| Build | Compile application and generate build artifacts. | Application builds successfully. |
| Test | Execute unit and integration tests. | Required automated tests pass. |
| Review | Perform code review and quality checks. | Changes are reviewed and approved. |
| Merge | Merge approved code into the main branch. | Code is integrated successfully. |

### 8.2 Build Pipeline Flow

```text
Developer Pushes Code
        |
        v
     BUILD
        |
        v
      TEST
        |
        v
     REVIEW
        |
        v
      MERGE
        |
        v
  Integrated Application
```

### 8.3 How Automation Supports DoD

- Automated builds identify compilation errors.
- Unit tests identify defects early.
- Integration tests verify interactions between components.
- Code review ensures maintainability and coding standards.
- Automated pipelines reduce manual mistakes.
- Successful merging ensures reviewed changes are integrated.

### 8.4 Final Pipeline Checklist

- [ ] Build completes successfully.
- [ ] Automated tests pass.
- [ ] Code review is approved.
- [ ] No critical quality issues remain.
- [ ] Code is merged successfully.
- [ ] Documentation is updated.

---

## 9. FINAL DELIVERABLES CHECKLIST

- [x] Average velocity calculated.
- [x] Sprint backlog prepared.
- [x] Measurable Sprint Goal written.
- [x] Three stories broken into tasks.
- [x] Hour estimates provided.
- [x] Sprint board representation prepared.
- [x] Daily stand-up updates for three developers.
- [x] Impediment log prepared.
- [x] Mid-Sprint backlog change analysed.
- [x] New request and scope decision documented.
- [x] Ten-day Sprint burndown dataset prepared.
- [x] Burndown trend interpreted.
- [x] Retrospective documented.
- [x] Two action items with owners provided.
- [x] Definition of Done mapped to build pipeline.

---

## 10. CONCLUSION

The Digital Wallet Sprint Simulation demonstrates how Scrum teams manage Sprint planning, development tasks, daily communication, impediments and changing business requirements.

Velocity helps the team estimate its delivery capacity, while the Sprint Backlog and Burndown Chart provide visibility into progress.

The Retrospective encourages continuous improvement, and the automated build pipeline supports consistent Definition of Done standards.

