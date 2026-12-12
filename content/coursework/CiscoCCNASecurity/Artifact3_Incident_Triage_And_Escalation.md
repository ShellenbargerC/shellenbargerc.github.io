# Portfolio Artifact 3 — Incident Triage and Escalation Playbook

**Cameron Shellenbarger**  
**Course:** Cisco CCNA Security, Fall 2026  
**Knowledge area:** Organizational Security  
**Skills:** Alert triage, evidence handling, prioritization and shift handoff  
**Crosscutting concepts:** Risk and Adversarial Thinking

## When I would use this

This playbook is for an analyst who gets an alert and needs to decide whether to keep investigating, pass it to a senior analyst, or close it. In my first playbook I looked at failed sign-ins and checked whether a successful one followed. This picks up where that procedure left off. If a sign-in failed at 14:06 and succeeded at 14:08, I know the order of the attempts. I still need to find out whether the person who uses the account recognizes the second one.

The procedure covers the first review through the point where another analyst accepts the handoff or someone with the authority to close the case approves closure. Before starting, I would check who is on call and who can authorize changes to the affected service.

## Triage steps

| Step | What I start with | What I do | What I record in the private ticket | Owner |
| --- | --- | --- | --- | --- |
| 1. Open the alert | Alert and shift queue | Identify the service, assign the ticket and check whether harm might still be happening. If a critical service is at immediate risk, notify the on-call lead now. | Case ID, alert source, service, time zone, owner and who was notified | Triage analyst |
| 2. Check the original event | Alert time and source log | Open the event behind the alert. Check its result field, then check whether the log covers the whole window. | Event reference, field and value, start and end times, and any gap | Triage analyst |
| 3. Check another explanation | Event timeline and an independent source | For a disputed sign-in, contact the account owner through a known channel. For a service change, check the approved change ticket. | What the second source confirms and what it leaves open | Triage analyst with the account or service owner |
| 4. Assess the impact | Verified activity and the permissions involved | Check what the account or system can change, who else could be affected and whether waiting could make things worse. | Affected service, possible impact, urgency and reason | Triage analyst |
| 5. Decide where the case goes | Findings from steps 1–4 | Use the decision table below. If I escalate, I send the handoff through the on-call channel and ask the receiving analyst to acknowledge it. | Decision, recipient, time and next check | Triage analyst until the receiving analyst accepts |
| 6. Follow up | Acknowledgment, approval or new evidence | Check whether the agreed action happened and what the result was. Reopen a closed ticket if new evidence changes the explanation. | Who approved the action, who performed it, the result and who owns the next update | Receiving analyst or assigned case owner |

## Investigate, escalate or close

| Decision | When I would choose it | What happens next |
| --- | --- | --- |
| Investigate | More than one explanation fits and there’s a specific check that could tell them apart. | Review the records I’m authorized to see. Give the next check an owner and a due time. If waiting creates a serious risk, tell the lead what is still missing. |
| Escalate | The account owner disputes a successful sign-in, the activity could affect a critical service, or there are signs the harm is continuing. | Notify the senior analyst or on-call lead. I can recommend resetting an account or isolating a system. The person designated in the response plan must approve that change. |
| Close | An independent source confirms the activity was expected, the explanation fits the events, and the logs cover the relevant window. | Record which evidence supports closure. If my role has closure authority, close the ticket. Otherwise, send it to the lead and keep it open until approval. |

## Handoff template

- **Case ID and current owner:**
- **Receiving analyst and time they acknowledged it:**
- **Decision needed and why it matters now:**
- **What happened, time window and time zone:**
- **Evidence references and what each one shows:**
- **Another possible explanation and what is still unknown:**
- **Action recommended, who can approve it and approval status:**
- **Action actually taken, by whom, when and with what result:**
- **Next check, owner and due time:**

## Invented practice example

A fictional scheduling service recorded a failed sign-in at 14:06 UTC and a successful sign-in for the same account at 14:08 (P1). At 14:13, the triage analyst called the staff member using the number in the internal directory. The staff member remembered trying to sign in at 14:06 but said they stopped after the failure (P2).

A typing mistake could explain the first event. What would make me escalate is that the staff member doesn’t recognize the successful sign-in and the account can edit a shared schedule. I’d want the next analyst to check what that session did before anyone concludes the schedule was changed.

**Example shift note**

> Escalated to the on-duty senior analyst at 14:15 UTC. P1 shows the successful sign-in at 14:08. In P2, the staff member said they stopped trying at 14:06. We don’t know who used the later session or whether it changed anything. The senior analyst accepted the ticket at 14:17 and will request the scheduling audit trail by 14:30. I recommended reviewing the active session. No one approved or performed a reset or session revocation in this exercise.

## Week 8 handoff verification method

Before I pass a simulation note to the next analyst, I would make two checks.

1. Pick one factual claim and trace it back to the assigned record. If the note says a sign-in succeeded, identify the event, time and result field that show it.
2. Pick one action in the note and check its status. If the case owner recommended a reset, look for approval and a record that someone performed it. If all I can find is the recommendation, that’s how I would describe it.

I would correct the wording before approving the handoff. The original records and screenshots stay private in Blackboard.

## Limitations and reflection

An alert window can end before the event that explains it. A search can also come back empty because the sensor stopped reporting. Before I use an empty result to close anything, I would check when the source last reported and whether it covered the time I searched.

In Artifact 1, filtering for failed sign-ins helped me count the failures. Taking the filter off showed me what happened afterward. The question I’d add now is **who recognizes the successful attempt?** That answer is what moved the practice example from a log review to a handoff. It also gave the next analyst a specific place to start: the scheduling audit trail after 14:08 UTC.

## Related portfolio work

- [System Security — Data-to-Decision Playbook](../System%20Security/Artifact1.md)
- [Connection Security — Protocol Evidence and Diagnostic Playbook (review draft)](../Connection%20Security/Protocol-Evidence-and-Diagnostics-Review.md)

## Guidance

NIST SP 800-61 Rev. 3 covers validating incident reports, prioritizing them and escalating when needed in RS.MA-02 through RS.MA-04. I used those three decisions when building the table above. [NIST Incident Response Recommendations and Considerations](https://csrc.nist.gov/pubs/sp/800/61/r3/final)