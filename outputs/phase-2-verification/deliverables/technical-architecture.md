# PropVerify — Technical Architecture

**Version**: 1.1 (Post-Challenge Revision)
**Author**: Systems Architect Agent
**Phase**: 2 — Verification & Incentive Design
**Date**: 2026-02-23

---

## 1. System Overview

### 1.1 High-Level Architecture Diagram

```
┌─────────────────────────────────────────────────────────────────────────────────┐
│                              CLIENTS                                             │
│                                                                                  │
│  ┌──────────────┐   ┌──────────────┐   ┌──────────────┐   ┌──────────────┐     │
│  │ Mobile Web   │   │ Desktop Web  │   │ B2B Portal   │   │ Discord Bot  │     │
│  │ (PWA)        │   │ (SPA)        │   │ (Firm Admin) │   │ (Community)  │     │
│  └──────┬───────┘   └──────┬───────┘   └──────┬───────┘   └──────┬───────┘     │
│         │                  │                   │                  │              │
└─────────┼──────────────────┼───────────────────┼──────────────────┼──────────────┘
          │                  │                   │                  │
          ▼                  ▼                   ▼                  ▼
┌─────────────────────────────────────────────────────────────────────────────────┐
│                              CDN / EDGE LAYER                                    │
│  ┌───────────────────────────────────────────────────────────────────────┐       │
│  │  Cloudflare (CDN, WAF, DDoS protection, edge caching, image optim)  │       │
│  └───────────────────────────────────────────────────────────────────────┘       │
└────────────────────────────────────┬────────────────────────────────────────────┘
                                     │
          ┌──────────────────────────┴──────────────────────────┐
          ▼                                                      ▼
┌─────────────────────────┐                           ┌─────────────────────────┐
│   PUBLIC API GATEWAY    │                           │    B2B API GATEWAY      │
│                         │                           │                         │
│  /api/v1/firms          │                           │  /b2b/v1/analytics      │
│  /api/v1/rules          │                           │  /b2b/v1/listings       │
│  /api/v1/comparisons    │                           │  /b2b/v1/verification   │
│  /api/v1/payouts        │                           │  /b2b/v1/reports        │
│  /api/v1/users          │                           │                         │
│  /api/v1/reviews        │                           │  (NO access to trust    │
│  /api/v1/trust-scores   │                           │   score computation)    │
│                         │                           │                         │
│  Auth: JWT + API key    │                           │  Auth: API key + mTLS   │
└───────────┬─────────────┘                           └───────────┬─────────────┘
            │                                                     │
            │              ┌────────────────────┐                 │
            │              │   AUTH SERVICE      │                 │
            │              │                     │                 │
            │              │  - User auth (JWT)  │                 │
            │              │  - Firm auth (keys) │                 │
            │              │  - Role-based ACL   │                 │
            │              │  - OAuth 2.0        │                 │
            │              └─────────┬──────────┘                 │
            │                        │                            │
            ▼                        ▼                            ▼
┌─────────────────────────────────────────────────────────────────────────────────┐
│                           APPLICATION SERVICES                                   │
│                                                                                  │
│  ┌──────────────────┐  ┌──────────────────┐  ┌──────────────────┐              │
│  │  RULE ENGINE     │  │  VERIFICATION    │  │  FIRM PROFILES   │              │
│  │  SERVICE         │  │  SERVICE         │  │  SERVICE         │              │
│  │                  │  │                  │  │                  │              │
│  │  - Rule ingest   │  │  - Submission    │  │  - Firm CRUD     │              │
│  │  - Normalization │  │  - Validation    │  │  - Rule display  │              │
│  │  - Comparison    │  │  - Evidence      │  │  - Payout stats  │              │
│  │  - Change detect │  │    processing    │  │  - Reviews       │              │
│  │  - LLM-assisted  │  │  - Fraud checks  │  │  - Search/filter │              │
│  │    extraction    │  │  - API verify    │  │                  │              │
│  └────────┬─────────┘  └────────┬─────────┘  └────────┬─────────┘              │
│           │                     │                      │                        │
│  ┌──────────────────┐  ┌──────────────────┐  ┌──────────────────┐              │
│  │  TRUST SCORE     │  │  MONITORING      │  │  B2B ANALYTICS   │              │
│  │  SERVICE ██████  │  │  SERVICE         │  │  SERVICE         │              │
│  │  (ISOLATED)      │  │                  │  │                  │              │
│  │                  │  │  - Firm health   │  │  - Firm dashbd   │              │
│  │  - Score compute │  │  - Trend detect  │  │  - Competitor    │              │
│  │  - Read-only DB  │  │  - Alerts        │  │    benchmarks    │              │
│  │  - No B2B access │  │  - Change track  │  │  - Listing mgmt  │              │
│  │  - Audit log     │  │  - Payout timing │  │  - Payment/sub   │              │
│  │                  │  │                  │  │                  │              │
│  └────────┬─────────┘  └────────┬─────────┘  └────────┬─────────┘              │
│           │                     │                      │                        │
└───────────┼─────────────────────┼──────────────────────┼────────────────────────┘
            │                     │                      │
            ▼                     ▼                      ▼
┌─────────────────────────────────────────────────────────────────────────────────┐
│                              DATA LAYER                                          │
│                                                                                  │
│  ┌──────────────────────────────────────────────┐  ┌────────────────────────┐   │
│  │          PRIMARY DATABASE (PostgreSQL)        │  │  B2B DATABASE          │   │
│  │                                               │  │  (Separate instance)   │   │
│  │  firms, rules, normalized_rules, payouts,    │  │                        │   │
│  │  reviews, users, verifications, trust_scores  │  │  firm_subscriptions,   │   │
│  │                                               │  │  billing, analytics,   │   │
│  │  ████████████████████████████████████████████ │  │  enhanced_listings     │   │
│  │  █ TRUST SCORE TABLES: read-only replica    █ │  │                        │   │
│  │  █ for Trust Score Service. No write from   █ │  │  NO trust_scores      │   │
│  │  █ B2B path. Enforced at DB user level.     █ │  │  NO verification data │   │
│  │  ████████████████████████████████████████████ │  │  NO firm ratings       │   │
│  │                                               │  │                        │   │
│  └──────────────────────────────────────────────┘  └────────────────────────┘   │
│                                                                                  │
│  ┌──────────────────┐  ┌──────────────────┐  ┌──────────────────┐              │
│  │  Redis            │  │  Object Storage  │  │  Event Bus       │              │
│  │  (Cache + Queue)  │  │  (S3/R2)         │  │  (Redis Streams) │              │
│  │                   │  │                  │  │                  │              │
│  │  - Page cache     │  │  - Evidence      │  │  - Verification  │              │
│  │  - Session store  │  │    screenshots   │  │    events        │              │
│  │  - Rate limiting  │  │  - Rule PDFs     │  │  - Score refresh │              │
│  │  - Job queue      │  │  - Firm logos    │  │  - Alert trigger │              │
│  └──────────────────┘  └──────────────────┘  └──────────────────┘              │
│                                                                                  │
└─────────────────────────────────────────────────────────────────────────────────┘

Legend:
  ██████ = Isolation boundary (trust score firewall)
  B2B services have NO read or write access to trust score computation
  Trust Score Service has NO access to B2B payment/subscription data
```

### 1.2 Architecture Narrative

PropVerify is structured as a **modular monolith** (not microservices) with strict internal boundaries. At launch scale (0-100K users), a single deployable unit with clear module boundaries is simpler to operate, deploy, and debug than distributed services. The architecture has three hard boundaries:

1. **Public API vs. B2B API**: Separate API gateways with different authentication, rate limits, and data access patterns. Public API serves traders; B2B API serves prop firms.

2. **Trust Score Isolation**: The Trust Score Service reads from a **read-only replica** of verification and payout data. It has no network path to the B2B database. The B2B Analytics Service has no access to trust score computation inputs or outputs. This is enforced at the database user permission level and validated by automated integration tests.

3. **Day One vs. Day Two boundary**: The Rule Engine and Firm Profiles are Day One services (public data, no firm cooperation). The Verification Service and Monitoring Service are Day Two services (trader-submitted data, eventual API integrations). Both share the same database but are independently deployable modules.

### 1.3 Day One vs. Day Two Technical Boundary

```
                    DAY ONE (Launch)                    DAY TWO (6-12 months)
              ┌──────────────────────────┐      ┌──────────────────────────┐
              │                          │      │                          │
              │  Rule Engine Service     │      │  Verification Service    │
              │  Firm Profiles Service   │      │  Monitoring Service      │
              │  Basic Trust Scores      │      │  API Integration Layer   │
              │  (rule clarity only)     │      │  Full Trust Scores       │
              │  Search & Filter         │      │  (rules + payouts)       │
              │  User Accounts           │      │  Alerts & Dashboards     │
              │  Community Reviews       │      │  Discord Bot             │
              │                          │      │                          │
              │  Data: public rules,     │      │  Data: + trader-submitted│
              │  firm metadata,          │      │  evidence, API-verified  │
              │  user-submitted reviews  │      │  payouts, time-series    │
              │                          │      │  payout data             │
              └──────────────────────────┘      └──────────────────────────┘
```

Day One can ship with the Rule Engine, Firm Profiles, basic trust scores (rule clarity + community reviews), and search/filter. No verification pipeline, no API integrations, no monitoring alerts. The database schema includes Day Two tables from the start (empty but ready), so the transition is additive, not migratory.

---

## 2. Architecture Decision Records

### ADR-001: Modular Monolith over Microservices

- **Context**: PropVerify needs to ship quickly (6-18 month competitive window) with a small team (likely 2-4 engineers at launch). The system has clear domain boundaries (rules, verification, scoring, B2B) but low throughput requirements initially (target: <10K concurrent users at launch).

- **Options Considered**:
  1. **Microservices from day one**: Each domain as an independent deployable service with its own database. Full event-driven architecture.
  2. **Modular monolith**: Single deployable application with internal module boundaries, shared database (with access controls), clear interfaces between modules. Extract to services later if needed.
  3. **Serverless / functions-first**: Each API endpoint as a serverless function (AWS Lambda / Cloudflare Workers). Database as managed service.

- **Decision**: **Modular monolith** (Option 2).

- **Rationale**:
  - Microservices add operational complexity (service discovery, distributed tracing, eventual consistency) that is unjustified at launch scale. With 2-4 engineers, the overhead of managing 6+ services, their deployments, and inter-service communication would consume more time than building features.
  - Serverless has cold-start latency issues and makes local development harder. The verification pipeline involves multi-step stateful processing (image analysis, cross-referencing, scoring) that fits poorly in stateless functions.
  - A monolith with clear internal boundaries (Go interfaces / TypeScript module boundaries) allows extraction to services later if a specific module becomes a bottleneck. The Trust Score isolation boundary is enforced at the database level, not the network level, which works within a monolith.

- **Consequences**:
  - **Gain**: Faster development, simpler operations, easier debugging, lower infrastructure cost at launch.
  - **Give up**: Independent scaling of modules. If the Rule Engine gets 100x more traffic than Verification, both scale together.
  - **Risk accepted**: If PropVerify reaches 1M+ users, specific modules (search, rule comparison) may need extraction. This is a good problem to have and the module boundaries make extraction straightforward.

- **Reversibility**: **Medium**. Module boundaries are designed for extraction. The Trust Score database isolation (read-only replica) already behaves as a service boundary. Extracting the first service would take 2-4 weeks of engineering effort.

---

### ADR-002: PostgreSQL as Primary Datastore

- **Context**: PropVerify manages structured, relational data (firms, rules, payouts, reviews, users) with complex query patterns (multi-column filtering, rule comparison, time-series payout trends, full-text search). The trust score firewall requires fine-grained access control at the database level.

- **Options Considered**:
  1. **PostgreSQL**: Full relational database with JSONB for semi-structured data, pg_trgm for fuzzy text search, native read replicas, row-level security.
  2. **MongoDB**: Document store. Flexible schema for rule data that varies by firm. Easier to model firm rules as nested documents.
  3. **Supabase (PostgreSQL-as-a-service)**: PostgreSQL with built-in auth, real-time subscriptions, REST API auto-generation, row-level security. Reduces backend code.
  4. **PlanetScale (MySQL-compatible)**: Serverless MySQL with branching. Good for schema migrations. Limited compared to PostgreSQL for JSONB, full-text search, and access control granularity.

- **Decision**: **PostgreSQL** (Option 1), self-managed on a managed hosting service (AWS RDS or Neon for serverless Postgres). Supabase (Option 3) is a viable alternative if the team prefers a higher-abstraction starting point, but PostgreSQL gives more control over the trust score isolation boundary.

- **Rationale**:
  - Rule normalization data is inherently relational: a firm has many rules, each rule maps to a standardized category, categories have comparison semantics. MongoDB would require application-level joins for the core comparison feature.
  - PostgreSQL's JSONB handles the semi-structured aspect: raw rule text, firm-specific metadata, and evidence documents can be stored as JSONB columns within relational tables.
  - The trust score firewall requires **database-level user permissions**: the Trust Score Service connects as a read-only PostgreSQL role that cannot see the B2B schema. This is native in PostgreSQL (schemas + GRANT). MongoDB's access control is coarser.
  - Full-text search (for rule text, firm descriptions, reviews) is adequate via pg_trgm and tsvector for Day One volumes. If search becomes a bottleneck, add a dedicated search index (Meilisearch or Typesense) without changing the primary datastore.

- **Consequences**:
  - **Gain**: Strong consistency guarantees for financial data (payouts, verification records). Fine-grained access control for trust score isolation. Mature tooling and ecosystem. JSONB flexibility.
  - **Give up**: Schema migrations require more discipline than a document store. Some rule data is genuinely document-shaped and requires JSONB rather than clean relational modeling.
  - **Risk accepted**: If search traffic exceeds PostgreSQL's full-text capabilities (unlikely before 500K+ firms, we have 300-400), we add a search index.

- **Reversibility**: **Hard** (for the primary datastore). Database choices are the least reversible architectural decision. However, because the data model is relational and well-normalized, migration to another relational database would be straightforward. The more likely evolution is adding specialized stores (search index, time-series DB for payout trends) alongside PostgreSQL, not replacing it.

---

### ADR-003: Trust Score Firewall — Database-Level Isolation

- **Context**: PropVerify rates prop firms AND sells services to them. The trust score must be architecturally independent of whether a firm is a paying B2B customer. This is a hard requirement from Phase 1: "the scoring algorithm cannot access payment status." Perceived conflict of interest would destroy PropVerify's core value proposition.

- **Options Considered**:
  1. **Application-level separation**: Trust score computation code simply doesn't query the B2B tables. Enforced by code review and tests.
  2. **Database-level separation**: Trust score computation runs under a PostgreSQL role that has no GRANT on B2B tables. B2B services run under a role that has no GRANT on trust score tables. Two separate schemas, two separate connection strings.
  3. **Physical database separation**: Trust score data and B2B data live in entirely separate PostgreSQL instances. No network path between them.
  4. **Service-level separation**: Trust Score is a separate deployed service with its own database. B2B Analytics is a separate service with its own database. They share no infrastructure.

- **Decision**: **Database-level separation** (Option 2) at launch, with a clear upgrade path to **physical database separation** (Option 3) as the B2B business grows.

- **Rationale**:
  - Application-level separation (Option 1) is too weak. A single accidental JOIN or a new hire's query could cross the boundary. It's also not auditable — you can't prove to users or regulators that the systems are separate.
  - Physical separation (Option 3) is the ideal end-state but adds operational complexity at launch (two database instances, two backup strategies, two monitoring setups). At launch with 5-15 B2B customers, this is premature.
  - Service-level separation (Option 4) compounds with ADR-001's decision against microservices. It's the right choice at scale but wrong at launch.
  - Database-level separation via PostgreSQL schemas and roles provides a **cryptographically verifiable boundary**: the trust_score_reader role literally cannot execute `SELECT * FROM b2b.firm_subscriptions`. This is logged, auditable, and testable.

- **Implementation**:
  ```
  PostgreSQL Instance
  ├── Schema: public          (firms, rules, payouts, reviews, users, verifications)
  │   ├── Role: app_writer    (full CRUD — used by most services)
  │   └── Role: app_reader    (SELECT only — used by public API read paths)
  │
  ├── Schema: trust           (trust_scores, score_history, score_inputs, audit_log)
  │   ├── Role: trust_writer  (used ONLY by Trust Score Service batch job)
  │   └── Role: trust_reader  (SELECT only — used by Public API to serve scores)
  │
  └── Schema: b2b             (firm_subscriptions, billing, enhanced_listings, analytics)
      ├── Role: b2b_writer    (used by B2B Analytics Service)
      └── Role: b2b_reader    (SELECT only — used by B2B Portal)

  Firewall enforcement:
  - trust_writer has NO GRANT on b2b schema (cannot read payment status)
  - b2b_writer has NO GRANT on trust schema (cannot modify scores)
  - Automated CI test: attempt cross-schema query with each role, assert failure
  - Audit log: every trust score computation logged with inputs hash
  ```

- **Consequences**:
  - **Gain**: Verifiable, auditable separation. Can publish methodology AND enforcement mechanism ("our scoring database user literally cannot see payment data — here's the PostgreSQL role definition"). Strongest trust signal short of physical separation.
  - **Give up**: Single database instance is still a shared-fate failure point. A DBA with superuser access could theoretically cross the boundary.
  - **Risk accepted**: The DBA risk is mitigated by: (a) minimal superuser access (break-glass only), (b) audit logging of all superuser sessions, (c) publishing the role definitions as part of the methodology transparency page. Upgrade to physical separation when B2B revenue exceeds $500K/year.

- **Reversibility**: **Easy** to upgrade to physical separation (move the b2b schema to a separate instance). The application already uses separate connection strings per role.

---

### ADR-004: LLM-Assisted Rule Extraction with Human-in-the-Loop

- **Context**: The Day One product requires reading, normalizing, and maintaining rules for 50-100 prop firms. Each firm's rules page uses different terminology, structure, and formatting. Manual normalization by a content operations team works but is labor-intensive (estimated 2-4 hours per firm for initial normalization, 30 minutes per firm for change review). The UX Designer asked whether this can be partially automated.

- **Options Considered**:
  1. **Fully manual**: Content team reads each firm's rules, fills in a structured template. No automation.
  2. **LLM-assisted extraction with human review**: Use an LLM (GPT-4o / Claude) to parse firm rule pages into a structured schema. Human reviewer validates and corrects. Web scraper detects changes and triggers re-extraction.
  3. **Fully automated**: LLM extracts, normalizes, and publishes rules without human review.
  4. **Crowdsourced**: Traders submit rule interpretations, community validates.

- **Decision**: **LLM-assisted extraction with human review** (Option 2).

- **Rationale**:
  - Fully manual (Option 1) doesn't scale to 100 firms with ongoing change tracking. At 2-4 hours per firm for initial setup and 50 firms, that's 100-200 hours of content work before launch — feasible but slow.
  - Fully automated (Option 3) is too risky for a trust platform. If the LLM misinterprets a drawdown rule (e.g., confuses trailing vs. static), traders make decisions based on wrong data, and PropVerify's credibility is destroyed. Accuracy must be >99% for core rule attributes.
  - Crowdsourced (Option 4) has the cold-start problem and quality control issues.
  - LLM-assisted extraction reduces initial setup to 30-60 minutes per firm (LLM pre-fills 70-80% of fields correctly, human corrects the rest). Change detection via web scraper triggers re-extraction, and the human reviewer only needs to verify the diff. This is 3-4x faster than fully manual while maintaining accuracy.

- **Implementation**:
  ```
  Rule Extraction Pipeline:

  1. Web Scraper (daily)
     │  Scrape firm rules pages for 50-100 firms
     │  Detect changes (content hash diff)
     │  Store raw HTML + extracted text
     ▼
  2. LLM Extraction (on change detected)
     │  Prompt: "Extract the following rule attributes from this text:
     │   - max_daily_loss (%, basis: initial/balance/equity)
     │   - total_drawdown (%, type: static/trailing, timing: real-time/EOD)
     │   - weekend_holding (allowed/restricted/prohibited, conditions)
     │   - news_trading (allowed/restricted/prohibited, blackout_window)
     │   - profit_split (%, scaling_conditions)
     │   - [20+ more attributes in standardized schema]"
     │  Output: structured JSON
     ▼
  3. Confidence Scoring
     │  LLM outputs confidence per field (high/medium/low)
     │  Fields with confidence < high flagged for human review
     │  Fields where LLM output differs from previous value always flagged
     ▼
  4. Human Review Queue
     │  Content operator reviews flagged fields
     │  Approves, corrects, or marks as "ambiguous — needs community input"
     │  Approved changes published to database
     ▼
  5. Published Rules
     │  Normalized rules available via API and UI
     │  Change history preserved (firm changed rule X on date Y)
     │  "Last verified" timestamp displayed to users
  ```

- **Consequences**:
  - **Gain**: 3-4x faster rule normalization. Scalable to 100+ firms. Change detection keeps data fresh. LLM handles the tedious parsing; humans handle the judgment calls.
  - **Give up**: LLM API costs (~$0.05-0.20 per firm per extraction run; ~$5-20/month for 100 firms with daily change checks). Dependency on LLM provider availability.
  - **Risk accepted**: LLM hallucination on rule values. Mitigated by: mandatory human review of all new extractions, confidence scoring, diff-based review for updates, and community correction layer (Day Two).

- **Reversibility**: **Easy**. If LLM extraction proves unreliable, fall back to fully manual. The review queue and structured schema are the same either way.

---

### ADR-005: Next.js with Static Generation for Core Pages

- **Context**: PropVerify has a hard requirement for <200KB page weight on core comparison views, mobile-first design, and strong performance on low-bandwidth connections (2G/3G) for emerging market users in Nigeria, India, and SE Asia. The product must also rank well in search engines (SEO is the primary acquisition channel for Evaluator-segment users). Three distinct entry points (comparison tool, firm profile, monitoring dashboard) mean the application is page-oriented, not a single-page app.

- **Options Considered**:
  1. **Next.js (App Router)**: React-based framework with SSR, SSG, ISR. Strong SEO support. Large ecosystem.
  2. **Astro**: Content-focused framework, ships zero JS by default, islands architecture for interactive components. Excellent for content-heavy, low-JS sites.
  3. **SvelteKit**: Svelte-based framework with SSR/SSG. Smaller bundle sizes than React. Good performance.
  4. **Plain HTML + HTMX**: Server-rendered HTML with HTMX for interactivity. Minimal JavaScript. Fastest possible page loads.

- **Decision**: **Next.js with aggressive static generation** (Option 1), but with Astro (Option 2) as a strong alternative that could be reconsidered if the team is small and content-heavy.

- **Rationale**:
  - Next.js with SSG/ISR generates static HTML for firm profile pages and comparison pages — the primary SEO content. These pages can be served entirely from the CDN edge with <100KB weight if images are lazy-loaded and JS is minimized.
  - The monitoring dashboard (Marcus's use case) requires client-side interactivity (real-time alerts, chart updates) that benefits from React's component model.
  - Astro would be the better choice if PropVerify were purely a content site, but the Day Two interactive features (dashboard, verification submission flow, payout tracking) need more JS than Astro's islands model is optimized for.
  - HTMX (Option 4) is the lightest option but limits the interactivity needed for comparison tool filters and monitoring dashboards.
  - Hiring: React/Next.js developers are significantly easier to find than Astro or SvelteKit developers, which matters for a startup that needs to hire quickly.

- **Performance budget**:
  - Firm profile page (SSG): <100KB HTML + CSS + critical JS. Images lazy-loaded.
  - Comparison page (SSG with client-side filtering): <150KB initial, <200KB with filter JS loaded.
  - Monitoring dashboard (CSR): <300KB initial, acceptable because Marcus is on broadband.
  - All pages: Core Web Vitals LCP <2.5s on 3G, FID <100ms.

- **Consequences**:
  - **Gain**: SEO-optimized static pages for acquisition. CDN-cacheable core views. React ecosystem for interactive features. Easier hiring.
  - **Give up**: Larger JS runtime than Astro/HTMX. Must be disciplined about bundle size or the <200KB target will be missed.
  - **Risk accepted**: React's baseline JS overhead (~70-80KB gzipped) eats into the 200KB budget. Mitigated by: code splitting, dynamic imports for non-critical JS, and monitoring bundle size in CI (fail build if core page exceeds budget).

- **Reversibility**: **Hard**. Frontend framework choices are expensive to change. However, the backend API is framework-agnostic, so only the frontend layer would need replacement.

---

## 3. Component Inventory

| Component | Purpose | Technology | Build/Buy | Day 1 / Day 2 | Scaling Strategy |
|---|---|---|---|---|---|
| **Web Application** | Trader-facing UI: comparison, profiles, search, dashboard | Next.js 15 (App Router), React, Tailwind CSS | Build | Day 1 | CDN-cached static pages; ISR for dynamic data; code splitting |
| **Public API** | REST API for trader-facing features | Node.js (or Go) with Express/Hono | Build | Day 1 | Horizontal scaling behind load balancer; read replicas for DB |
| **B2B Portal** | Prop firm admin panel: analytics, listing management | Next.js (separate route group or subdomain) | Build | Day 1 (basic) | Same infrastructure as public app; lower traffic |
| **Auth Service** | User registration, login, JWT, OAuth | Auth.js (NextAuth) or Supabase Auth | Buy/OSS | Day 1 | Stateless JWT; session store in Redis |
| **Primary Database** | Firms, rules, payouts, reviews, users, verifications | PostgreSQL 16 (AWS RDS or Neon) | Buy (managed) | Day 1 | Read replicas; connection pooling (PgBouncer); vertical scaling |
| **B2B Database** | Subscriptions, billing, enhanced listings | PostgreSQL 16 (separate schema, same instance at launch) | Buy (managed) | Day 1 | Separate instance when B2B revenue > $500K/yr |
| **Cache Layer** | Page cache, session store, rate limiting, job queue | Redis (Upstash or ElastiCache) | Buy (managed) | Day 1 | Redis Cluster if needed; mostly read-heavy |
| **Object Storage** | Evidence screenshots, rule PDFs, firm logos | Cloudflare R2 or AWS S3 | Buy | Day 1 | Effectively infinite; pay-per-use |
| **CDN / Edge** | Static asset delivery, WAF, DDoS, edge caching | Cloudflare (Pro plan) | Buy | Day 1 | Global edge network; automatic scaling |
| **Rule Engine** | Rule ingestion, LLM extraction, normalization, comparison | Custom service (Node.js/Python) | Build | Day 1 | Batch processing; scales with firm count, not user count |
| **Web Scraper** | Monitor firm rule pages for changes | Custom (Playwright or Puppeteer) + cron | Build | Day 1 | Runs daily; 50-100 targets; minimal compute |
| **LLM Integration** | Rule text extraction and normalization | OpenAI API (GPT-4o) or Anthropic API (Claude) | Buy (API) | Day 1 | Pay-per-call; <$20/month at launch volume |
| **Verification Service** | Payout evidence submission, validation, fraud detection | Custom service | Build | Day 2 | Queue-based; scales with submission volume |
| **Evidence Processing** | Image analysis, metadata extraction, duplicate detection | Custom + cloud vision APIs | Build + Buy | Day 2 | Async processing via job queue |
| **Trust Score Engine** | Score computation, weighting, audit logging | Custom service (isolated module) | Build | Day 1 (basic) / Day 2 (full) | Batch recomputation; runs on schedule, not real-time |
| **Monitoring Service** | Firm health trends, payout timing analysis, alerts | Custom service | Build | Day 2 | Event-driven; scales with data volume |
| **Event Bus** | Async communication between modules | Redis Streams (upgrade to NATS or Kafka if needed) | Buy (managed Redis) | Day 1 | Redis Streams handles <10K events/sec; upgrade path clear |
| **Email / Notifications** | Transactional email, alert notifications, push | Resend (email) + OneSignal (push) | Buy | Day 1 | Pay-per-message; managed service |
| **Search** | Full-text search for firms, rules, reviews | PostgreSQL full-text (Day 1); Meilisearch (Day 2 if needed) | Build (Day 1) / Buy (Day 2) | Day 1 | PostgreSQL handles <1M documents; add Meilisearch for faceted search |
| **Analytics / Observability** | APM, error tracking, structured logging, metrics | Sentry (errors), Grafana Cloud (metrics/logs), PostHog (product analytics) | Buy | Day 1 | Managed services; scales with traffic |
| **Payments** | B2C subscriptions, B2B invoicing | Stripe | Buy | Day 1 | Fully managed; PCI-compliant |
| **Discord Bot** | Community integration: firm lookups, payout sharing | Custom (Discord.js) | Build | Day 2 | Single process; webhook-based |

---

## 4. Data Model

### 4.1 Core Entity Relationship Diagram

```
┌──────────────────┐       ┌──────────────────┐       ┌──────────────────┐
│      users       │       │      firms       │       │   firm_rules     │
├──────────────────┤       ├──────────────────┤       ├──────────────────┤
│ id (uuid)        │       │ id (uuid)        │       │ id (uuid)        │
│ email            │       │ name             │◄──────│ firm_id (fk)     │
│ display_name     │       │ slug             │       │ rule_category_id │
│ role (enum)      │       │ website_url      │       │ raw_value        │
│ segment (enum)   │       │ country          │       │ normalized_value │
│ is_verified      │       │ founded_date     │       │ value_json       │
│ verification_lvl │       │ platforms (jsonb) │       │ confidence       │
│ created_at       │       │ status (enum)    │       │ source (enum)    │
│ last_active_at   │       │ logo_url         │       │ last_verified_at │
└────────┬─────────┘       │ created_at       │       │ version          │
         │                 │ updated_at       │       │ extracted_by     │
         │                 └────────┬─────────┘       │ approved_by      │
         │                          │                 │ created_at       │
         │                          │                 └──────────────────┘
         │                          │
         │                          │                 ┌──────────────────┐
         │                          │                 │ rule_categories  │
         │                          │                 ├──────────────────┤
         │                          │                 │ id (uuid)        │
         │                          │                 │ name             │
         │                          │                 │ slug             │
         │                          │                 │ description      │
         │                          │                 │ comparison_type  │
         │                          │                 │ display_order    │
         │                          │                 └──────────────────┘
         │                          │
         │    ┌─────────────────────┼────────────────────┐
         │    │                     │                    │
         │    ▼                     ▼                    ▼
┌──────────────────┐  ┌──────────────────┐  ┌──────────────────┐
│    reviews       │  │    payouts       │  │  verifications   │
├──────────────────┤  ├──────────────────┤  ├──────────────────┤
│ id (uuid)        │  │ id (uuid)        │  │ id (uuid)        │
│ user_id (fk)     │  │ firm_id (fk)     │  │ payout_id (fk)   │
│ firm_id (fk)     │  │ user_id (fk)     │  │ user_id (fk)     │
│ rating (1-5)     │  │ amount_usd       │  │ type (enum)      │
│ title            │  │ currency         │  │ status (enum)    │
│ body             │  │ requested_at     │  │ evidence_url     │
│ is_verified      │  │ received_at      │  │ evidence_hash    │
│ helpful_count    │  │ payout_days      │  │ metadata (jsonb) │
│ created_at       │  │ method (enum)    │  │ reviewer_notes   │
│ updated_at       │  │ country          │  │ fraud_score      │
└──────────────────┘  │ verified (bool)  │  │ reviewed_by      │
                      │ verification_id  │  │ reviewed_at      │
                      │ created_at       │  │ created_at       │
                      └──────────────────┘  └──────────────────┘

                     TRUST SCHEMA (ISOLATED)
┌─────────────────────────────────────────────────────────────────┐
│                                                                  │
│  ┌──────────────────┐       ┌──────────────────┐               │
│  │  trust_scores    │       │  score_history    │               │
│  ├──────────────────┤       ├──────────────────┤               │
│  │ id (uuid)        │       │ id (uuid)         │               │
│  │ firm_id (fk)     │       │ trust_score_id    │               │
│  │ overall_score    │       │ overall_score     │               │
│  │ rule_clarity     │       │ component_scores  │               │
│  │ payout_reliability│      │ input_hash        │               │
│  │ operational_stab │       │ computed_at       │               │
│  │ support_quality  │       │ algorithm_version │               │
│  │ pending_delta    │       └──────────────────┘               │
│  │ score_phase(enum)│                                           │
│  │ data_confidence  │                                           │
│  │ sample_size      │       ┌──────────────────┐               │
│  │ algorithm_version│       │  score_audit_log  │               │
│  │ computed_at      │       ├──────────────────┤               │
│  │ updated_at       │       │ id (uuid)         │               │
│  └──────────────────┘       │ firm_id           │               │
│                              │ action            │               │
│                              │ old_score         │               │
│                              │ new_score         │               │
│                              │ inputs_snapshot   │               │
│                              │ reason            │               │
│                              │ created_at        │               │
│                              └──────────────────┘               │
│                                                                  │
└─────────────────────────────────────────────────────────────────┘

                     B2B SCHEMA (ISOLATED)
┌─────────────────────────────────────────────────────────────────┐
│                                                                  │
│  ┌──────────────────┐       ┌──────────────────┐               │
│  │ firm_subscriptions│      │ enhanced_listings │               │
│  ├──────────────────┤       ├──────────────────┤               │
│  │ id (uuid)        │       │ id (uuid)         │               │
│  │ firm_id (fk)     │       │ firm_id (fk)      │               │
│  │ plan (enum)      │       │ subscription_id   │               │
│  │ stripe_sub_id    │       │ featured (bool)   │               │
│  │ status (enum)    │       │ media_urls (jsonb) │              │
│  │ started_at       │       │ custom_content    │               │
│  │ expires_at       │       │ label ("Enhanced")│               │
│  │ amount_cents     │       │ active (bool)     │               │
│  │ currency         │       │ created_at        │               │
│  └──────────────────┘       └──────────────────┘               │
│                                                                  │
│  ┌──────────────────┐                                           │
│  │ b2b_analytics    │                                           │
│  ├──────────────────┤                                           │
│  │ id (uuid)        │                                           │
│  │ firm_id (fk)     │                                           │
│  │ metric_type      │                                           │
│  │ value (jsonb)    │                                           │
│  │ period_start     │                                           │
│  │ period_end       │                                           │
│  │ created_at       │                                           │
│  └──────────────────┘                                           │
│                                                                  │
└─────────────────────────────────────────────────────────────────┘
```

### 4.2 Key Data Model Decisions

1. **UUIDs as primary keys**: Prevents enumeration attacks (can't iterate through firm IDs), enables distributed ID generation for future service extraction. UUID v7 (time-ordered) for index performance.

2. **`firm_rules.value_json` (JSONB)**: Each rule category has different comparison semantics. "Max Daily Loss" is a percentage with a basis (initial balance vs. current balance). "Weekend Holding" is an enum with conditions. JSONB allows per-category structure while the `rule_category_id` provides the interpretation schema.

3. **`firm_rules.version` + history**: Every rule change is a new row (append-only), not an update. This provides a full audit trail of rule changes per firm — a Day One feature (Marcus needs to see "Firm B changed its drawdown rule on Jan 15").

4. **`verifications.evidence_hash`**: SHA-256 hash of the submitted evidence file. Enables duplicate detection and provides a tamper-evident record. If PropVerify integrates VCP in the future, this hash can be anchored to a Merkle tree.

5. **`trust_scores.input_hash`**: SHA-256 hash of all inputs used to compute the score. Anyone can verify that a given set of inputs produces the published score. Enables reproducibility auditing.

6. **`trust_scores.data_confidence`**: A score (0-1) indicating how much data backs the trust score. A firm with 500 verified payouts has high confidence; a firm with 3 has low. Displayed to users so they understand the score's reliability.

7. **Three-schema isolation**: `public`, `trust`, and `b2b` schemas with separate PostgreSQL roles enforce the firewall at the database level. No application code can bypass this.

---

## 5. API Boundaries and Integration Points

### 5.1 Public API (Trader-Facing)

```
Base: https://api.propverify.com/v1

Firms:
  GET    /firms                    List/filter firms (paginated)
  GET    /firms/:slug              Get firm profile (includes rules, scores)
  GET    /firms/:slug/rules        Get firm's normalized rules
  GET    /firms/:slug/payouts      Get firm's payout statistics (aggregated)
  GET    /firms/:slug/reviews      Get firm's reviews (paginated)

Comparisons:
  GET    /compare?firms=a,b,c      Side-by-side rule comparison (max 5 firms)
  GET    /compare/rules/:category  Compare specific rule across all firms

Trust Scores:
  GET    /trust-scores             List all firm trust scores
  GET    /trust-scores/:firm_slug  Get detailed trust score breakdown
  GET    /trust-scores/methodology Published scoring methodology

Search:
  GET    /search?q=...             Full-text search across firms and rules
  GET    /search/filter            Filtered firm search (instruments, budget, etc.)

Users (authenticated):
  POST   /auth/register            Create account
  POST   /auth/login               Login (JWT)
  GET    /me                       Current user profile
  PUT    /me                       Update profile

Reviews (authenticated):
  POST   /firms/:slug/reviews      Submit a review
  PUT    /reviews/:id              Edit own review
  DELETE /reviews/:id              Delete own review

Payouts (authenticated, Day Two):
  POST   /payouts                  Submit a payout record
  POST   /payouts/:id/verify      Submit verification evidence
  GET    /payouts/mine             My payout history

Alerts (authenticated, premium, Day Two):
  GET    /alerts                   My alert subscriptions
  POST   /alerts                   Subscribe to firm alerts
  DELETE /alerts/:id               Unsubscribe from alert
```

### 5.2 B2B API (Firm-Facing)

```
Base: https://b2b.propverify.com/v1
Auth: API key + mTLS (mutual TLS for production)

Analytics:
  GET    /analytics/overview       Firm's own performance metrics
  GET    /analytics/benchmarks     Anonymous competitor benchmarks
  GET    /analytics/sentiment      Trader sentiment about the firm
  GET    /analytics/payout-stats   Firm's payout statistics (own data)

Listings:
  GET    /listing                  Current listing status
  PUT    /listing                  Update enhanced listing content
  POST   /listing/media            Upload listing media

Verification:
  GET    /verification/status      Firm's verification status
  POST   /verification/apply       Apply for verification process
  POST   /verification/data        Submit data for verification audit

Billing:
  GET    /billing/subscription     Current subscription details
  GET    /billing/invoices         Invoice history
  POST   /billing/portal           Redirect to Stripe customer portal

CRITICAL: The B2B API has NO endpoints for:
  - Reading trust scores (firms see their score on the public site like everyone else)
  - Modifying trust scores
  - Accessing the scoring algorithm inputs or weights
  - Querying other firms' data (only own data)
```

### 5.3 External Integration Points

```
Outbound integrations (PropVerify calls external services):

  ┌──────────────────┐
  │  LLM APIs        │  Rule extraction (GPT-4o / Claude)
  │  (OpenAI/Claude) │  $0.05-0.20 per firm per extraction
  └──────────────────┘

  ┌──────────────────┐
  │  Stripe          │  B2C subscriptions + B2B billing
  │                  │  Webhook-driven payment events
  └──────────────────┘

  ┌──────────────────┐
  │  Cloudflare R2   │  Evidence file storage
  │  / AWS S3        │  Signed URLs for upload/download
  └──────────────────┘

  ┌──────────────────┐
  │  cTrader Open API│  Day Two: API-based payout verification
  │  MetaApi         │  Requires trader OAuth consent
  │  DXtrade API     │  Platform-dependent availability
  └──────────────────┘

  ┌──────────────────┐
  │  Web Scraping    │  Firm rule page monitoring
  │  (headless)      │  Daily change detection
  └──────────────────┘

  ┌──────────────────┐
  │  Email (Resend)  │  Transactional email
  │  Push (OneSignal)│  Mobile push notifications
  │  Discord API     │  Bot integration
  └──────────────────┘
```

### 5.4 B2B / B2C Separation in Practice

The separation is enforced at multiple levels:

| Layer | B2C (Trader) Path | B2B (Firm) Path | Firewall |
|---|---|---|---|
| **DNS** | api.propverify.com | b2b.propverify.com | Separate subdomains |
| **API Gateway** | Public API Gateway | B2B API Gateway | Separate route handlers |
| **Auth** | JWT (user tokens) | API key + mTLS | Different auth schemes |
| **Application** | Public services + Trust Score reader | B2B Analytics Service | Separate code modules |
| **Database** | `public` + `trust` schemas | `b2b` schema | Separate DB roles (GRANT) |
| **Billing** | Stripe (user subscriptions) | Stripe (firm subscriptions) | Separate Stripe products |

---

## 6. Verification Pipeline Architecture (Day Two)

### 6.1 Pipeline Flow

```
SUBMISSION                  VALIDATION                 SCORING
─────────────────────────────────────────────────────────────────

Trader submits        ┌─────────────────┐      ┌──────────────┐
payout evidence  ───► │ INTAKE          │ ───► │ AUTOMATED    │
                      │                 │      │ CHECKS       │
- Screenshot          │ - Validate file │      │              │
- Bank statement      │   format/size   │      │ - EXIF/meta  │
- API connection      │ - Virus scan    │      │   analysis   │
- Crypto TX hash      │ - Extract meta  │      │ - Duplicate  │
                      │ - Assign ID     │      │   detection  │
                      │ - Queue for     │      │ - Amount     │
                      │   processing    │      │   plausibility│
                      └─────────────────┘      │ - Date       │
                                                │   consistency│
                                                │ - Firm match │
                                                │ - Image      │
                                                │   tampering  │
                                                │   detection  │
                                                └──────┬───────┘
                                                       │
                                          ┌────────────┴────────────┐
                                          │                         │
                                   PASS (auto)              FLAGGED (manual)
                                          │                         │
                                          ▼                         ▼
                                   ┌──────────────┐      ┌──────────────┐
                                   │ AUTO-APPROVED │      │ MANUAL REVIEW│
                                   │              │      │ QUEUE        │
                                   │ Confidence   │      │              │
                                   │ > 0.9        │      │ Reviewer     │
                                   │              │      │ validates    │
                                   └──────┬───────┘      └──────┬───────┘
                                          │                      │
                                          ▼                      ▼
                                   ┌─────────────────────────────────┐
                                   │  VERIFIED PAYOUT RECORD         │
                                   │                                 │
                                   │  - Payout marked as verified    │
                                   │  - Evidence hash stored         │
                                   │  - Trust score recomputation    │
                                   │    triggered (async)            │
                                   │  - User reputation updated      │
                                   │  - Firm payout stats updated    │
                                   └─────────────────────────────────┘
```

### 6.2 Verification Types (Priority Order)

| Type | Mechanism | Confidence Level | Day 1 / Day 2 | Fraud Risk |
|---|---|---|---|---|
| **API-verified** | Trader grants OAuth access to cTrader/MetaApi; PropVerify reads account history directly | Highest | Day 2 | Low (data from platform) |
| **Crypto TX** | Trader provides blockchain transaction hash; PropVerify verifies on-chain | High | Day 2 | Low (on-chain is immutable) |
| **Bank statement** | Trader uploads redacted bank statement showing deposit from firm | Medium | Day 2 | Medium (can be edited) |
| **Screenshot** | Trader uploads screenshot of payout confirmation from firm dashboard | Low-Medium | Day 2 | High (easily fabricated) |
| **Community cross-reference** | Multiple independent users confirm the same payout event | Varies | Day 2 | Low (hard to coordinate fakes) |

### 6.3 Fraud Detection Approach

The Verification Service applies a layered fraud detection strategy:

1. **Metadata analysis**: EXIF data, file creation timestamps, device fingerprinting. Screenshots created seconds after the payout timestamp are suspicious.
2. **Duplicate detection**: Perceptual hashing of images to detect the same screenshot submitted by different users or for different firms.
3. **Amount plausibility**: Payout amounts checked against firm's known account sizes and profit split rules. A $50K payout from a firm whose largest funded account is $200K at 80/20 split is suspicious above ~$8K.
4. **Behavioral signals**: New account submitting 10 payouts in 24 hours. User submitting payouts for 5 different firms in one week. User whose payouts always exactly match round numbers.
5. **Cross-referencing**: If 10 users submit payouts from Firm X in a week, but Firm X's community reports no payouts — flag for review.

**Note for Security Specialist**: This fraud detection approach needs thorough threat modeling. I've identified the obvious vectors but there are likely attack patterns specific to the prop trading community (e.g., firms creating fake accounts to inflate their own payout numbers) that require domain-specific analysis.

---

## 7. Trust Score Algorithm Architecture

### 7.1 Score Composition — Per-Firm Phase Transition (Converged with Incentive Designer)

Trust score weights transition per-firm based on the available data for that specific firm. This resolves the weight discrepancy between the Systems Architect (Day One weights for launch when no payout data exists) and the Incentive Designer (weights assuming payout data exists). Both are correct for their respective data contexts.

**Phase A: Day One** (< 20 Tier 2+ payout reports for this firm):

| Component | Weight | Data Source | Confidence Note |
|---|---|---|---|
| Rule Clarity | 40% | LLM-extracted + human-reviewed rule analysis | High — based on public data, fully in PropVerify's control |
| Community Rating | 30% | User-submitted reviews (verified reviewer identity) | Medium — subject to selection bias; min 10 reviews required |
| Firm Transparency | 20% | Whether firm publishes key data (payout stats, rule change history, fee breakdowns) | High — binary checks on public data |
| Firm Longevity | 10% | How long the firm has been operating; any regulatory actions | High — factual, verifiable |

**Phase B: Transition** (20-49 Tier 2+ payout reports — score displays "Provisional" label):

Weights linearly blend from Phase A to Phase C. At 20 reports, weights are Phase A. At 49 reports, weights are Phase C. This prevents a sharp discontinuity in scores when a firm crosses the threshold.

**Phase C: Day Two** (50+ Tier 2+ payout reports — score displays normally):

| Component | Weight | Data Source | Confidence Note |
|---|---|---|---|
| Payout Reliability | 40% | Verified payout reports (Tier 2+3), payout time data, denial reports, API-verified payouts. Rolling 90-day window. | Grows with data; requires 10+ distinct contributors (source diversity check) |
| Rule Clarity | 25% | Same as Phase A | High |
| Operational Stability | 20% | Firm age, platform diversity, payout volume trends, regulatory status, negative event history. Rolling 180-day window. | Medium — some signals are indirect |
| Support & Communication | 15% | Community-reported support response times, quality ratings, dispute resolution outcomes. Rolling 90-day window. | Medium — dependent on community reports |

The Phase C weights adopt the Incentive Designer's formulation, which gives appropriate priority to payout reliability once sufficient data exists.

### 7.2 Computation Architecture

```
Trust Score Computation (runs as scheduled batch job, not real-time):

1. COLLECT INPUTS
   │  Read from: public schema (firms, rules, reviews, payouts, verifications)
   │  Database role: trust_writer (read on public, write on trust)
   │  CANNOT read: b2b schema (subscriptions, billing, enhanced listings)
   │
2. DETERMINE FIRM PHASE
   │  Count Tier 2+ reports for firm in rolling window
   │  Phase A: < 20 reports → Day One weights
   │  Phase B: 20-49 reports → blended weights, "Provisional" label
   │  Phase C: 50+ reports → Day Two weights (Incentive Designer's formulation)
   │
3. APPLY ANTI-MANIPULATION FILTERS
   │  Temporal smoothing: use rolling windows (90-day payout, 180-day stability)
   │  Trimmed means: exclude top/bottom 10% of payout time reports
   │  Source diversity: require 10+ distinct contributors for Payout Reliability
   │  If diversity < 10: downweight Payout Reliability, flag for review
   │
4. COMPUTE COMPONENT SCORES
   │  Each component scored 0-10 using published formula
   │  Formula version tracked (algorithm_version column)
   │  All inputs snapshotted (inputs_snapshot in audit log)
   │
5. COMPUTE WEIGHTED OVERALL SCORE
   │  Weighted average using phase-appropriate weights
   │  Weights are hard-coded in source (not configurable by any user/admin)
   │  data_confidence = f(sample_size, data_freshness, verification_level)
   │
6. APPLY VELOCITY LIMIT
   │  Compare new score with previous score from trust.score_history
   │  If delta > 1.0 points: cap change at 1.0, store remainder in pending_delta
   │  pending_delta applied in subsequent computation cycles (max 1.0/week)
   │  If raw delta > 2.0 points: trigger manual review before publishing
   │
7. PUBLISH
   │  Write to trust.trust_scores and trust.score_history
   │  Dual-write audit entry to PostgreSQL + append-only S3 bucket (immutable)
   │  Publish event to "score_updated" stream
   │  Downstream: cache invalidation, alert checks

Schedule: Every 6 hours (Day One); Every 1 hour (Day Two with live payout data)

CI Gate: Any PR modifying files in /scoring/** requires approval from
         designated non-sales reviewers (enforced via CODEOWNERS).
```

### 7.3 Transparency and Auditability

- **Published methodology**: The scoring formula, weights, and component definitions are published on the website. Any user can calculate what a firm's score should be given the same inputs.
- **Input hash**: Each score computation logs a SHA-256 hash of its inputs. A third party (or concerned user) can request the input snapshot and verify the computation.
- **Algorithm versioning**: When the algorithm changes, all scores are recomputed and the version is bumped. Historical scores are preserved with their algorithm version.
- **Score change alerts**: Users monitoring a firm are notified when its score changes, with a plain-language explanation ("Firm X's payout speed score dropped from 8.2 to 6.1 because average payout time increased from 3 days to 9 days over the last 60 days").

---

## 8. Infrastructure Cost Estimate

### 8.1 Launch (0-50K users, 50-100 firms)

| Resource | Service | Monthly Cost | Notes |
|---|---|---|---|
| **Compute** | 2x small VMs (or Vercel Pro) | $40-$100 | Next.js app + API server |
| **Database** | PostgreSQL (Neon Serverless or RDS db.t4g.medium) | $50-$100 | ~20GB storage at launch |
| **Cache** | Redis (Upstash Pro) | $20-$50 | Session store, page cache, rate limiting |
| **Object Storage** | Cloudflare R2 (or S3) | $5-$15 | Evidence files, logos |
| **CDN / WAF** | Cloudflare Pro | $20 | CDN, DDoS, WAF |
| **LLM API** | OpenAI / Anthropic | $15-$30 | Rule extraction for 100 firms |
| **Email** | Resend (Pro) | $20 | Transactional email |
| **Monitoring** | Sentry + Grafana Cloud Free | $30-$50 | Error tracking, metrics |
| **Domain + DNS** | Cloudflare | $15 | Domain registration |
| **Payments** | Stripe | 2.9% + $0.30/txn | No monthly fee |
| **Total** | | **$215-$380/month** | |

### 8.2 Growth (50K-500K users, 100 firms, 30 B2B clients)

| Resource | Service | Monthly Cost | Notes |
|---|---|---|---|
| **Compute** | 4-6 VMs or auto-scaling group | $200-$500 | Horizontal scaling |
| **Database** | PostgreSQL (RDS db.r6g.large + read replica) | $300-$600 | ~200GB storage, read replica for public queries |
| **B2B Database** | Separate PostgreSQL instance | $100-$200 | Physical separation achieved |
| **Cache** | Redis Cluster | $100-$200 | Higher throughput |
| **Object Storage** | R2/S3 | $30-$80 | Growing evidence files |
| **CDN** | Cloudflare Business | $200 | Advanced caching rules |
| **LLM API** | OpenAI / Anthropic | $30-$60 | More frequent rule checks |
| **Search** | Meilisearch (managed) | $50-$100 | Faceted search, better UX |
| **Email + Push** | Resend + OneSignal | $50-$100 | Alert notifications |
| **Monitoring** | Sentry + Grafana Cloud | $100-$200 | Full observability stack |
| **Total** | | **$1,160-$2,240/month** | |

### 8.3 Scale (500K-5M users, 200+ firms, 100 B2B clients) — 10x Launch

| Resource | Service | Monthly Cost | Notes |
|---|---|---|---|
| **Compute** | Kubernetes cluster or large auto-scaling group | $1,500-$3,000 | Extracted critical services |
| **Database** | PostgreSQL (multi-AZ, 2+ read replicas) | $1,500-$3,000 | ~2TB storage, high IOPS |
| **B2B Database** | Separate managed instance | $500-$1,000 | Independent scaling |
| **Cache** | Redis Cluster (multi-node) | $500-$800 | High throughput, failover |
| **Object Storage** | R2/S3 | $200-$500 | Terabytes of evidence |
| **CDN** | Cloudflare Enterprise | $500-$1,000 | Custom rules, analytics |
| **Search** | Meilisearch or Elasticsearch (managed) | $300-$600 | Full-text + faceted |
| **LLM API** | OpenAI / Anthropic | $60-$120 | Scales with firm count, not user count |
| **Monitoring** | Full Datadog or Grafana Enterprise | $500-$1,000 | APM, distributed tracing |
| **Total** | | **$5,560-$11,020/month** | |

### 8.4 Cost Summary

| Scale | Monthly Users | Monthly Cost | Cost per User/Month |
|---|---|---|---|
| **Launch** | 10K-50K | $215-$380 | $0.004-$0.04 |
| **Growth** | 50K-500K | $1,160-$2,240 | $0.004-$0.04 |
| **Scale (10x)** | 500K-5M | $5,560-$11,020 | $0.002-$0.02 |

Infrastructure costs are well within margin at all scale tiers. Even at 10x scale, infrastructure is <$11K/month against projected base-case revenue of $470K/month (Year 3). The cost structure is favorable because most traffic is served from CDN cache (static firm profiles, rule comparisons) and the expensive operations (LLM extraction, verification processing) scale with firm count (hundreds), not user count (millions).

---

## 9. Failure Mode Analysis

| Component | Failure Type | Blast Radius | Detection Time | Recovery Path | Mitigation |
|---|---|---|---|---|---|
| **Primary Database** | Instance crash | All users — site down | <1 min (health check) | Automatic failover to standby (RDS Multi-AZ: <60s) | Multi-AZ deployment; automated daily backups; point-in-time recovery |
| **Primary Database** | Data corruption | All users — incorrect data displayed | Minutes to hours (depends on corruption type) | Restore from point-in-time backup; identify and fix corrupt rows | Checksums on critical tables; WAL archiving; regular backup verification |
| **CDN (Cloudflare)** | Outage | All users — site unreachable | <1 min (external monitoring) | Wait for Cloudflare recovery; no practical failover for CDN | Cloudflare has 99.99% SLA; this is an accepted dependency. Stale cache serves during partial outages |
| **Redis Cache** | Instance crash | Degraded performance (no data loss) | <1 min (health check) | Automatic restart; rebuild cache from DB (warm-up period) | Session fallback to DB; rate limiting fallback to in-memory; cache miss returns fresh DB query |
| **Trust Score Service** | Bug in scoring algorithm | All firms — incorrect scores | Hours (until next computation cycle) | Roll back algorithm version; recompute with previous version | Algorithm versioning; large score changes trigger manual review before publish; integration tests against known-correct scores |
| **Trust Score Service** | Stale data (fails to run) | Scores become outdated | 12+ hours (monitoring alert on missed computation) | Manual trigger of recomputation job | Monitoring on last-computation-time; alert if >12h stale; scores display "last computed" timestamp |
| **Verification Service** | Queue backup | New verifications delayed | Minutes (queue depth monitoring) | Scale workers; increase processing capacity | Async by design — delay doesn't affect existing data; user sees "processing" status |
| **Verification Service** | Fraud detection false positives | Legitimate payouts rejected | Days (user complaint) | Manual review queue; expedited re-review path | Conservative initial thresholds; easy escalation path; track false positive rate |
| **LLM API** | Provider outage | Rule extraction pipeline stops | <5 min (API error monitoring) | Switch to backup provider (OpenAI ↔ Anthropic); queue rules for later extraction | Multi-provider support; pre-extracted rules remain valid; extraction is async batch process |
| **LLM API** | Hallucinated rule values | Incorrect rules displayed to users | Hours to days (until human review) | Human review catches in approval queue; community reports incorrect data | Mandatory human review for all new/changed extractions; confidence scoring; diff-based review |
| **Web Scraper** | Blocked by firm (anti-bot) | One firm's rules become stale | 24h (daily scrape failure alert) | Adjust scraping strategy; use headless browser; manual fallback | Rotate user agents; respect robots.txt; use residential proxies for critical firms; manual update as fallback |
| **Web Scraper** | Firm changes rule page structure | LLM extraction produces garbage | Hours (confidence score drop alert) | Low-confidence extraction queued for manual review; previous version retained | Confidence scoring; structural change detection; never auto-publish low-confidence results |
| **Stripe** | Payment processing outage | New subscriptions/renewals fail | <5 min (Stripe status page + webhook failures) | Stripe's own redundancy; grace period for failed renewals | Webhook retry logic; grace period before access revocation; Stripe has 99.99%+ uptime |
| **Object Storage** | Data loss | Evidence files lost | Minutes (monitoring) | R2/S3 provides 99.999999999% durability — effectively impossible | Cross-region replication for evidence files; this is the least likely failure mode |

---

## 10. Technical Risk Register

| # | Risk | Likelihood | Impact | Mitigation | Owner |
|---|---|---|---|---|---|
| **T1** | **LLM extraction accuracy insufficient for trust platform** — hallucinated rule values damage credibility if published. Even 1% error rate on 50 firms = incorrect data for a firm that could affect trader decisions. | Medium | High | Mandatory human review for all extractions. Never auto-publish. Confidence scoring with conservative thresholds. Community correction layer (Day Two). | Systems Architect |
| **T2** | **Verification evidence fraud at scale** — organized fraud rings submit fake payouts to inflate firm scores, or firms themselves submit fake verifications. | Medium | Critical | Layered fraud detection (metadata, duplicates, plausibility, behavior). Manual review for flagged submissions. Rate limiting on submissions. Cross-referencing with community data. **Needs Security Specialist threat model.** | Security Specialist |
| **T3** | **Trust score gaming by prop firms** — firms game the scoring algorithm by selectively encouraging verified submissions from paid traders, creating review farms, or manipulating their own rules to score higher on "clarity." | Medium | High | Published methodology means gaming strategies are visible. Statistical outlier detection on per-firm submission patterns. **Needs Incentive Designer input on gaming-resistant algorithm design.** | Incentive Designer |
| **T4** | **API-based verification limited to certain platforms** — cTrader Open API works; MetaApi provides MT4/MT5 access but MetaQuotes may restrict it further; DXtrade and proprietary platforms have no external API. This limits Day Two verification to a subset of firms. | High | Medium | Design the verification pipeline to support multiple verification types (API, crypto TX, bank statement, screenshot) with different confidence levels. Don't depend on API verification being universal. | Systems Architect |
| **T5** | **Web scraping fragility** — prop firms change their rule pages frequently, use anti-bot measures, or move rules behind login walls. This breaks the automated change detection pipeline. | Medium | Medium | Multi-strategy scraping (headless browser, proxy rotation). Manual fallback for high-priority firms. LLM extraction is tolerant of format changes (unlike regex scraping). | Systems Architect |
| **T6** | **B2B/trust score firewall perception** — even with database-level isolation, users or journalists may claim the firewall is insufficient. "They use the same database" could be spun as a trust failure regardless of the technical reality. | Medium | High | Physical database separation when B2B revenue justifies it ($500K/yr). Publish the PostgreSQL role definitions and firewall test results publicly. Third-party security audit of the isolation mechanism. Proactive transparency > reactive defense. | Systems Architect + Security Specialist |
| **T7** | **Performance regression on low-bandwidth connections** — as features are added (Day Two dashboards, interactive elements), the <200KB page weight target for core views drifts upward. Emerging market users (the most passionate audience) get a degraded experience. | Medium | Medium | Bundle size budget in CI (build fails if exceeded). Lighthouse performance audits on every PR. Separate performance budgets for static pages (100KB) vs. interactive pages (300KB). Real-device testing on low-end phones with throttled connections. | Systems Architect |
| **T8** | **Cold start for verification data (Day Two)** — the verification pipeline is built but no traders submit data. The feature launches empty, undermining trust. | High | High | This is primarily a growth/incentive problem, not a technical one. Technical mitigation: design the UI to show empty states gracefully ("Be the first to verify a payout from this firm"). Pre-launch data collection campaign. **Depends on Incentive Designer's data contribution strategy.** | Growth Lead + Incentive Designer |
| **T9** | **Legal liability from published trust scores** — if a firm with a high trust score later collapses, traders could claim reliance on PropVerify's rating. | Medium | High | Technical: extensive disclaimers, "data_confidence" score displayed alongside trust score, algorithm versioning and audit trail. **Needs Legal Advisor review in Phase 3.** | Legal Advisor |
| **T10** | **Prop firm legal retaliation** — firms with low trust scores send cease-and-desist letters, DMCA takedowns for scraped rule content, or defamation threats. | High | Medium | Technical: all data is factual (verified payouts, public rules), not opinion. Hosting in jurisdiction with strong free speech protections. Legal defense fund recommendation. **Needs Legal Advisor review in Phase 3.** | Legal Advisor |

---

## 11. Data Flow Mapping

### 11.1 Rule Ingestion Flow (Day One)

```
Firm Website  ──scrape──►  Raw HTML  ──extract──►  Raw Text  ──LLM──►  Structured JSON
                                                                              │
                                                                              ▼
                                                                     ┌────────────────┐
                                                                     │ Review Queue    │
                                                                     │ (human-in-loop)│
                                                                     └───────┬────────┘
                                                                             │
                                                          ┌──────────────────┴─────────────────┐
                                                          │                                     │
                                                    APPROVED                              REJECTED/CORRECTED
                                                          │                                     │
                                                          ▼                                     ▼
                                                   firm_rules table                      Back to review
                                                          │                              with corrections
                                                          ▼
                                               Trust score recomputation
                                                   (async trigger)
                                                          │
                                                          ▼
                                                  CDN cache invalidation
                                                  (firm profile page)

Consistency: STRONG — human approves before publication
Latency: Hours (batch + human review)
Data retention: All versions retained (append-only)
```

### 11.2 Verification Flow (Day Two)

```
Trader submits  ──upload──►  Evidence file  ──store──►  Object Storage (R2/S3)
evidence                                                       │
                                                               ▼
                                                        ┌──────────────┐
                                                        │ Intake Queue │
                                                        │ (Redis)      │
                                                        └──────┬───────┘
                                                               │
                                                               ▼
                                                   ┌────────────────────┐
                                                   │ Automated Checks   │
                                                   │ (async worker)     │
                                                   │                    │
                                                   │ - EXIF analysis    │
                                                   │ - Duplicate check  │
                                                   │ - Plausibility     │
                                                   │ - Fraud scoring    │
                                                   └────────┬───────────┘
                                                            │
                                              ┌─────────────┴─────────────┐
                                        fraud_score < 0.3            fraud_score >= 0.3
                                              │                           │
                                              ▼                           ▼
                                        AUTO-APPROVED              MANUAL REVIEW QUEUE
                                              │                           │
                                              │                     ┌─────┴──────┐
                                              │                 APPROVED    REJECTED
                                              │                     │            │
                                              ▼                     ▼            ▼
                                     payouts table (verified)    payouts     User notified
                                              │                  table       (with reason)
                                              ▼                     │
                                   trust score recomputation ◄──────┘
                                              │
                                              ▼
                                     Alert checks (monitoring)
                                              │
                                              ▼
                                   Notifications to subscribers

Consistency: EVENTUAL — score recomputation is async (minutes)
Latency: Auto-approved: <5 min. Manual review: 24-48h target.
Data retention: Evidence files retained indefinitely. Audit trail permanent.
```

---

## 12. Security Architecture Overview

### 12.1 Trust Boundaries

```
┌─────────────────────────────────────────────────────────────────────┐
│                    UNTRUSTED (Internet)                              │
│                                                                      │
│  Trader browsers    Firm admin portals    Discord users    Scrapers  │
│                                                                      │
└──────────────────────────────┬───────────────────────────────────────┘
                               │
                        Cloudflare WAF
                        (DDoS, bot detection,
                         rate limiting)
                               │
┌──────────────────────────────┴───────────────────────────────────────┐
│                    SEMI-TRUSTED (DMZ)                                 │
│                                                                      │
│  API Gateways    Auth Service    Rate Limiter                        │
│  (input validation, JWT verification, request authentication)        │
│                                                                      │
└──────────────────────────────┬───────────────────────────────────────┘
                               │
                        Application boundary
                        (AuthZ checks per request)
                               │
┌──────────────────────────────┴───────────────────────────────────────┐
│                    TRUSTED (Application Services)                     │
│                                                                      │
│  Rule Engine    Verification    Firm Profiles    B2B Analytics       │
│                                                                      │
│  ┌────────────────────────────────────────────────────────────┐     │
│  │           HIGHLY TRUSTED (Trust Score Service)              │     │
│  │           (Isolated DB role, no B2B access,                 │     │
│  │            audit logged, algorithm versioned)               │     │
│  └────────────────────────────────────────────────────────────┘     │
│                                                                      │
└──────────────────────────────┬───────────────────────────────────────┘
                               │
                        Database boundary
                        (Schema-level GRANT)
                               │
┌──────────────────────────────┴───────────────────────────────────────┐
│                    DATA (PostgreSQL + Redis + R2)                     │
│                                                                      │
│  public schema ── trust schema ── b2b schema (isolated)              │
│                                                                      │
└─────────────────────────────────────────────────────────────────────┘
```

### 12.2 Data Classification

| Data Type | Classification | Handling |
|---|---|---|
| Firm rules (normalized) | Public | Cacheable, CDN-served |
| Trust scores | Public | Cacheable, CDN-served |
| User email, display name | PII | Encrypted at rest, access-logged |
| User password hash | Sensitive | bcrypt/argon2, never logged, never transmitted |
| Payout evidence (screenshots) | Sensitive PII | Encrypted at rest (R2/S3), access via signed URLs, auto-expire |
| Bank statement uploads | Highly Sensitive PII | Encrypted at rest, access-logged, retention policy (delete after verification + 90 days) |
| B2B subscription data | Business Confidential | Isolated schema, access-logged |
| B2B billing data | Business Confidential + PII | Handled by Stripe (PCI-compliant), not stored locally |

### 12.3 Authentication and Authorization

- **Traders**: Email/password + optional social OAuth (Google, Discord). JWT tokens with 15-min access / 7-day refresh. Rate limited per user and per IP.
- **Prop Firms (B2B)**: API key (rotatable) + mTLS for production API access. Admin portal uses email/password with mandatory 2FA.
- **Internal (Operations)**: SSO via identity provider. Role-based access. Superuser access is break-glass only with audit logging.
- **Secrets management**: Environment variables for non-sensitive config. AWS Secrets Manager or Doppler for API keys, database credentials, LLM API keys. No secrets in code or version control.

**Note for Security Specialist**: This security architecture is a starting point. I expect the Security Specialist to produce a proper threat model covering: OWASP top 10 for the web application, fraud vectors for the verification pipeline, social engineering attacks on the review system, and attack surface from the web scraping infrastructure.

---

## 13. Technology Stack Summary

| Layer | Technology | Rationale |
|---|---|---|
| **Frontend** | Next.js 15 (App Router), React 19, Tailwind CSS | SSG for SEO, ISR for freshness, React for interactivity, Tailwind for design system |
| **API** | Next.js API Routes (Day 1); extract to standalone Node.js/Hono if needed (Day 2) | Minimal infrastructure at launch; extraction path clear |
| **Language** | TypeScript (full stack) | Type safety, shared types between frontend and API, hiring pool |
| **Database** | PostgreSQL 16 | Relational data, JSONB, fine-grained access control, read replicas |
| **Cache** | Redis (Upstash or ElastiCache) | Session store, page cache, rate limiting, job queue, event streaming |
| **Object Storage** | Cloudflare R2 | S3-compatible, no egress fees (critical for serving evidence files), Cloudflare integration |
| **CDN** | Cloudflare | Edge caching, WAF, DDoS, image optimization, Workers for edge logic |
| **Search** | PostgreSQL full-text (Day 1); Meilisearch (Day 2) | Built-in search at launch; dedicated engine when faceted search needed |
| **LLM** | OpenAI GPT-4o or Anthropic Claude (via API) | Rule extraction and normalization |
| **Web Scraping** | Playwright (headless Chromium) + cron | Change detection on firm rule pages |
| **Payments** | Stripe | B2C subscriptions + B2B invoicing; PCI-compliant |
| **Email** | Resend | Transactional email; good DX, reasonable pricing |
| **Monitoring** | Sentry (errors), Grafana Cloud (metrics/logs), PostHog (product analytics) | Full observability at reasonable cost |
| **CI/CD** | GitHub Actions | Build, test, deploy pipeline; bundle size checks |
| **Hosting** | Vercel (Next.js) or AWS (EC2/ECS) | Vercel for simplicity at launch; AWS for more control at scale |

---

## 14. Open Questions for Other Agents

### For the Incentive Designer:
1. **Trust score algorithm gaming resistance**: The published methodology is transparent (a trust signal) but also means sophisticated actors can reverse-engineer the scoring. How do we design weights and formulas that are transparent yet resistant to targeted gaming? Should we include randomized audit checks?
2. **Verification submission incentives**: What technical hooks does the incentive system need? Gamification elements (badges, reputation)? Economic incentives (discount on subscription for verified payouts)? The verification pipeline needs to know what triggers and rewards to implement.
3. **Minimum sample size before publishing a score**: At what N (verified payouts) is a trust score statistically meaningful? Below that threshold, should we show "insufficient data" or a provisional score with a confidence indicator?

### For the Security Specialist:
1. **Verification fraud threat model**: I've outlined basic fraud detection (Section 6.3) but need a comprehensive threat model. Key concern: organized fraud — firms creating sock puppet accounts to inflate their own payout numbers, or competitors submitting fake negative data.
2. **B2B firewall audit**: Validate that the database-level isolation (ADR-003) is sufficient. Are there attack vectors I've missed? What about a malicious insider with DBA access?
3. **Web scraping legal/security exposure**: Scraping firm websites for rule data — what's the legal exposure? Can firms block scraping and claim unauthorized access? Should PropVerify use robots.txt compliance as a legal defense?
4. **Evidence file security**: Uploaded bank statements and screenshots contain PII. What's the appropriate retention policy, encryption standard, and access control model?

---

## 15. Hostile Takedown Resilience (Added v1.1)

PropVerify publishes negative information about financial firms with real revenue at stake. The Security Specialist's threat model (Scenario 5) identifies a multi-phase legal/operational attack as a realistic threat. The architecture must survive a hostile takedown attempt.

### Controls

| Control | Implementation | Cost | Priority |
|---|---|---|---|
| **DNS redundancy** | Primary: Cloudflare DNS. Secondary: AWS Route 53 in warm standby. DNS records maintained in both via IaC. TTL set to 300s for fast failover. | $5/month (Route 53) | Launch |
| **Domain security** | Cloudflare Registrar with domain lock enabled. Register 2-3 backup domains (propverify.io, propverify.org). DNSSEC enabled. | $30/year | Launch |
| **Cross-cloud database mirror** | Daily encrypted PostgreSQL dumps exported to a separate cloud provider (primary AWS, mirror GCP Cloud Storage). Retention: 30 days. | $10-30/month | Launch |
| **Static site failover** | Maintain a static HTML snapshot of all firm profiles and rule comparisons. Generated nightly from database. Deployable to Netlify, Vercel, or any static host within 1 hour. | $0 (build script) | Launch |
| **Hosting provider relationship** | Pre-establish relationship with hosting provider's abuse/legal team. Document that PropVerify publishes factual, evidence-based content. Prepare counter-notification templates for DMCA claims. | $0 (staff time) | Pre-launch |
| **Content legal defensibility** | All published data is factual (verified payouts, public rules), not editorial opinion. Trust scores are algorithmic with auditable inputs. No characterizations of firms as "scams." | Enforced by design | Ongoing |
| **Legal defense fund** | Allocate 5-10% of initial funding to legal defense reserve. Retain libel/defamation counsel pre-launch. | $2K-5K retainer | Pre-launch |

---

## 16. B2B Firewall Maturity Roadmap (Added v1.1)

The trust score / B2B payment firewall evolves through three maturity levels. Each level is triggered by business milestones, not arbitrary timelines.

### Level 1: Schema Isolation (Launch)

- **Trigger**: Day One launch
- **Implementation**: Three PostgreSQL schemas (`public`, `trust`, `b2b`) with separate database roles. The `trust_writer` role has zero GRANT on `b2b` schema. Automated CI test validates cross-schema query failure.
- **Strength**: Database-engine-enforced isolation. Verifiable, auditable, testable.
- **Weakness**: Single database instance — "same database" perception risk.
- **Cost**: $0 incremental (part of base architecture)

### Level 2: Physical Database Separation (Growth)

- **Trigger**: B2B revenue exceeds $500K/year OR registered users exceed 50K — whichever comes first
- **Implementation**: Migrate `b2b` schema to a separate PostgreSQL instance. Update `b2b_writer` connection string. The `firm_id` foreign key becomes an application-level reference (eventual consistency, acceptable for low-volume B2B operations).
- **Strength**: Physically separate databases. No "same database" narrative possible. Independent backup and access control.
- **Weakness**: Cross-database firm ID references require application-level consistency checks.
- **Cost**: ~$100-200/month additional (second managed PostgreSQL instance)
- **Effort**: 1-2 days of engineering work (configuration change, not rewrite)

### Level 3: Service Extraction (Scale)

- **Trigger**: Engineering team exceeds 4 developers OR trust score computation becomes a performance bottleneck
- **Implementation**: Extract Trust Score Service to an independent microservice with its own deployment pipeline, CI/CD, and dedicated reviewers. Separate from the monolith entirely.
- **Strength**: Full organizational and technical isolation. Independent deployment cadence. Can be audited as a standalone system.
- **Weakness**: Adds operational complexity (service discovery, API contracts, deployment coordination).
- **Cost**: ~2-4 weeks of engineering effort for extraction
- **Prerequisite**: Level 2 must be in place first

### Upgrade Path Validation

The architecture is designed so each level is an additive upgrade, not a rewrite:

1. **Level 1 → Level 2**: Change the `b2b_writer` connection string to point to a new instance. No code changes. Tested by: spinning up a second PostgreSQL instance in a staging environment and running the full test suite.
2. **Level 2 → Level 3**: Extract the scoring module (already behind a clean interface boundary in the modular monolith) into its own deployable. The module boundary becomes a service boundary. The separate database (Level 2) means the service has its own data store from the start.

---

## 17. PII Protection (Added v1.1)

### Column-Level Encryption

PII fields are encrypted at the application level before database storage:

| Field | Encryption | Access |
|---|---|---|
| `users.email` | AES-256 (application-level, key in secrets manager) | Decryptable only by auth service and user profile service |
| `users.phone` | AES-256 (application-level) | Decryptable only by auth service and identity verification service |
| `users.password_hash` | bcrypt/argon2 (one-way hash, not reversible) | Compared only during authentication |

The `app_reader` PostgreSQL role can query `users.id`, `users.display_name`, and `users.segment` (needed for contributor counts and review display) but the encrypted PII columns are opaque ciphertext to any service that doesn't hold the decryption key.

### Evidence File Retention

| Data Type | Retention | Storage | Deletion Policy |
|---|---|---|---|
| Payout screenshots (Tier 2) | 90 days post-verification approval | R2/S3 with Object Lock (GOVERNANCE mode) | Automatic deletion via lifecycle policy after retention period |
| Bank statements | 90 days post-verification approval | R2/S3 with Object Lock | Same as above. PII redaction applied at upload. |
| API verification tokens | Revocable by trader at any time | Encrypted in database | Deleted on revocation or account deletion |
| Evidence metadata (hash, status, reviewer notes) | Indefinite | PostgreSQL | Not PII; retained for audit trail |
| Identity verification documents | Verified and deleted within 24 hours | Temporary encrypted storage | Verification result stored; document deleted. Never persisted beyond verification. |

---

## 18. Immutable Audit Trail (Added v1.1)

### Dual-Write Audit Architecture

Trust-relevant events are written to two stores simultaneously:

1. **PostgreSQL** (`trust.score_audit_log`): For query performance, application-level access, and real-time dashboards. Standard mutable database table.
2. **Append-only S3 bucket**: For immutability. Objects written with a content-addressed key (`sha256(event_payload).json`). S3 Object Lock (COMPLIANCE mode) prevents deletion for 7 years. This is the authoritative audit record.

### What Gets Logged

| Event | Logged Data | Immutable? |
|---|---|---|
| Trust score computation | All inputs, component scores, weights used, algorithm version, input hash, output score | Yes (both stores) |
| Score change > 0.5 points | Previous score, new score, detailed reason for change, input diff | Yes (both stores) |
| Manual score review | Reviewer identity, review decision, justification | Yes (both stores) |
| Verification submission | Evidence hash, fraud score, automated check results, decision | Yes (both stores) |
| Evidence store access | Who accessed which evidence file, timestamp, purpose | Yes (S3 only) |
| Scoring code deployment | Git commit hash, reviewer approvals, deployment timestamp | Yes (S3 only) |

### Auditability Promise

Any third party (user, journalist, regulator) can request the audit record for a specific firm's trust score at a specific point in time. The record includes: (a) all inputs used, (b) the algorithm version applied, (c) the computed output, and (d) a hash chain linking to the immutable S3 record. This allows independent reproduction and verification of any published score.

---

*Phase 2 Technical Architecture — Systems Architect Agent*
*Version 1.1 — 2026-02-23 (Post-Challenge Revision)*
*Changes from v1.0: Converged trust score weights with Incentive Designer (per-firm phase transition). Added score velocity limiting, CI review gates for scoring logic, evidence store hardening (S3 Object Lock), hostile takedown resilience section, B2B firewall maturity roadmap, PII column-level encryption, immutable dual-write audit trail. Responded to Security Specialist demands: adopted evidence immutability, DNS redundancy, data mirrors, PII encryption; deferred four-database separation and microservice extraction to later maturity levels with explicit triggers.*
