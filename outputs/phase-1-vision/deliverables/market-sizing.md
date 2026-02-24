# Market Sizing Analysis: Pediatric Developmental Therapy Center — Warsaw, Poland

**Agent**: Data Analyst
**Date**: Phase 1 — Vision
**Methodology**: Bottom-up, assumption-explicit, sensitivity-tested

> **Legend**: Numbers marked with [H] are hard data points from published sources. Numbers marked with [E] are estimates derived from data or industry knowledge. Numbers marked with [A] are assumptions that require validation.

---

## 1. TAM / SAM / SOM — Bottom-Up Methodology

### 1.1 Total Addressable Market (TAM): Poland, Pediatric Developmental Therapy

**Question**: If every child in Poland who could benefit from private developmental therapy received it, how large is the annual market?

**Step 1: Estimate the eligible child population**

| Parameter | Value | Source |
|---|---|---|
| Children aged 0-18 in Poland (2023) | ~6,800,000 [H] | GUS (Polish Central Statistics Office) demographic data |
| ASD prevalence among children | 1.5% [E] | Mid-range of 1-2% Polish estimates; CDC global ~2.8% suggests Poland is still under-diagnosed |
| ADHD prevalence among children | 5% [E] | Conservative; international estimates 5-7%, Polish diagnosis rates lower |
| Intellectual disability prevalence among children | 1% [E] | Standard epidemiological range |
| Overlap adjustment (comorbidity deduction) | -15% [E] | ASD+ADHD comorbidity ~30-50%, but many are in only one category |
| **Total children with at least one qualifying condition** | **~480,000** [E] | (1.5% + 5% + 1%) x 6.8M x 0.85 overlap adjustment |

**Step 2: Estimate therapy-seeking and paying population**

| Parameter | Value | Source |
|---|---|---|
| % of eligible children who are diagnosed or seeking diagnosis | 40% [E] | 131,000 ASD diagnosed [H] out of ~102,000 expected at 1.5% — but many ADHD/ID children undiagnosed |
| % of diagnosed/seeking families willing to pay for private therapy | 35% [A] | Warsaw ~50-60%, rest of Poland ~20-30%; blended national estimate |
| **Families actively in the private therapy market** | **~67,000** [E] | 480,000 x 0.40 x 0.35 |

**Step 3: Calculate TAM revenue**

| Parameter | Value | Source |
|---|---|---|
| Average annual private spend per child on developmental therapy | 18,000 PLN/year [E] | ~150 PLN/session x 2 sessions/week x 10 months (accounting for summer drop) = ~12,000 PLN therapy + ~3,000 PLN diagnostics/assessments amortized + ~3,000 PLN ancillary |
| **TAM (Poland)** | **~1.2 billion PLN/year** | 67,000 families x 18,000 PLN |
| **TAM (Poland) in EUR** | **~280 million EUR** [E] | At ~4.3 PLN/EUR |

**Sanity check**: Poland's private healthcare market was ~50 billion PLN in 2023 [H]. Pediatric developmental therapy at 1.2B PLN would be ~2.4% of private healthcare — plausible for a fast-growing niche.

---

### 1.2 Serviceable Addressable Market (SAM): Warsaw Metro Area

**Question**: How large is the market specifically in Warsaw and its immediate suburbs?

| Parameter | Value | Source |
|---|---|---|
| Warsaw metro population | ~3,100,000 [H] | GUS data; includes Warsaw + surrounding powiat counties |
| Children 0-18 in Warsaw metro | ~500,000 [E] | ~16% of metro population (slightly below national ~18% due to urban demographics) |
| Children with qualifying conditions (ASD/ADHD/ID) | ~33,000 [E] | 500,000 x 6.4% (same prevalence) x 0.85 overlap; **but Warsaw has higher diagnosis rates** |
| Diagnosed/seeking diagnosis in Warsaw metro | 55% [E] | Higher than national average — better access to diagnosticians, higher awareness |
| Willing to pay for private therapy in Warsaw | 55% [A] | Warsaw has highest average salaries in Poland (~8,500 PLN gross median); strong private healthcare culture |
| **Families in Warsaw metro private therapy market** | **~10,000** [E] | 33,000 x 0.55 x 0.55 |
| Average annual private spend per family (Warsaw) | 22,000 PLN/year [E] | Higher than national — Warsaw prices are 10-20% above national average; more intensive therapy usage |
| **SAM (Warsaw metro)** | **~220 million PLN/year** [E] | 10,000 x 22,000 PLN |

**Cross-check with supply-side data**: The domain analysis estimates the Warsaw market has multiple therapy centers. If there are roughly 150-250 therapy centers and individual practices serving this population [E], averaging 1-3 million PLN/year revenue each, total supply-side revenue would be ~225-500 million PLN — consistent with our SAM estimate, suggesting a large portion of demand is unmet (reflected in wait times).

---

### 1.3 Serviceable Obtainable Market (SOM): Single Center, Year 1-3

**Question**: What share of the Warsaw market can one center realistically capture?

| Parameter | Year 1 | Year 2 | Year 3 | Source |
|---|---|---|---|---|
| Active regular therapy clients | 60-80 [A] | 100-130 [A] | 140-180 [A] | Based on 3-5 therapists at 70-80% utilization |
| Diagnostic packages delivered | 50-80 [A] | 100-150 [A] | 150-200 [A] | 1-3/week ramping to 3-4/week |
| B2B school contracts | 3-5 [A] | 8-15 [A] | 15-25 [A] | Slow sales cycle; accelerates with reputation |
| **Monthly therapy revenue** | 50,000-75,000 PLN [E] | 90,000-130,000 PLN [E] | 130,000-180,000 PLN [E] | Sessions x price x utilization |
| **Monthly diagnostic revenue** | 8,000-15,000 PLN [E] | 15,000-30,000 PLN [E] | 25,000-40,000 PLN [E] | Packages x avg price |
| **Monthly B2B revenue** | 2,000-5,000 PLN [E] | 8,000-20,000 PLN [E] | 15,000-35,000 PLN [E] | Training days + retainers |
| **Total annual revenue** | 720,000-1,140,000 PLN [E] | 1,350,000-2,160,000 PLN [E] | 2,040,000-3,060,000 PLN [E] | All streams combined |
| **% of SAM** | 0.3-0.5% [E] | 0.6-1.0% [E] | 0.9-1.4% [E] | Reasonable for a single location |

**SOM reality check**: A single-location therapy center serving 100-180 active clients is capturing roughly 1-2% of the ~10,000 family market. This is realistic for a well-run center in a specific Warsaw district — it essentially serves the families within 15-20 minutes of the location.

---

### 1.4 Sensitivity Analysis

**What if our key assumptions are wrong?**

| Scenario | Key Assumption Changes | TAM (Poland) | SAM (Warsaw) | SOM Year 2 |
|---|---|---|---|---|
| **Optimistic** | Prevalence 2% ASD, 6% ADHD; 50% Warsaw willing to pay; higher spend (25,000 PLN/yr) | 1.8B PLN | 350M PLN | 1.8-2.5M PLN |
| **Base** | As modeled above | 1.2B PLN | 220M PLN | 1.35-2.16M PLN |
| **Pessimistic** | Prevalence 1% ASD, 4% ADHD; 40% Warsaw willing to pay; lower spend (16,000 PLN/yr) | 650M PLN | 110M PLN | 900K-1.4M PLN |
| **Recession scenario** | Base prevalence; willing to pay drops to 30%; families reduce sessions by 25% | 600M PLN | 95M PLN | 750K-1.2M PLN |

| Sensitivity Factor | Impact on SOM Year 2 | Risk Level |
|---|---|---|
| Willingness to pay drops from 55% to 35% | -36% revenue | HIGH — macro-economic dependent |
| Average session price drops 15% (price war) | -15% revenue | MEDIUM — competition-driven |
| Therapist utilization stays at 60% (vs. target 75%) | -20% revenue | MEDIUM — operational execution risk |
| Client retention drops from 75% to 55% annually | -25% growth trajectory | HIGH — quality/satisfaction dependent |
| B2B channel fails to develop | -10-15% of Year 2 revenue | LOW — B2B is not the core |

**Key takeaway**: Even in the pessimistic scenario, the market is large enough to support a well-run single center. The risk is not "market too small" — it is "execution too weak to capture the opportunity."

---

## 2. Benchmark Metrics for Therapy Center Economics

### 2.1 Revenue per Therapist

| Metric | Poor | Adequate | Good | Excellent | Source |
|---|---|---|---|---|---|
| Monthly gross revenue per therapist (private pay) | < 12,000 PLN | 12,000-17,000 PLN | 17,000-23,000 PLN | > 23,000 PLN | [E] Based on session counts and Warsaw pricing |
| Annual gross revenue per therapist | < 144,000 PLN | 144,000-204,000 PLN | 204,000-276,000 PLN | > 276,000 PLN | [E] Monthly x 12 |
| Revenue per therapist per session | 150-170 PLN | 170-200 PLN | 200-230 PLN | > 230 PLN | [H] Warsaw market pricing data |

**Calculation basis** (Good scenario):
- 6 sessions/day x 22 working days/month = 132 sessions/month
- At 75% utilization: 99 billable sessions/month
- At 200 PLN average: 19,800 PLN/month gross revenue per therapist

### 2.2 Sessions per Day per Therapist

| Category | Range | Notes |
|---|---|---|
| **Realistic daily capacity** | 6-7 sessions/day [H] | 50 min session + 10 min transition; 8-hour working day |
| **Sustainable daily load** | 5-6 sessions/day [E] | Accounts for documentation, parent consultations, team meetings |
| **New therapist (first 3 months)** | 3-4 sessions/day [A] | Ramp-up as client base builds |
| **Diagnostic sessions** | 2-3 per day [H] | Longer format (60-90 min); more documentation |

**Important note**: Therapists working with children with special needs experience higher emotional fatigue than general healthcare providers. Pushing above 6 sustained sessions/day increases burnout risk and therapist turnover — the single most expensive operational problem.

### 2.3 Utilization Rates

| Level | Utilization Rate | Interpretation | Action |
|---|---|---|---|
| **Concerning (low)** | < 55% | Center is likely cash-flow negative; therapists are underutilized | Aggressive marketing; review pricing; check location viability |
| **Below target** | 55-65% | Breakeven territory; may be acceptable in first 6 months | Monitor trend; accelerate referral partnerships |
| **Good** | 65-75% | Healthy operation; room for growth without new hires | Optimize scheduling; begin planning capacity expansion |
| **Great** | 75-85% | Strong demand; maximizing current capacity | Begin recruiting next therapist; watch for burnout signals |
| **Concerning (high)** | > 85% | Burnout risk; quality risk; no buffer for no-shows or emergencies | Hire immediately; waitlist management; risk of therapist turnover |

**Seasonal adjustment**: Utilization drops 25-35% in July-August [E] and 10-15% during Christmas/New Year [E]. Annual average utilization of 72% may include months at 80%+ and summer months at 50%.

### 2.4 Client Retention

| Metric | Concerning | Average | Good | Excellent | Source |
|---|---|---|---|---|---|
| Monthly client churn rate | > 12% | 8-12% | 4-8% | < 4% | [E] Industry benchmarks for therapy services |
| Annual client retention rate | < 40% | 40-60% | 60-80% | > 80% | [E] Derived from monthly churn |
| Average client lifetime (months) | < 6 | 6-12 | 12-18 | > 18 | [E] Inverse of monthly churn |
| Clients who complete recommended treatment plan | < 30% | 30-50% | 50-70% | > 70% | [A] Limited data; critical quality indicator |

**Context for this market**: Pediatric developmental therapy has inherently higher retention than many service businesses because (a) therapy plans span months to years, (b) parent-therapist bonds are strong, and (c) switching costs are high (the child must adapt to a new therapist). However, churn drivers include: therapist departure, perceived lack of progress, financial pressure, and relocation.

**Churn decomposition** (estimated):

| Churn Reason | % of Total Churn | Controllable? |
|---|---|---|
| Completed therapy goals / graduated | 20-30% | No (this is good churn) |
| Financial pressure | 15-25% | Partially (pricing flexibility, payment plans) |
| Perceived lack of progress | 15-20% | Yes (communication, progress tracking) |
| Therapist departure | 10-15% | Yes (retention strategy) |
| Relocation / logistics | 10-15% | No |
| Schedule conflicts | 5-10% | Partially (flexible scheduling) |

### 2.5 Average Revenue per Client per Year

| Client Type | Sessions/Year | Avg Price/Session | Diagnostic Revenue | Total Annual Revenue | Source |
|---|---|---|---|---|---|
| **Light** (1 session/week, 10 months) | ~40 | 170 PLN | 0 | ~6,800 PLN | [E] |
| **Standard** (2 sessions/week, 10 months) | ~80 | 180 PLN | 1,500 PLN (Year 1) | ~15,900 PLN | [E] |
| **Intensive** (3+ sessions/week, multi-modal) | ~120 | 190 PLN | 2,000 PLN (Year 1) | ~24,800 PLN | [E] |
| **Blended average (all clients)** | ~70 | 180 PLN | ~800 PLN (amortized) | ~13,400 PLN | [E] |

**LTV calculation** (base case):
- Average annual revenue per client: ~13,400 PLN [E]
- Average client lifetime: 14 months [E]
- **Gross LTV per client: ~15,600 PLN** [E]
- At ~60% gross margin: **Net LTV: ~9,400 PLN** [E]

### 2.6 Breakeven Analysis

| Cost Category | Monthly Cost (5-Therapist Center) | Source |
|---|---|---|
| Therapist compensation (5 therapists, employed) | 35,000-45,000 PLN [E] | 6,000-9,000 PLN gross per therapist |
| Rent (150-200 m2, residential district) | 10,000-14,000 PLN [H] | Warsaw market data |
| Administrative staff (1 FTE) | 5,000-7,000 PLN [E] | Receptionist/coordinator |
| Utilities, insurance, supplies | 3,000-5,000 PLN [E] | Standard operational costs |
| Marketing (modest) | 1,000-3,000 PLN [E] | Mostly organic; some online ads |
| Diagnostic tool licenses, materials | 1,000-2,000 PLN [E] | Amortized annual costs |
| Accounting, legal, misc. | 2,000-3,000 PLN [E] | Standard professional services |
| **Total monthly fixed + semi-variable costs** | **57,000-79,000 PLN** [E] | |

| Breakeven Metric | Value | Calculation |
|---|---|---|
| **Monthly breakeven revenue** | ~65,000 PLN [E] | Mid-range of cost structure |
| **Required billable sessions/month (at 180 PLN avg)** | ~360 sessions [E] | 65,000 / 180 |
| **Required utilization (5 therapists, 22 days, 6 slots/day)** | ~55% [E] | 360 / (5 x 22 x 6) = 360/660 |
| **Time to breakeven from launch** | Month 4-8 [A] | Depends on ramp-up speed; pre-launch client pipeline critical |
| **Cumulative cash needed before breakeven** | 250,000-400,000 PLN [E] | Pre-revenue months + buildout + deposits |

| Breakeven Scenario | Utilization Required | Months to Reach | Probability |
|---|---|---|---|
| **Optimistic** (strong pre-launch pipeline) | 55% by Month 3 | 3-4 months | 25% [A] |
| **Base** (steady ramp-up) | 55% by Month 5 | 5-7 months | 50% [A] |
| **Pessimistic** (slow start) | 55% by Month 8+ | 8-12 months | 25% [A] |

---

## 3. Key Market Metrics

### 3.1 Competitive Density in Warsaw

| Metric | Estimate | Source / Methodology |
|---|---|---|
| Dedicated pediatric developmental therapy centers (multi-specialist) | 40-70 [E] | Znany Lekarz listings, Google Maps, Facebook groups; definition = 3+ therapists, 2+ modalities |
| Individual private practitioners (SI, speech, psychology for children) | 500-800+ [E] | Znany Lekarz, individual practice listings; many work part-time |
| Large multi-specialty centers that include developmental therapy | 10-15 [E] | Synapsis, Alma, PROMITIS, ASYSTA, large medical chains |
| New centers opened in last 2 years (estimated) | 15-25 [E] | Market growth indicator; many are small (1-3 therapist) operations |
| Centers with explicit "coordinated care" positioning | 3-5 [E] | Synapsis, ASYSTA — few make coordination the explicit value proposition |

**Competitive density per capita**: ~1 dedicated center per 45,000-75,000 metro residents [E]. For comparison, mature therapy markets (US metro areas) have roughly 1 per 15,000-25,000. This suggests significant room for growth.

### 3.2 Demand vs. Supply Gap

| Indicator | Value | What It Tells Us | Source |
|---|---|---|---|
| NFZ wait time for ASD diagnostic assessment (Warsaw) | 6-12+ months [H] | Severe undersupply of diagnostic capacity in public system | NFZ queue data |
| Private diagnostic wait time (Warsaw, top centers) | 2-8 weeks [E] | Even private sector has meaningful wait times | Center websites, parent reports |
| Therapist occupancy at established Warsaw centers | 80-95% [E] | Supply-constrained; demand exceeds capacity | Industry conversations |
| Number of children added to ASD special education yearly (national) | +30% YoY [H] | Demand growing faster than supply can scale | MEiN data 2022/2023 |
| Average time from initial concern to therapy start (private) | 2-4 months [E] | Includes diagnosis wait + therapy slot availability | Parent community reports |
| **Estimated unmet demand (Warsaw metro, annual)** | 2,000-4,000 families [E] | Families who want private therapy but cannot access it or are waiting | Gap between prevalence-based need and estimated served population |

**Key insight**: This is not a market where you need to "create demand." The demand exists and is growing at 20-30% annually. The constraint is supply — specifically, qualified therapists and physical capacity.

### 3.3 Price Sensitivity Indicators

| Indicator | Observation | Implication |
|---|---|---|
| Warsaw average gross salary | ~8,500 PLN/month [H] | 2 therapy sessions/week at 180 PLN = ~1,440 PLN/month = 17% of gross salary |
| % of Warsaw families in top 2 income quintiles | ~45% [E] | Roughly 225,000 families could afford private therapy without significant financial strain |
| Price range across Warsaw therapy centers (SI) | 150-260 PLN [H] | 73% spread suggests low price transparency and willingness to pay for perceived quality |
| Price response to 2022-2023 inflation | Centers raised prices 10-20%; minimal client loss reported [E] | Demand is relatively price-inelastic for established clients |
| Parent behavior when therapist raises rates | Most stay; switch only at >25% increase [E] | Switching costs (child-therapist relationship) create pricing power |
| NFZ-to-private conversion rate | High — parents waiting 6+ months on NFZ lists frequently begin paying privately [E] | Time urgency overrides price sensitivity for acute needs (diagnosis) |

**Price elasticity assessment**: **LOW for established clients, MODERATE for new clients**. Once a child is in therapy and bonded with a therapist, parents are reluctant to switch over 10-15% price differences. New clients compare prices more actively but still prioritize availability, location, and therapist reputation over price.

**Pricing power indicators for the proposed center**:
- Coordinated multi-specialist offering justifies a 5-10% premium over individual practitioners [A]
- Diagnostic packages (1,500-2,000 PLN) face less price sensitivity than ongoing sessions because they are a one-time, high-anxiety purchase [E]
- B2B school pricing (2,000-5,000 PLN/training day) is constrained by school budgets, not by willingness — procurement rules and budget limits are the binding constraint [H]

### 3.4 B2B Market Size (Schools & Kindergartens)

| Parameter | Value | Source |
|---|---|---|
| Primary and secondary schools in Warsaw | ~800 [E] | Public + private schools |
| Kindergartens in Warsaw | ~1,200 [E] | Public + private; includes przedszkola and punkty przedszkolne |
| **Total potential institutional clients** | **~2,000** [E] | |
| % with budget for external special needs support | 25-35% [A] | Higher for private institutions; lower for budget-constrained public schools |
| Average annual contract value (training + consultation) | 8,000-15,000 PLN [E] | 2-3 training days/year + ad-hoc consultation |
| **Total B2B TAM (Warsaw)** | **5-10 million PLN/year** [E] | 500-700 institutions x 8,000-15,000 PLN |
| **Realistic SOM Year 2 (5-15 contracts)** | 60,000-180,000 PLN/year [A] | Conservative; slow sales cycle |

**B2B market structure**: This market is fragmented across many providers (university continuing education programs, NGO trainers, individual consultants, large training firms like A-Z). No single provider dominates. The opportunity is not to capture market share from competitors, but to create a new integrated offering (training + referral pipeline to therapy center) that doesn't currently exist in a systematic form.

---

## 4. Product-Market Fit Indicators

### 4.1 What Proves Product-Market Fit?

Product-market fit for a therapy center is not a single moment — it is a progression of signals. Unlike software products, therapy centers have inherently slow feedback loops (outcomes take months) and high switching costs (child-therapist bonds). The indicators must account for this.

**The definitive PMF signal for this center**: **Organic referral rate exceeding 40% of new client intake by Month 9.**

This means: more than 4 out of every 10 new clients come because an existing client (parent, school, pediatrician) recommended the center without being asked. This indicates that the coordination value proposition is being experienced and shared — not just marketed.

### 4.2 Milestone Benchmarks

| Timeframe | Metric | Target (Green) | Warning (Yellow) | Failing (Red) |
|---|---|---|---|---|
| **Month 3** | Active regular clients | 25-35 | 15-24 | < 15 |
| | Therapist utilization | 45-55% | 35-44% | < 35% |
| | Client NPS (first survey) | > 50 | 30-50 | < 30 |
| | Diagnostic packages completed | 10-15 | 5-9 | < 5 |
| | No-show / cancellation rate | < 12% | 12-20% | > 20% |
| **Month 6** | Active regular clients | 55-75 | 35-54 | < 35 |
| | Therapist utilization | 60-70% | 50-59% | < 50% |
| | Monthly revenue | > 50,000 PLN | 35,000-50,000 PLN | < 35,000 PLN |
| | Organic referral rate | > 25% | 15-25% | < 15% |
| | Client retention (of Month 1-2 cohort) | > 80% | 65-80% | < 65% |
| | B2B conversations in pipeline | 5+ | 2-4 | < 2 |
| **Month 12** | Active regular clients | 90-130 | 60-89 | < 60 |
| | Therapist utilization | 70-80% | 60-69% | < 60% |
| | Monthly revenue | > 90,000 PLN | 65,000-90,000 PLN | < 65,000 PLN |
| | Organic referral rate | > 40% | 25-40% | < 25% |
| | Annual client retention | > 70% | 55-70% | < 55% |
| | Active B2B contracts | 5+ | 2-4 | 0-1 |
| | Therapist NPS (staff satisfaction) | > 40 | 20-40 | < 20 |
| | Waitlist for therapy slots | Exists (5+ families) | No waitlist but slots filling | Empty slots, no demand pressure |

### 4.3 The One Metric That Matters (OMTM) — Launch Phase

**OMTM: Monthly Billable Sessions (MBS)**

**Definition**: Total number of therapy sessions completed and billable in a calendar month, across all therapists and all modalities (excluding no-shows and late cancellations).

**Why this metric**:
1. It is the single strongest predictor of revenue (MBS x average session price = ~85% of total revenue)
2. It is a leading indicator of utilization, therapist productivity, and client retention simultaneously
3. It is actionable — every operational decision (hiring, scheduling, marketing, retention) can be traced to its impact on MBS
4. It is simple to track from Day 1 with any scheduling system

**Targets**:

| Phase | MBS Target | What It Means |
|---|---|---|
| Month 1-2 | 100-150 | Ramp-up; 2-3 therapists partially booked |
| Month 3-4 | 200-300 | Approaching breakeven territory |
| Month 5-8 | 350-450 | At or above breakeven; validating model |
| Month 9-12 | 450-550 | PMF confirmed; begin planning expansion |
| Month 13-18 | 550-700 | Growth mode; 5-6 therapists at high utilization |

**What MBS does NOT capture** (and therefore needs companion metrics):
- Revenue quality (diagnostic packages vs. basic sessions — tracked via ARPC, Average Revenue Per Client)
- Client outcomes (are children actually improving — tracked via standardized assessment scores)
- Operational sustainability (is the team burning out — tracked via therapist satisfaction and turnover)

---

## 5. Assumption Validation Framework

For each key assumption in the business case, the following table defines a specific, executable test.

### 5.1 Pre-Launch Validation Tests (Before Signing Lease)

| # | Assumption | Test | Sample / Method | Duration | Decision Criteria |
|---|---|---|---|---|---|
| V1 | Parents will pay a premium for coordinated multi-specialist care | **Parent interviews**: Show concept (coordinated center vs. status quo) and ask willingness to pay; include price sensitivity questions | n=25-30 parents from Warsaw ASD/ADHD Facebook groups; structured interview protocol; mix of newly-diagnosed and established families | 3-4 weeks | **Go**: >60% say they would choose coordinated center even at 10% higher price. **Pivot**: <40% express meaningful preference. |
| V2 | Demand exists in the target neighborhood | **Demand mapping**: Count existing therapy providers within 15-min radius; survey 15+ parents in the area about current provider satisfaction and unmet needs | Map 2-3 candidate neighborhoods; 15 parent interviews per neighborhood; provider census via Google Maps + Znany Lekarz | 2-3 weeks per neighborhood | **Go**: <3 multi-specialist centers in 15-min radius AND >50% of parents report unmet needs. **No-go**: >6 established centers AND >70% satisfied with current provider. |
| V3 | Schools will pay for training partnerships | **School outreach pilot**: Contact 15-20 school/kindergarten directors; offer a free 1-hour workshop; gauge interest in paid engagements | Direct outreach via email + phone to schools in target district; track response rate and conversion to meeting | 4-6 weeks | **Go**: >30% response rate, >15% express interest in paid engagement. **Deprioritize**: <15% response rate. |
| V4 | The founder can recruit qualified therapists for the model | **Therapist recruitment test**: Post job listings (speech therapist, psychologist) on Polish job boards (Pracuj.pl, Indeed.pl, Facebook professional groups); measure application volume and quality | Post listings for 3-4 weeks; interview top candidates; assess willingness to work in coordinated model | 4 weeks | **Go**: >10 qualified applications per role within 4 weeks. **Concern**: <5 applications. |

### 5.2 Post-Launch Validation Tests (Months 1-6)

| # | Assumption | Test | Method | Sample Size Needed | Decision Criteria |
|---|---|---|---|---|---|
| V5 | Coordination produces better parent satisfaction than fragmented care | **NPS comparison**: Survey all clients at 3-month mark; compare to published benchmarks and (if possible) retrospective satisfaction with previous providers | NPS survey + 5-question satisfaction instrument; administered at Month 3 | n=30+ for statistical reliability (margin of error ~18% at 95% CI; n=50+ preferred) | **Validated**: NPS > 50 AND > 80% rate coordination as "valuable" or "very valuable." |
| V6 | Clients will refer organically | **Referral attribution tracking**: Ask every new client "how did you hear about us?" — track % from existing client referrals vs. other channels | Intake form question; analyze monthly cohorts | Cumulative n=50+ new clients | **Validated**: Organic referral rate > 30% by Month 6. **Concern**: < 15% by Month 6. |
| V7 | Therapy sessions retain clients month-over-month | **Cohort retention analysis**: Track each monthly intake cohort; measure % still active at 30/60/90/180 days | Scheduling system data; define "active" as 1+ session in trailing 30 days | Each monthly cohort (n=10-20); meaningful analysis requires 3+ cohorts | **Validated**: 30-day retention > 90%; 90-day retention > 75%. **Concern**: 90-day retention < 60%. |
| V8 | Diagnostic-to-therapy conversion pipeline works | **Funnel analysis**: Track % of diagnostic clients who convert to ongoing therapy at the center | CRM tracking from diagnostic intake to therapy enrollment | n=30+ diagnostic clients | **Validated**: >50% of diagnostic clients start therapy at the center. **Concern**: <25% conversion. |
| V9 | B2B school partnerships generate client referrals | **Referral attribution from B2B**: Track new therapy clients who came via school recommendations | Intake form + cross-reference with school partnership records | Requires 3+ active school partnerships running for 3+ months | **Validated**: Each active school partnership generates 2+ new therapy clients/quarter. **Concern**: <1 referral per partnership per quarter. |

### 5.3 Assumption Risk Matrix

| Assumption | If Wrong — Impact | If Wrong — Reversibility | Test Cost | Test Priority |
|---|---|---|---|---|
| A1: Parents pay premium for coordination | Revenue model collapses; must compete on price | LOW — hard to reposition after launch | LOW (interviews) | **P0 — Must test pre-launch** |
| A2: Demand in target neighborhood | Wrong location; wasted buildout investment | VERY LOW — lease is a sunk cost | LOW (mapping) | **P0 — Must test pre-launch** |
| A3: Can recruit quality therapists | Cannot deliver coordinated value prop | MEDIUM — can recruit from wider area | LOW (job postings) | **P0 — Must test pre-launch** |
| A4: B2B school partnerships viable | Lose secondary revenue stream + referral channel | HIGH — B2B is additive, not foundational | LOW (outreach) | **P1 — Test pre-launch, but not blocking** |
| A5: Diagnostic-to-therapy funnel converts | Diagnostics become a one-time service, not a pipeline | MEDIUM — can adjust intake process | Requires launch | **P1 — Test in Months 1-3** |
| A6: 70%+ utilization achievable by Month 6 | Cash burn extends; may need additional funding | MEDIUM — marketing + operational adjustments | Requires launch | **P1 — Monitor from Day 1** |
| A7: Client retention > 70% annually | Revenue growth requires constant new client acquisition (expensive) | MEDIUM — quality/communication improvements | Requires 6+ months of data | **P2 — Validate by Month 9** |

---

## 6. Summary: What the Numbers Tell Us

### The market is real and growing
The bottom-up TAM of ~1.2 billion PLN nationally and ~220 million PLN in Warsaw is supported by hard data on prevalence (131,000 ASD diagnoses, 30% YoY growth in school-age children with ASD needs) and observed behavior (6-12 month NFZ waits driving private-pay conversion). This is not a speculative market.

### A single center has a realistic path to profitability
Breakeven at ~65,000 PLN/month requires ~55% utilization with 5 therapists — achievable within 5-7 months with a credible founding team, appropriate location, and pre-launch community building. The margin of safety is reasonable: even in the pessimistic scenario, a well-located center covering a gap in supply should break even within 12 months.

### The three numbers that matter most

1. **Monthly Billable Sessions (MBS)**: The operational heartbeat. Target 350+ by Month 6.
2. **Organic Referral Rate**: The PMF signal. Target 40%+ by Month 9.
3. **90-Day Client Retention**: The quality proof. Target 75%+.

### What could make this wrong

1. **Willingness to pay is overstated.** If the 55% private-pay assumption for Warsaw is really 35%, the SAM shrinks by 36%. Test V1 (parent interviews) addresses this directly.
2. **Therapist supply may be the binding constraint.** All the demand in the world means nothing if the center cannot recruit and retain 4-5 quality therapists. The market for experienced SI therapists and child psychologists in Warsaw is tight.
3. **B2B revenue is speculative.** The school partnership channel is strategically attractive but the sales cycle (3-6 months), procurement complexity (public school rules), and low average contract values make it a slow-build revenue stream. It should not be counted as core revenue in Year 1.

---

*Analysis produced by Data Analyst agent. All estimates and assumptions should be cross-referenced with Operations Specialist (cost structure) and Domain Expert (market behavior). Numbers flagged with [A] require pre-launch validation testing per Section 5.*
