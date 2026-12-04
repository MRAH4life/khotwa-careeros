# Product reference study — Teal

**Reviewed:** 3 December 2026. This is an analysis of public product documentation and current public pricing, not source-code reverse engineering or a claim about private revenue.

## Observable product pattern

Teal organizes work around a saved role/application, then guides the user through stages such as Bookmarked, Applying, Applied, Interviewing, Negotiating, Accepted, and Closed. Its public documentation describes stage-specific checklists and guidance, saved job descriptions, notes, reminders, contacts, and the resume version used for each role. The tracker is described as the central place for the job-search pipeline.

The product also connects job descriptions to resume matching and analysis. The user can select a role already in the tracker, search for a role, or paste a description; matching surfaces keywords and helps the candidate compare them with resume content.

Teal publicly offers a free entry tier with unlimited resumes and job tracking, while premium features include broader keyword matching and additional AI credits. Current public pricing lists paid weekly/monthly/quarterly options. This is a product packaging signal, not evidence that the same price or subscription model will work in Morocco.

## What CareerOS should adapt

1. Treat each job as a workspace, not as a one-off generated document.
2. Keep the role description, candidate evidence, draft materials, next action, and outcome together.
3. Change guidance based on the job's current stage.
4. Let users keep a pipeline and follow-up dates so work does not disappear into email and browser tabs.
5. Provide a free first-use experience and charge for a bounded outcome, then test whether a one-time 99 MAD kit is more suitable than a recurring subscription.

## What CareerOS should do differently

- Build for graduates with limited experience: projects, coursework, volunteering, and transferable evidence count when truthful.
- Localize the workflow for Morocco and Arabic/French/English. Treat work authorization and relocation as explicit, uncertain fields that need verification.
- Keep candidate evidence and stage-specific next steps central; avoid treating a keyword score as a hiring prediction.
- Maintain the interview practice already prototyped. Teal's current FAQ says Interview Practice is no longer available to new users, so it is not a stable feature to copy.
- Make local-only storage and external sharing clear. CareerOS will not contact employers automatically.

## First clean-room implementation for Khotwa

- Add a local application tracker with stages: Saved, Preparing, Applied, Interviewing, Offer, Accepted, and Closed.
- Per application, store role, employer, optional official posting URL, status, follow-up date, and notes.
- Show one stage-specific next-step checklist and let the candidate update status manually.
- Store tracker entries only in the current browser's local storage; provide no account sync or external transmission in this prototype.
- Reuse the standardized candidate profile to prefill truthful application materials.

This implementation is inspired by public workflow patterns and uses Khotwa's own structure, wording, design, and data model.

## Sources

- Teal Job Tracker guidance by stage: https://help.tealhq.com/en/articles/9530119-job-tracker-guidance
- Teal tracker tools (notes, resume attachments, contacts, templates, checklists): https://help.tealhq.com/en/articles/9525013-leveraging-your-job-tracker-tools
- Teal Job Matcher inputs and keyword behavior: https://help.tealhq.com/en/articles/12060992-using-the-job-matcher
- Teal free-tier and premium feature comparison: https://help.tealhq.com/en/articles/9535168-is-there-a-teal-free-trial
- Teal current pricing: https://www.tealhq.com/pricing
- Teal interview-practice FAQ note: https://help.tealhq.com/en/articles/9592114-frequently-asked-questions-faq
