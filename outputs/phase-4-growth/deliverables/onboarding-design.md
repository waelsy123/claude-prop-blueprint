# PropVerify — Onboarding & Activation Design

**Author**: UX Designer
**Phase**: 4 — Growth & Adoption Strategy
**Version**: 1.0
**Dependencies**: Phase 1 personas (Kofi, Jessica, Marcus), Phase 2 architecture (<200KB SSG), Phase 3 legal constraints

---

## Design Principles (Onboarding-Specific)

1. **Value before walls.** The aha moment occurs before any signup prompt. Users see real rule comparison data immediately. Registration is prompted only after they've experienced core value.
2. **One flow per intent.** Three entry points, three flows. No universal funnel that compromises all three personas.
3. **Trust compounds at every step.** Each screen adds a trust signal. No screen is trust-neutral.
4. **Progressive commitment.** Anonymous browsing → optional save/bookmark → email signup → verified contributor → paid subscriber. Each step unlocked by the previous one delivering value.
5. **Emerging market first.** All flows designed for mobile on 3G. Desktop is an enhancement, not the default.

---

## 1. Onboarding Flows (Per Persona)

### 1.1 Jessica Flow: Search/Comparison Entry

**Entry point**: Google search ("best prop firms for beginners 2026," "prop firm rules compared")
**Goal**: Compare firms, shortlist favorites, choose first challenge
**Day One scope**: Rule comparison engine only (no payout data)

#### Flow Diagram

```
Google Search
    │
    ▼
Landing Page: Rule Comparison / "Find Your Firm"
(No signup required — full data visible)
    │
    ├──► Path A: Browse comparison table
    │    │
    │    ▼
    │    Filter by criteria (forex, budget, style)
    │    │
    │    ▼
    │    View 3-5 matching firms side-by-side
    │    │
    │    ▼
    │    ★ AHA MOMENT: "I can actually compare these"
    │    │
    │    ▼
    │    Click "Save Comparison" or "Get Alerts"
    │    │
    │    ▼
    │    Signup prompt (email only)
    │    │
    │    ▼
    │    Confirmation + saved comparison in account
    │    │
    │    ▼
    │    [Day Two] Nudge: "Submit your payout to help others"
    │
    └──► Path B: "Find Your Firm" quiz
         │
         ▼
         3-question filter (market, style, budget)
         │
         ▼
         Personalized shortlist with rule comparison
         │
         ▼
         ★ AHA MOMENT (same as Path A)
         │
         ▼
         "Save your results" → signup prompt
```

#### Key Screens — Jessica Flow

**Screen 1: Landing Page (SEO entry)**

```
┌─────────────────────────────────────┐
│ PropVerify                   [Menu] │
├─────────────────────────────────────┤
│                                     │
│  Compare Prop Firm Rules            │
│  Side-by-side. Standardized.        │
│  No affiliate links.               │
│                                     │
│  ┌─────────────────────────────┐   │
│  │ Search a firm or compare... │   │
│  └─────────────────────────────┘   │
│                                     │
│  Or: [Find Your Firm →]            │
│       Answer 3 questions,          │
│       get matched firms            │
│                                     │
│  ─────────────────────────────     │
│  Built from public rule data.      │
│  No firm pays to be listed.        │
│  How we work → [Methodology]       │
│                                     │
│  Covering 50+ firms │ Updated daily│
│  ─────────────────────────────     │
│                                     │
│  Popular comparisons:              │
│  FTMO vs Nova │ MFF vs TFT        │
│  [See all firms →]                 │
│                                     │
├─────────────────────────────────────┤
│ [B2B Disclosure] [Privacy] [Terms] │
└─────────────────────────────────────┘
```

Trust signals on this screen:
- "No affiliate links" — immediate differentiator
- "No firm pays to be listed" — addresses core trust concern
- "Built from public rule data" — verifiable claim
- Methodology link — transparency
- "Updated daily" — recency
- B2B disclosure in footer (legal requirement, per Phase 3)

**Screen 2: Comparison Table (post-filter)**

```
┌─────────────────────────────────────┐
│ PropVerify              [Menu] [🔍] │
├─────────────────────────────────────┤
│ Comparing: Forex │ Swing │ $200-400│
│ Showing 5 of 47 firms  [Edit ▼]   │
├─────────────────────────────────────┤
│                                     │
│ Swipe to compare →                 │
│                                     │
│ ┌─────────┬─────────┬─────────┐   │
│ │ FIRM A  │ FIRM B  │ FIRM C  │   │
│ │         │         │         │   │
│ │ Rules   │ Rules   │ Rules   │   │
│ │ Score:  │ Score:  │ Score:  │   │
│ │ 8.2/10  │ 7.0/10  │ 5.4/10  │   │
│ │ ─────── │ ─────── │ ─────── │   │
│ │ Fee:    │ Fee:    │ Fee:    │   │
│ │ $299    │ $199    │ $349    │   │
│ │ ─────── │ ─────── │ ─────── │   │
│ │ Max     │ Max     │ Max     │   │
│ │ Daily:  │ Daily:  │ Daily:  │   │
│ │ 5%      │ 4%      │ 5%*     │   │
│ │ static  │ static  │ balance │   │
│ │ ─────── │ ─────── │ ─────── │   │
│ │ Draw-   │ Draw-   │ Draw-   │   │
│ │ down:   │ down:   │ down:   │   │
│ │ 10%     │ 8%      │ 10%     │   │
│ │ Static  │ Trail   │ Trail   │   │
│ │         │ (EOD)   │ (LIVE)  │   │
│ │ ─────── │ ─────── │ ─────── │   │
│ │[Details]│[Details]│[Details]│   │
│ └─────────┴─────────┴─────────┘   │
│                                     │
│ * Firm C daily loss is based on    │
│   current balance, not initial.    │
│   This makes it more restrictive   │
│   as your balance grows.           │
│   [What does this mean? →]         │
│                                     │
│ ┌─────────────────────────────────┐│
│ │ [Save This Comparison]          ││
│ │ Get alerts if rules change      ││
│ └─────────────────────────────────┘│
│                                     │
│ Scores reflect rule clarity, not   │
│ firm quality. [How scores work →]  │
│                                     │
├─────────────────────────────────────┤
│ [B2B Disclosure] [Privacy] [Terms] │
└─────────────────────────────────────┘
```

Trust signals:
- Inline disclaimer: "Scores reflect rule clarity, not firm quality"
- Contextual warnings on tricky rules (asterisk + plain-language explanation)
- Methodology link on scores
- Legal footer persistent

**Screen 3: Signup Prompt (triggered by "Save Comparison" or "Get Alerts")**

```
┌─────────────────────────────────────┐
│                                     │
│  Save your comparison              │
│                                     │
│  We'll email you if these firms    │
│  change their rules.               │
│                                     │
│  ┌─────────────────────────────┐   │
│  │ Email address               │   │
│  └─────────────────────────────┘   │
│                                     │
│  [Save & Create Account]           │
│                                     │
│  No spam. No affiliate pitches.    │
│  Just rule change alerts.          │
│                                     │
│  Or continue without saving.       │
│                                     │
│  By signing up you agree to our    │
│  Terms and Privacy Policy.         │
│  PropVerify earns revenue from     │
│  subscriptions and firm analytics. │
│  [How we make money →]             │
│                                     │
└─────────────────────────────────────┘
```

Trust signals:
- "No spam. No affiliate pitches." — explicit promise
- Revenue model disclosure — proactive transparency
- "Continue without saving" — no pressure, reduces signup anxiety
- Email-only signup — minimal friction (no password on first touch; use magic link)

#### Jessica Flow Metrics

| Step | Est. Completion | Est. Drop-off | Drop-off Reason |
|---|---|---|---|
| Land on comparison page | — | 40-50% | Bounce (not what they expected, slow load) |
| Apply filters / start comparison | 10-15 sec | 15-20% | Filters too complex, no matching firms |
| View comparison table | 20-30 sec | 10-15% | Got the info they needed, leave satisfied |
| Click "Save Comparison" | 45-60 sec | 30-40% | Don't want to sign up |
| Complete signup | 15-20 sec | 10-15% | Email friction |
| **Total: Landing → Signed Up** | **~2 min** | **~80-85%** | — |
| **Signed up → Return visit** | 3-7 days | 50-60% | Found a firm, no reason to return |

---

### 1.2 Kofi Flow: Firm-Specific Search Entry

**Entry point**: Google search ("[Firm Name] review," "[Firm Name] payout proof," "[Firm Name] scam?")
**Goal**: Verify a specific firm's reliability, submit own experience
**Day One scope**: Rule clarity data + community notes (no verified payout data yet)

#### Flow Diagram

```
Google Search: "[Firm Name] review"
    │
    ▼
Firm Profile Page (no signup required)
    │
    ├──► Views rule clarity data (Day One)
    │    │
    │    ▼
    │    Sees community notes on rule interpretation
    │    │
    │    ▼
    │    ★ AHA MOMENT: "This would have saved me"
    │    │
    │    ▼
    │    Sees empty payout section:
    │    "No verified payouts yet.
    │     Be the first to verify yours."
    │    │
    │    ├──► [Submit Your Payout Data]
    │    │         │
    │    │         ▼
    │    │    Signup prompt (email)
    │    │         │
    │    │         ▼
    │    │    Submission form (evidence upload)
    │    │         │
    │    │         ▼
    │    │    "Under review — we'll notify you"
    │    │         │
    │    │         ▼
    │    │    [Day Two] Data incorporated → badge
    │    │
    │    └──► [Compare This Firm]
    │              │
    │              ▼
    │         (Enters Jessica flow at comparison step)
    │
    └──► Views other firm profiles
         │
         ▼
         Bookmarks firms → signup prompt
```

#### Key Screens — Kofi Flow

**Screen 1: Firm Profile Page**

```
┌─────────────────────────────────────┐
│ PropVerify              [Menu] [🔍] │
├─────────────────────────────────────┤
│                                     │
│  FIRM A                            │
│  Operating since: March 2021       │
│  Platforms: MT5, cTrader           │
│  ─────────────────────────────     │
│                                     │
│  RULE CLARITY SCORE: 8.2/10       │
│  Based on public rule analysis.    │
│  This is not an endorsement.       │
│  [How this score works →]          │
│                                     │
│  ─────────────────────────────     │
│                                     │
│  KEY RULES (Standardized)          │
│  ┌─────────────────────────────┐   │
│  │ Max Daily Loss    5% static │   │
│  │ Total Drawdown    10% static│   │
│  │ Profit Split      80/20     │   │
│  │ Weekend Holding   Allowed   │   │
│  │ News Trading      Allowed   │   │
│  │ Min Trading Days  5         │   │
│  │ Payout Cycle      Bi-weekly │   │
│  └─────────────────────────────┘   │
│  [View all rules →]                │
│  [Compare with another firm →]     │
│                                     │
│  ─────────────────────────────     │
│                                     │
│  COMMUNITY NOTES                   │
│  ┌─────────────────────────────┐   │
│  │ "Daily loss resets at       │   │
│  │  midnight UTC, not local"   │   │
│  │  — Verified Contributor     │   │
│  │                             │   │
│  │ "Weekend holding allowed    │   │
│  │  but swap fees are high"    │   │
│  │  — Verified Contributor     │   │
│  └─────────────────────────────┘   │
│  [Add a community note →]          │
│                                     │
│  ─────────────────────────────     │
│                                     │
│  VERIFIED PAYOUTS                  │
│  ┌─────────────────────────────┐   │
│  │  No verified payout data    │   │
│  │  yet for this firm.         │   │
│  │                             │   │
│  │  Have you been paid by      │   │
│  │  Firm A?                    │   │
│  │                             │   │
│  │  [Submit Your Payout Data]  │   │
│  │                             │   │
│  │  Your verified submission   │   │
│  │  earns a Verified           │   │
│  │  Contributor badge.         │   │
│  └─────────────────────────────┘   │
│                                     │
│  ─────────────────────────────     │
│                                     │
│  GEO-SPECIFIC DATA                 │
│  ┌─────────────────────────────┐   │
│  │  No region-specific data    │   │
│  │  available yet.             │   │
│  │                             │   │
│  │  Traders from certain       │   │
│  │  regions may experience     │   │
│  │  different payout times.    │   │
│  │  Help us track this.        │   │
│  │                             │   │
│  │  [Submit from your region]  │   │
│  └─────────────────────────────┘   │
│                                     │
├─────────────────────────────────────┤
│ [B2B Disclosure] [Privacy] [Terms] │
└─────────────────────────────────────┘
```

Trust signals:
- "This is not an endorsement" inline disclaimer (Phase 3 requirement)
- Methodology link on score
- Community notes from Verified Contributors (credibility badges)
- Empty payout section is honest — doesn't hide missing data
- Geo-specific section acknowledges regional payout differences (Kofi's core concern)
- "Based on public rule analysis" — verifiable

**Screen 2: Payout Submission Form (post-signup)**

```
┌─────────────────────────────────────┐
│ PropVerify              [Menu]      │
├─────────────────────────────────────┤
│                                     │
│  Submit Payout Data: FIRM A        │
│                                     │
│  Your data helps other traders     │
│  make informed decisions.          │
│                                     │
│  ─────────────────────────────     │
│                                     │
│  Payout amount (USD equivalent)    │
│  ┌─────────────────────────────┐   │
│  │ $                           │   │
│  └─────────────────────────────┘   │
│                                     │
│  Date requested                    │
│  ┌─────────────────────────────┐   │
│  │ YYYY-MM-DD                  │   │
│  └─────────────────────────────┘   │
│                                     │
│  Date received                     │
│  ┌─────────────────────────────┐   │
│  │ YYYY-MM-DD                  │   │
│  └─────────────────────────────┘   │
│                                     │
│  Your region                       │
│  ┌─────────────────────────────┐   │
│  │ [Select region ▼]           │   │
│  └─────────────────────────────┘   │
│                                     │
│  Evidence (optional but weighted)  │
│  ○ Screenshot of withdrawal       │
│  ○ Bank/wallet statement           │
│  ○ Connect trading account (API)   │
│                                     │
│  [Upload file] or [Connect API]    │
│                                     │
│  ─────────────────────────────     │
│                                     │
│  WHAT HAPPENS NEXT                 │
│  1. We review your submission      │
│     (usually within 48 hours)      │
│  2. Your data is anonymized and    │
│     added to Firm A's profile      │
│  3. You earn a Verified            │
│     Contributor badge              │
│                                     │
│  Your personal details are never   │
│  shared. Bank statements are       │
│  deleted within 30 days.           │
│  [Privacy details →]               │
│                                     │
│  Important: Do not submit data     │
│  that violates any NDA or          │
│  agreement with your firm.         │
│  [Learn more →]                    │
│                                     │
│  [Submit Payout Data]              │
│                                     │
├─────────────────────────────────────┤
│ [B2B Disclosure] [Privacy] [Terms] │
└─────────────────────────────────────┘
```

Trust signals:
- Clear explanation of what happens next (reduces submission anxiety)
- "Anonymized" and "deleted within 30 days" — privacy assurance (Phase 3 GDPR)
- NDA/tortious interference warning (Phase 3 M8 risk)
- Evidence is optional but weighted — respects user choice while incentivizing quality
- 48-hour SLA stated — sets expectations

#### Kofi Flow Metrics

| Step | Est. Completion | Est. Drop-off | Drop-off Reason |
|---|---|---|---|
| Land on firm profile | — | 35-45% | Bounce (wrong firm, not what expected) |
| Read rule clarity data | 30-45 sec | 10-15% | Got enough info, leaves |
| Scroll to payout section | 15-20 sec | 20-25% | Not interested in submitting |
| Click "Submit Your Payout Data" | 5 sec | 15-20% | Signup wall hesitation |
| Complete signup | 15-20 sec | 10-15% | Email friction |
| Fill submission form | 2-3 min | 25-35% | Form too long, evidence upload friction |
| Submit data | 5 sec | 5% | Final hesitation |
| **Total: Landing → Submitted** | **~4-5 min** | **~85-90%** | — |
| **Submitted → Verified Contributor** | 24-48 hrs | 5-10% | Submission rejected |

---

### 1.3 Marcus Flow: Dashboard/Monitoring Entry

**Entry point**: Direct navigation, referral from trading community, Google search ("prop firm monitoring," "prop firm payout tracker")
**Goal**: Set up monitoring for his funded firms, get early warning alerts
**Day One scope**: Rule change tracking + comparison (no payout trend data yet)

#### Flow Diagram

```
Direct / Referral / Search
    │
    ▼
Landing Page: Monitoring Pitch
    │
    ▼
View sample dashboard / demo
    │
    ▼
★ AHA MOMENT: "This replaces my spreadsheet"
    │
    ▼
Signup (email + password — higher commitment OK for this persona)
    │
    ▼
"Add Your Firms" setup wizard
    │
    ├──► Select firms from list (required)
    │
    ├──► Connect trading account API (optional, high value)
    │
    └──► Set alert preferences (rule changes, payout delays)
    │
    ▼
Dashboard populated with rule data + change tracking
    │
    ▼
First alert received (rule change at one of his firms)
    │
    ▼
[Day Two] Payout trend data added → upgrade to Pro prompt
```

#### Key Screens — Marcus Flow

**Screen 1: Monitoring Landing Page**

```
┌─────────────────────────────────────┐
│ PropVerify              [Menu] [🔍] │
├─────────────────────────────────────┤
│                                     │
│  Monitor Your Funded Firms         │
│                                     │
│  Rule changes. Payout trends.      │
│  Early warning signals.            │
│  Before the Discord rumors.        │
│                                     │
│  ─────────────────────────────     │
│                                     │
│  SAMPLE DASHBOARD                  │
│  ┌─────────────────────────────┐   │
│  │ Your Firms (3)              │   │
│  │                             │   │
│  │ Firm A  ● Stable            │   │
│  │ Rules: No changes (30d)     │   │
│  │                             │   │
│  │ Firm B  ▲ Alert             │   │
│  │ Drawdown rule changed 3d    │   │
│  │ ago. Was 10%, now 8%.       │   │
│  │ [View details →]            │   │
│  │                             │   │
│  │ Firm C  ● Stable            │   │
│  │ Rules: No changes (30d)     │   │
│  └─────────────────────────────┘   │
│                                     │
│  This is sample data.              │
│  Sign up to track your firms.      │
│                                     │
│  [Create Account →]                │
│                                     │
│  Free: Track up to 3 firms         │
│  Pro ($9.99/mo): Unlimited firms,  │
│  API alerts, payout trends         │
│                                     │
│  ─────────────────────────────     │
│                                     │
│  Rule data sourced from public     │
│  firm websites. Checked daily.     │
│  [How we track changes →]          │
│                                     │
├─────────────────────────────────────┤
│ [B2B Disclosure] [Privacy] [Terms] │
└─────────────────────────────────────┘
```

**Screen 2: Firm Setup Wizard (post-signup)**

```
┌─────────────────────────────────────┐
│ PropVerify              [Menu]      │
├─────────────────────────────────────┤
│                                     │
│  Set up your dashboard             │
│  Step 1 of 3                       │
│                                     │
│  Which firms are you funded with?  │
│                                     │
│  ┌─────────────────────────────┐   │
│  │ Search firms...             │   │
│  └─────────────────────────────┘   │
│                                     │
│  ☑ Firm A                          │
│  ☑ Firm B                          │
│  ☑ Firm C                          │
│  ☐ Firm D                          │
│  ☐ Firm E                          │
│                                     │
│  [Next: Connect Accounts →]        │
│  [Skip to dashboard →]             │
│                                     │
├─────────────────────────────────────┤
│                                     │
│  Step 2 of 3 (optional)           │
│                                     │
│  Connect your trading accounts     │
│  for verified data                 │
│                                     │
│  Connected accounts give you:      │
│  - Verified track record           │
│  - Auto-submitted payout data      │
│  - Verified Contributor badge      │
│                                     │
│  Firm A (cTrader) [Connect →]      │
│  Firm B (MT5)     [Connect →]      │
│  Firm C (DXtrade) Not supported    │
│                                     │
│  Connections are read-only.        │
│  We cannot place trades or         │
│  modify your account.              │
│  [Security details →]              │
│                                     │
│  [Next: Alert Preferences →]       │
│  [Skip to dashboard →]             │
│                                     │
├─────────────────────────────────────┤
│                                     │
│  Step 3 of 3                       │
│                                     │
│  What do you want alerts for?      │
│                                     │
│  ☑ Rule changes at my firms        │
│  ☑ Significant payout delays       │
│  ☐ New community warnings          │
│  ☐ Weekly summary digest           │
│                                     │
│  Alert delivery:                   │
│  ☑ Email                           │
│  ☐ Push notification (coming soon) │
│                                     │
│  [Complete Setup →]                │
│                                     │
├─────────────────────────────────────┤
│ [B2B Disclosure] [Privacy] [Terms] │
└─────────────────────────────────────┘
```

**Screen 3: Active Dashboard**

```
┌─────────────────────────────────────┐
│ PropVerify    Dashboard    [Menu]   │
├─────────────────────────────────────┤
│                                     │
│  Your Firms (3)     [+ Add Firm]   │
│                                     │
│  ┌─────────────────────────────┐   │
│  │ FIRM A            ● Stable  │   │
│  │ Rule Clarity: 8.2/10       │   │
│  │ Last checked: 2 hours ago   │   │
│  │ No changes in 30 days       │   │
│  │ [View profile →]            │   │
│  └─────────────────────────────┘   │
│                                     │
│  ┌─────────────────────────────┐   │
│  │ FIRM B          ▲ ALERT    │   │
│  │ Rule Clarity: 7.0/10       │   │
│  │ CHANGE DETECTED:            │   │
│  │ Trailing drawdown changed   │   │
│  │ from EOD to real-time       │   │
│  │ (3 days ago)                │   │
│  │                             │   │
│  │ This is a significant       │   │
│  │ restriction. Trailing       │   │
│  │ drawdown now tracks your    │   │
│  │ equity tick-by-tick.        │   │
│  │ [What this means →]         │   │
│  │ [View full change log →]    │   │
│  └─────────────────────────────┘   │
│                                     │
│  ┌─────────────────────────────┐   │
│  │ FIRM C            ● Stable  │   │
│  │ Rule Clarity: 9.1/10       │   │
│  │ No changes in 30 days       │   │
│  │ [View profile →]            │   │
│  └─────────────────────────────┘   │
│                                     │
│  ─────────────────────────────     │
│  RECENT ACTIVITY                   │
│  Feb 20: Firm B drawdown rule      │
│          changed [Details →]       │
│  Feb 14: Weekly digest sent        │
│  Feb 8:  No changes detected       │
│  ─────────────────────────────     │
│                                     │
│  [Day Two placeholder]             │
│  Payout trend data coming soon.    │
│  Connect your trading accounts     │
│  to be first to access.            │
│                                     │
│  Scores reflect rule clarity and   │
│  are not endorsements.             │
│  [How scores work →]               │
│                                     │
├─────────────────────────────────────┤
│ [B2B Disclosure] [Privacy] [Terms] │
└─────────────────────────────────────┘
```

#### Marcus Flow Metrics

| Step | Est. Completion | Est. Drop-off | Drop-off Reason |
|---|---|---|---|
| Land on monitoring page | — | 30-40% | Bounce (not funded, wrong audience) |
| View sample dashboard | 15-20 sec | 15-20% | Not convinced of value |
| Click "Create Account" | 10 sec | 10-15% | Registration friction |
| Complete signup (email + password) | 30-45 sec | 10% | Form friction |
| Select firms (Step 1) | 30-60 sec | 5-10% | Firm not found |
| Connect API (Step 2, optional) | 1-3 min | 50-60% | Trust concern, complexity |
| Set alerts (Step 3) | 15-30 sec | 5% | Minimal friction |
| **Total: Landing → Active Dashboard** | **~3-5 min** | **~75-85%** | — |
| **Active → First alert received** | 1-7 days | 10-15% | No rule changes = no alert = no return |

---

## 2. Activation Metrics

### 2.1 Day One Activation Metric

**Recommended metric: "Saved Comparison Rate"**

**Definition**: % of registered users who save at least one firm comparison or set up at least one firm alert within 7 days of signup.

**Rationale**:
- Saving a comparison or setting an alert is the Day One equivalent of "I found value and want to come back"
- It requires experiencing the core value (rule comparison) and committing to the platform (creating a persistent artifact)
- It works across all three personas: Jessica saves a comparison, Kofi bookmarks a firm, Marcus sets up alerts
- It is measurable from Day One (no payout data required)
- It predicts Day Two activation: a user who saved a comparison is more likely to submit payout data when that feature launches

**Target**: 30-40% of registered users (aggressive but achievable given signup occurs after aha moment)

### 2.2 Day Two Activation Metric

**Metric: "Verified Payout Submission Rate"**

**Definition**: % of registered users who submit at least one verified payout (Tier 2+) within 30 days of signup.

**Target**: 5-8% of registered users (reflects that only Kofi and Marcus personas are likely to submit; Jessica has no data)

### 2.3 Per-Persona Activation Definitions

| Persona | Day One Activated | Day Two Activated |
|---|---|---|
| **Jessica** | Saves a comparison or completes the "Find Your Firm" quiz and bookmarks a result | Returns to check rule changes on shortlisted firms |
| **Kofi** | Views a firm profile and bookmarks it OR starts a payout submission | Submits a verified payout report (Tier 2+) |
| **Marcus** | Completes dashboard setup (selects 1+ firm) AND receives/views first alert | Connects at least one trading account via API |

### 2.4 Activation Funnel (Day One)

```
Visit (100%)
    │
    ▼
Meaningful Interaction (45-55%)
(View comparison table, apply filter, or view firm profile)
    │
    ▼
Signup (15-20%)
(Email capture via save/alert/bookmark prompt)
    │
    ▼
Activated (30-40% of signups = 5-8% of visits)
(Save comparison, bookmark firm, or set up dashboard)
    │
    ▼
Return Visit within 7 days (40-50% of activated)
    │
    ▼
Day Two Candidate (submits data when feature launches)
```

---

## 3. Trust Signal Design

### 3.1 Trust Signal Inventory (By Funnel Stage)

#### Pre-Visit (SERP / Social)

| Signal | Implementation | Priority |
|---|---|---|
| Non-affiliate positioning | Meta description: "Data-driven prop firm comparison. No affiliate links." | Critical |
| Data recency in meta | "50+ firms compared. Updated [date]." | High |
| Structured data markup | Schema.org for firm profiles (appears in SERP rich snippets) | Medium |

#### First Page Load (0-5 seconds)

| Signal | Implementation | Priority |
|---|---|---|
| "No affiliate links" statement | Above the fold, near search bar | Critical |
| "No firm pays to be listed" | Below search bar, subtle but visible | Critical |
| Professional, minimal design | Clean typography, no banners, no pop-ups | High |
| Methodology link | Persistent in header or near any score | High |
| Fast load time | <200KB, <2s on 3G — perceived as competent | High |

#### During Research (5-60 seconds)

| Signal | Implementation | Priority |
|---|---|---|
| Inline score disclaimer | "This score reflects rule clarity. It is not an endorsement." (Phase 3 M1) | Critical |
| Confidence indicators | Confidence intervals on Day Two scores; "Provisional" labels | Critical |
| Contextual warnings | Plain-language notes on tricky rules (e.g., trailing drawdown variants) | High |
| Data source transparency | "Based on public rule data" / "Based on X verified reports" | High |
| Negative data visible | Firms with low scores shown honestly — proves impartiality | High |
| Last-updated timestamps | Per-firm "Last checked: [date/time]" | Medium |
| Community contributor count | "X verified contributors have reported on this firm" | Medium |

#### At Signup (60-120 seconds)

| Signal | Implementation | Priority |
|---|---|---|
| Revenue model disclosure | "How we make money" link near signup form | Critical (Phase 3 M2) |
| Minimal data collection | Email only for initial signup (magic link, no password) | High |
| "No spam" promise | Explicit commitment near email field | High |
| "Continue without saving" option | Reduces pressure, paradoxically increases conversion | Medium |

#### Post-Signup (Ongoing)

| Signal | Implementation | Priority |
|---|---|---|
| B2B disclosure page | Permanent footer link: "Our Business Model" | Critical (Phase 3) |
| Published methodology | Detailed page: how scores are computed, what data is used | Critical |
| Transparency reports | Quarterly: B2B correlation stats, score changes, data volume | High |
| Correction mechanism | "Report an error" on every firm profile | High |
| Verified Contributor badges | Visual distinction for verified data contributors | Medium |

### 3.2 B2B Disclosure Handling

Phase 3 requires a permanent B2B disclosure accessible from the footer. The challenge: this disclosure must satisfy legal requirements without destroying user trust ("Wait, firms PAY you?").

**Design approach: Proactive transparency, not buried legalese.**

```
┌─────────────────────────────────────┐
│                                     │
│  How PropVerify Makes Money        │
│                                     │
│  We earn revenue from two sources: │
│                                     │
│  1. TRADER SUBSCRIPTIONS           │
│  Free accounts see all rule data.  │
│  Pro accounts ($9.99/mo) add       │
│  monitoring, alerts, and early     │
│  access to payout trends.          │
│                                     │
│  2. FIRM ANALYTICS                 │
│  Firms can purchase aggregate      │
│  analytics about industry trends.  │
│  This never affects scores.        │
│                                     │
│  WHAT WE DON'T DO                  │
│  - No affiliate commissions        │
│  - No paid rankings or placement   │
│  - No firm can pay to change       │
│    their score                     │
│  - Scores are computed by an       │
│    algorithm that cannot access    │
│    payment data                    │
│                                     │
│  Our trust score system is         │
│  architecturally separated from    │
│  our business operations.          │
│  [Technical details →]             │
│                                     │
│  We publish quarterly reports      │
│  showing the statistical           │
│  correlation between B2B           │
│  customers and score changes.      │
│  [View latest report →]            │
│                                     │
└─────────────────────────────────────┘
```

**Key design decisions**:
- Lead with what users care about (subscriptions) before B2B revenue
- "What We Don't Do" section directly addresses fears
- "Architecturally separated" language per Phase 3 M2 guidance
- Link to quarterly transparency report (Phase 2 monitoring spec)
- Tone is confident and factual, not defensive

### 3.3 Trust Transfer Strategy

The fundamental paradox: users must trust PropVerify to solve their trust problem. Strategy for overcoming this:

1. **Start with verifiable claims.** Day One rule data is checkable — users can verify it against firm websites. This builds initial trust without requiring blind faith.
2. **Show the negative.** Display firms with low scores and flag rule problems. Platforms that only show good reviews aren't trusted. PropVerify's willingness to show negative data IS the trust signal.
3. **Disclose everything proactively.** Revenue model, methodology, B2B relationships. Users who discover these things on their own feel deceived. Users who are told upfront feel respected.
4. **Make trust incremental.** Don't ask for full trust at once. Ask users to check one rule comparison against the firm's website. When it matches, trust grows. Then ask them to check another. Build trust through repeated small confirmations.

---

## 4. Conversion Optimization

### 4.1 Free → Pro Upgrade Triggers

| Trigger | Placement | Persona | Expected Impact |
|---|---|---|---|
| "Track more than 3 firms" | Dashboard, after adding 3rd firm | Marcus | High — natural limit hit |
| "Get payout trend alerts" | Firm profile, Day Two payout section | Marcus, Kofi | High — exclusive data |
| "Export comparison data" | Comparison table, export button | Jessica (advanced) | Low-Medium |
| "API access for monitoring" | Dashboard settings | Marcus | Medium — power user feature |
| "Early access to new features" | Email digest footer | All | Low — weak trigger |
| "See detailed payout breakdowns by region" | Firm profile, geo section | Kofi | Medium — geo data is high value |

**Upgrade prompt design:**

```
┌─────────────────────────────────────┐
│                                     │
│  You're tracking 3 firms.          │
│  Free accounts track up to 3.      │
│                                     │
│  Upgrade to Pro ($9.99/mo) for:    │
│  - Unlimited firm tracking          │
│  - Payout trend alerts             │
│  - Detailed payout breakdowns      │
│  - API access                      │
│                                     │
│  [Upgrade to Pro]                  │
│  [Maybe later]                     │
│                                     │
│  14-day money-back guarantee.      │
│  Cancel anytime.                   │
│  EU customers: 14-day cooling-off  │
│  period applies. [Details →]       │
│                                     │
└─────────────────────────────────────┘
```

Note: EU 14-day cooling-off disclosure integrated per Phase 3.

### 4.2 Verified Contributor → Pro Conversion Path

Verified Contributors have demonstrated engagement and data. They're the warmest conversion candidates.

```
Submit payout data
    │
    ▼
Earn Verified Contributor badge
    │
    ▼
Unlock: See how your data compares to aggregate
(Free preview of premium analytics)
    │
    ▼
"Want deeper insights? Pro subscribers see
 full payout breakdowns, trend data, and
 early warning alerts."
    │
    ▼
[Upgrade to Pro — Contributors get first month free]
```

**Key insight**: The Verified Contributor badge is the primary incentive (Phase 2 decision). Monetary rewards were rejected. But a free first month of Pro for contributors creates a try-before-you-buy conversion path without introducing cash incentives for data submission.

### 4.3 Evaluator → Monitor Segment Transition

Jessica enters as an Evaluator. If she chooses a firm and gets funded, she becomes a potential Monitor (Marcus segment). Design for this transition:

```
Jessica: Saves comparison → Signs up → Picks a firm
    │
    ▼
[Months later] Returns to PropVerify
    │
    ▼
"Welcome back. Still trading with Firm A?"
    │
    ├──► Yes → "Set up monitoring for Firm A"
    │         (Enters Marcus flow)
    │
    └──► No / Changed firms → "Compare firms again"
         (Re-enters Jessica flow)
```

**Implementation**: Rule change alerts for saved/bookmarked firms serve dual purpose — they keep Jessica engaged AND they're the trigger for detecting she may have chosen a firm and become a Monitor candidate.

---

## 5. Edge Cases

### 5.1 Firm With No Data

**Scenario**: User searches for a firm not yet in PropVerify's database.

```
┌─────────────────────────────────────┐
│                                     │
│  "Firm X" — Not Yet Covered        │
│                                     │
│  We haven't analyzed this firm's   │
│  rules yet. We're adding firms     │
│  based on demand.                  │
│                                     │
│  [Request Coverage →]              │
│   We'll prioritize firms with the  │
│   most requests.                   │
│                                     │
│  Meanwhile:                        │
│  - Check if the firm is listed on  │
│    any regulatory database         │
│  - Search for "[Firm X] reviews"   │
│    on Reddit or Discord            │
│  - Be cautious with firms that     │
│    have limited public information │
│                                     │
│  ─────────────────────────────     │
│  Popular firms you might consider: │
│  [Firm A] [Firm B] [Firm C]       │
│                                     │
└─────────────────────────────────────┘
```

**Design decisions**:
- Honest about coverage gaps — don't hide it
- "Request Coverage" captures demand signal AND email (if not signed up)
- Suggests alternative research steps (helpful, builds trust)
- Shows popular firms as fallback (keeps user on platform)
- Does NOT recommend firms — presents options neutrally (Phase 3 M4)

### 5.2 User From Region With Limited Coverage

**Scenario**: Kofi-type user from a region with few or no verified payout reports.

```
┌─────────────────────────────────────┐
│                                     │
│  GEO-SPECIFIC DATA: West Africa    │
│                                     │
│  Limited data available for your   │
│  region. We have [X] verified      │
│  reports from West African traders │
│  across all firms.                 │
│                                     │
│  Why this matters:                 │
│  Payout times and methods can      │
│  vary by region. A firm that pays  │
│  UK traders in 3 days may take     │
│  longer for other regions.         │
│                                     │
│  Help build regional data:         │
│  [Submit Your Payout Data →]       │
│                                     │
│  When enough data exists for your  │
│  region, we'll add region-specific │
│  payout breakdowns to firm         │
│  profiles.                         │
│                                     │
│  [Set alert: Notify me when        │
│   West Africa data is available]   │
│                                     │
└─────────────────────────────────────┘
```

**Design decisions**:
- Acknowledges the gap honestly
- Explains WHY regional data matters (educational, builds trust with Kofi persona)
- Directly appeals to contribute — Kofi has strong community motivation
- Alert option captures the user for re-engagement when data arrives

### 5.3 Cold Start Period (Limited Data Overall)

**Scenario**: Day One launch — rule data exists but zero verified payout data.

**Strategy**: The firm profile page is designed with sections that gracefully handle empty states:

- **Rule section**: Full and authoritative from Day One (public data)
- **Payout section**: "No verified payouts yet. Be the first." with clear CTA
- **Community notes**: "No community notes yet. Add yours." with CTA
- **Trust score**: Shows Phase A score (rule clarity weighted) with disclaimer: "This score is based on rule analysis only. Payout data is not yet available for this firm."

**Critical design rule**: Never display an empty section without (a) acknowledging it's empty, (b) explaining why, and (c) offering the user a way to help fill it.

```
DAY ONE FIRM PROFILE COMPOSITION:

┌─────────────────────────────┐
│ Rule Clarity Score   [FULL] │  ← Available Day One
│ Key Rules (table)    [FULL] │  ← Available Day One
│ Community Notes     [EMPTY] │  ← CTA to contribute
│ Verified Payouts    [EMPTY] │  ← CTA to submit
│ Geo-Specific Data   [EMPTY] │  ← CTA to submit
│ Payout Trend Data   [EMPTY] │  ← "Coming soon"
└─────────────────────────────┘
```

**Progress indicators** (site-wide):

```
┌─────────────────────────────────────┐
│  PropVerify Coverage               │
│                                     │
│  Firms analyzed:     52 / 300+     │
│  ████████░░░░░░░░  17%             │
│                                     │
│  Verified payouts:   0             │
│  Help us reach 600.                │
│  [Submit yours →]                  │
│                                     │
└─────────────────────────────────────┘
```

### 5.4 EU 14-Day Cooling-Off Period UX

**Scenario**: EU user subscribes to Pro. Under EU consumer law, they have a 14-day right of withdrawal.

**Design approach**: Integrate into the subscription flow, don't bury in terms.

**At subscription:**

```
┌─────────────────────────────────────┐
│                                     │
│  Confirm Pro Subscription          │
│                                     │
│  Plan: Pro ($9.99/month)           │
│  Billing: Monthly, auto-renews     │
│                                     │
│  ☑ I understand this subscription  │
│    auto-renews monthly. I can      │
│    cancel anytime from Settings.   │
│                                     │
│  EU customers: You have a 14-day   │
│  right of withdrawal. If you       │
│  cancel within 14 days, you        │
│  receive a full refund.            │
│  [Full withdrawal details →]       │
│                                     │
│  [Start Pro Subscription]          │
│                                     │
└─────────────────────────────────────┘
```

**Post-subscription confirmation email:**

```
Subject: Your PropVerify Pro subscription is active

You're now a Pro subscriber.

EU Right of Withdrawal: You have 14 days from today
to cancel for a full refund. Cancel in Settings or
reply to this email.

After 14 days, your subscription auto-renews monthly
at $9.99. Cancel anytime — no questions asked.
```

**In Settings (during cooling-off):**

```
┌─────────────────────────────────────┐
│  Subscription: Pro ($9.99/mo)      │
│  Started: Feb 23, 2026             │
│                                     │
│  EU Cooling-Off: 11 days remaining │
│  Cancel now for a full refund.     │
│                                     │
│  [Cancel & Get Refund]             │
│  [Keep Subscription]               │
│                                     │
│  After the cooling-off period,     │
│  you can still cancel anytime.     │
│  Your access continues until the   │
│  end of your billing period.       │
│                                     │
└─────────────────────────────────────┘
```

---

## 6. Mobile-First Design

### 6.1 Performance Budget

| Resource | Budget | Rationale |
|---|---|---|
| HTML + CSS | <50KB (gzipped) | Core structure and styling |
| JavaScript | <80KB (gzipped) | SSG means most pages are static HTML; JS for interactivity only |
| Fonts | <30KB | System font stack preferred; one web font max |
| Images | <40KB per page | SVG icons, no photos on core pages; images lazy-loaded |
| **Total core page** | **<200KB** | Phase 1 requirement for emerging markets |

### 6.2 Progressive Loading Strategy

```
PRIORITY 1 (0-1s): Critical path
├── HTML shell + inline critical CSS
├── Firm name, score, key rule summary
└── Search/filter input (functional)

PRIORITY 2 (1-3s): Above the fold
├── Full comparison table data
├── Trust signals and disclaimers
└── Navigation and filters

PRIORITY 3 (3-5s): Below the fold
├── Community notes
├── Payout data section
├── Charts/visualizations (if any)
└── Non-critical JavaScript

PRIORITY 4 (On demand): User-triggered
├── Full rule details (expandable)
├── Image evidence (never auto-load)
├── PDF exports
└── API connection flow
```

**Implementation notes** (aligned with Phase 2 architecture):
- Next.js SSG generates static HTML for all firm profiles and comparison pages
- Cloudflare CDN serves from edge locations near emerging markets
- No client-side rendering for core pages — HTML arrives ready to read
- JavaScript enhances (filters, sorting, saving) but page is usable without it

### 6.3 Key Mobile Screens

**Mobile Comparison View** (Jessica flow):

```
┌───────────────────────┐
│ PropVerify       [☰]  │
├───────────────────────┤
│                       │
│ Compare Prop Firms    │
│ ┌───────────────────┐ │
│ │ Search or filter  │ │
│ └───────────────────┘ │
│                       │
│ [Forex▼][Budget▼]    │
│ [Style▼][Region▼]    │
│                       │
│ 5 of 47 firms        │
│ ─────────────────    │
│                       │
│ ┌───────────────────┐ │
│ │ FIRM A            │ │
│ │ Rules: 8.2/10     │ │
│ │ Fee: $299         │ │
│ │ Daily: 5% static  │ │
│ │ Drawdown: 10%     │ │
│ │         Static    │ │
│ │ [Compare ☐]       │ │
│ └───────────────────┘ │
│                       │
│ ┌───────────────────┐ │
│ │ FIRM B            │ │
│ │ Rules: 7.0/10     │ │
│ │ Fee: $199         │ │
│ │ Daily: 4% static  │ │
│ │ Drawdown: 8%      │ │
│ │         Trail EOD │ │
│ │ [Compare ☐]       │ │
│ └───────────────────┘ │
│                       │
│ Selected: 0 of 3 max  │
│ [Compare Selected →]  │
│                       │
│ Scores reflect rule   │
│ clarity, not firm     │
│ quality. [Details →]  │
│                       │
├───────────────────────┤
│[B2B][Privacy][Terms]  │
└───────────────────────┘
```

**Design note**: On mobile, side-by-side comparison is replaced by a "select and compare" pattern. Users check up to 3 firms from a vertical list, then tap "Compare Selected" to see a vertical comparison view. This avoids horizontal scrolling on narrow screens.

**Mobile Firm Profile** (Kofi flow):

```
┌───────────────────────┐
│ PropVerify       [☰]  │
├───────────────────────┤
│                       │
│ FIRM A                │
│ Since March 2021      │
│ MT5, cTrader          │
│                       │
│ RULE CLARITY: 8.2/10  │
│ Not an endorsement.   │
│ [How scored →]        │
│                       │
│ ─────────────────    │
│ KEY RULES             │
│                       │
│ Daily Loss    5%      │
│               static  │
│ Drawdown      10%     │
│               static  │
│ Profit Split  80/20   │
│ Weekend Hold  Yes     │
│ News Trading  Yes     │
│ Min Days      5       │
│ Payout Cycle  Bi-wk   │
│                       │
│ [All rules →]         │
│ [Compare →]           │
│                       │
│ ─────────────────    │
│ COMMUNITY (2 notes)   │
│ [Expand →]            │
│                       │
│ ─────────────────    │
│ PAYOUTS               │
│ No verified data yet. │
│ [Submit yours →]      │
│                       │
├───────────────────────┤
│[B2B][Privacy][Terms]  │
└───────────────────────┘
```

**Design note**: Sections are collapsed by default with expand triggers. This reduces initial page weight and scroll depth while keeping all data accessible.

### 6.4 Low-Bandwidth Considerations

| Concern | Solution |
|---|---|
| Data cost (per-MB billing) | <200KB total page weight; no auto-loading images; no auto-play video |
| Intermittent connectivity | SSG pages cached by service worker; offline-capable for previously visited firms |
| Slow connections (2G/3G) | Critical content in first 50KB; progressive loading; no render-blocking JS |
| Feature phones / old browsers | Core HTML works without JS; CSS grid with flexbox fallback |
| Text readability on small screens | 16px minimum body text; high contrast (WCAG AA minimum); no text in images |

### 6.5 Touch Target Design

- All interactive elements: minimum 44x44px touch target (WCAG 2.1)
- Filter buttons: 48px height with 8px spacing
- Card-based layouts for firm listings (entire card is tappable)
- No hover-dependent interactions (hover is an enhancement on desktop, never required)
- Swipe gestures only as supplements to visible buttons (never as the only interaction path)

---

## 7. Cookie Consent (Phase 3 Requirement)

Since PropVerify targets EU users and must comply with GDPR:

```
┌─────────────────────────────────────┐
│                                     │
│  We use essential cookies to make  │
│  the site work. We also use        │
│  analytics cookies to understand   │
│  how people use PropVerify.        │
│                                     │
│  [Accept All]  [Essential Only]    │
│                                     │
│  [Cookie settings →]               │
│                                     │
└─────────────────────────────────────┘
```

**Design decisions**:
- Appears as a bottom bar, not a modal (doesn't block content — critical for emerging market users who may bounce if blocked)
- Two clear choices, not a wall of toggles
- "Essential Only" is a real option, not a dark pattern
- No pre-checked optional cookies
- Dismissed after choice; no repeat prompts
- <5KB additional page weight for the consent banner

---

## 8. Summary: Design System Components Required

| Component | Used In | Priority |
|---|---|---|
| Search/filter bar | All landing pages | P0 |
| Firm card (list view) | Comparison, search results | P0 |
| Comparison table (desktop) | Jessica flow | P0 |
| Comparison cards (mobile, vertical) | Jessica flow, mobile | P0 |
| Firm profile page | Kofi flow, all personas | P0 |
| Trust score badge + disclaimer | Firm cards, profiles | P0 |
| Signup modal (email-only) | All flows | P0 |
| Dashboard shell | Marcus flow | P0 |
| Alert card | Dashboard | P0 |
| Payout submission form | Kofi flow | P1 |
| Setup wizard (3-step) | Marcus flow | P1 |
| Cookie consent bar | All pages | P1 |
| Upgrade prompt | Dashboard, profiles | P1 |
| Empty state (no data) | Firm profiles, search | P1 |
| Coverage request form | Missing firms | P2 |
| Progress bar (site-wide coverage) | Footer or about page | P2 |
| EU cooling-off notice | Subscription flow | P2 |

---

## 9. Open Questions

1. **Magic link vs. password**: Recommending magic link (email-only) for initial signup reduces friction significantly. But Marcus (power user) may expect a password. Should we offer both? Magic link default with optional password setup in settings?

2. **"Find Your Firm" quiz**: The 3-question filter quiz is a strong conversion tool for Jessica. But it requires engineering investment. Should this be Day One or post-launch? The comparison table alone may be sufficient for launch.

3. **Service worker for offline**: Caching previously visited firm profiles for offline access is valuable for emerging market users with intermittent connectivity. But service workers add complexity. Phase 2 architecture (Next.js SSG + Cloudflare) supports this, but should it be Day One scope?

4. **Notification channel**: Marcus needs alerts. Email is the Day One channel. Push notifications require a mobile app or web push (which has low adoption). Should web push be scoped for Day One or deferred?
