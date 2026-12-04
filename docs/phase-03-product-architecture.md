# Phase 03 — CareerOS product architecture

**Status:** first architecture draft; not yet customer-validated. The agent map and content quantities remain proposals until tested.

## What we are building

CareerOS is a guided career workflow around one shared, candidate-approved profile. The system turns a graduate's goals and evidence into a plan, then supports the next step: discover, prepare, communicate, rehearse, and learn from outcomes.

The product should sell a useful result, not a pile of prompts. Prompts are one delivery format; repeatable skills define how the work is done.

## Architecture

1. **Candidate Profile** — source of truth for goals, evidence, skills, languages, constraints, and preferences. Candidate facts are never inferred as facts.
2. **CareerOS Master Agent** — coordinates the work, selects the relevant specialist, maintains context, and checks outputs against the profile and user permissions.
3. **Specialist agents / skills** — bounded workflows that return structured artifacts and flag uncertainties.
4. **Personal action plan** — converts findings into ordered next steps with deadlines chosen by the candidate.
5. **Tracking and feedback** — records applications and outcomes only with the candidate's direction; updates the plan based on observed results.

## Proposed agent responsibilities

| Specialist | Owns | Does not own |
|---|---|---|
| Career Strategist | Direction, priorities, tradeoffs, action plan | Inventing candidate ambition or making binding decisions |
| Opportunity Hunter | Current vacancy and speculative-employer research | Claiming a vacancy is open without current evidence |
| CV Architect | Evidence-based CV tailoring and ATS-readable structure | Fabricating skills, metrics, duties, or credentials |
| Outreach Agent | Human, recipient-aware message drafts | Sending without explicit destination/content authorization |
| Networking Agent | Relevant people, contact route, relationship-first outreach drafts | Mass messaging or pretending a relationship exists |
| Interview Coach | Role-specific practice and answer feedback | Writing fictional experience or guaranteeing outcomes |
| Mobility Agent | Location, language, work authorization and relocation checks | Giving unverified legal/immigration conclusions |
| Performance Analyst | Funnel statistics, bottlenecks, next experiments | Treating small samples as reliable forecasts |

The Master Agent coordinates these modules. It should not duplicate all specialist logic in one giant prompt.

## Inspiration from successful career products

Public company financials and live product pricing provide useful design signals, but do not prove what Moroccan graduates will buy.

| Observed example | Public evidence | Design lesson for CareerOS | Limit of comparison |
|---|---|---|---|
| Recruit Holdings / Indeed / Glassdoor | Recruit reported FY2025 HR Technology revenue of ¥1,458.4bn and EBITDA+S of ¥549.9bn (37.7% margin). Its HR Technology marketplace reaches 60+ countries/regions. | Durable career businesses can connect repeated job-seeker activity with employer value and measurable matching outcomes. Track both the user's progress and whether the workflow helps a real application. | This is a scaled, two-sided marketplace with employer monetization, not a small paid prompt bundle. Its revenue cannot be attributed to a job-seeker subscription. |
| Teal | Free entry tier plus Teal+ at $13 weekly, $29 monthly, or $79 per 90 days on its current pricing page; paid features include job tracking, keyword matching, resume feedback, AI drafts, and interview practice. | Give value before the paywall, connect tools to one workflow, and make the upgrade difference concrete. | US-dollar subscription pricing is not a Moroccan willingness-to-pay benchmark. |
| Jobscan | Free plan includes five resume scans monthly; paid plans list $29.98/month when billed quarterly and $49.95 monthly. Paid bundle includes scans, job match, resume/cover-letter tools, tracker, and practice discounts. | A bounded free diagnostic can demonstrate value; bundle related tasks around a specific application rather than selling isolated prompts. | This is a mature subscription with a broader feature set and different market economics. |
| Kickresume | Free tier plus paid monthly/quarterly/yearly plans; the paid bundle combines resume/cover-letter builders, AI Writer, ATS checking, career map, and mobile apps. | A coherent toolkit can combine templates, AI assistance, and practical utility; keep a free route for first use. | Published prices and product claims are not evidence of Moroccan demand or profit. |

### Initial pricing implication

Keep **99 MAD one-time** as a test, not a permanent business model. It may fit a bounded first-use kit better than a recurring subscription, but optional human review should probably be separately priced if it takes meaningful staff time. Test willingness to pay and delivery effort before setting tier structure.

## Product components — proposed quantities, not commitments

| Component | Proposed count | Validation gate |
|---|---:|---|
| Master prompts | 8 | Start with one coordinator; add specialist prompts only when they reduce confusion or improve quality |
| Meta-prompts | 15 | Pilot a few high-frequency personalizations before expanding |
| Skills | 20 | Build one end-to-end skill, observe use, then decide which workflows deserve standardization |
| Templates | 50 | Begin with a small set of localized, editable templates tied to actual user tasks |
| Interview exercises | 300 | Begin with a curated starter set and test relevance, language quality, and role coverage |

These quantities are backlog hypotheses. Producing all of them before user testing would create inventory without evidence of value.

## Skill specification standard

Every skill should define:

1. Identity and boundary
2. Measurable objective
3. Required and optional inputs
4. Candidate, market, language, and timing context
5. Step-by-step method
6. Decision rules for missing, conflicting, or uncertain information
7. Verification method and source requirements
8. Structured outputs
9. Quality checklist and failure cases
10. Short realistic examples in Arabic, French, and English

Every skill applies three lenses:

- **First principles:** identify the actual outcome and minimum evidence needed.
- **Contextual:** account for candidate history, language, market, role, and constraints.
- **Situational:** adapt to the immediate state: early exploration, active application, interview, offer, rejection, or relocation.

## First build sequence

1. Standardized candidate profile schema and candidate-facing profile flow. **Schema and first form are now drafted; profile is session-only and can be downloaded as JSON.**
2. CareerOS Master Agent that reads that profile and routes work to a small number of skills.
3. First complete skill: role-to-profile fit and application plan.
4. Try with 5–10 Moroccan graduates; observe completion, usefulness, trust, language fit, and willingness to pay.
5. Expand only into workflows users repeatedly need.

## Decisions still open

- What exactly is included in the 99 MAD package?
- Does “hybrid” mean AI toolkit plus optional human review, or human support inside the base offer?
- Which three interface/output languages will be supported at launch: Arabic (Modern Standard or Darija), French, and English?
- What candidate data must persist, and what should stay session-only?
- Which user outcome defines success in the pilot: completion, application quality, interview invitations, or a combination?

## External research references

- Recruit Holdings FY2025 earnings summary: https://recruit-holdings.com/en/ir/library/upload/recruit_202603Q4_summary_en/
- Recruit Holdings company overview / marketplace reach: https://careers.recruit-holdings.com/about
- Teal pricing: https://www.tealhq.com/pricing
- Teal plan comparison: https://help.tealhq.com/en/articles/9530153-teal-vs-teal
- Jobscan plans: https://app.jobscan.co/plan
- Kickresume pricing: https://www.kickresume.com/en/pricing/
