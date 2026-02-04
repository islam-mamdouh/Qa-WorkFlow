# Test Plan Management Skill

**Purpose:** Automatically create and manage IEEE 829 compliant test plans for sprint testing with Jira/Confluence integration.

**Created by:** Eslam Mamdouh - QA Engineer
**Project:** Atlobha E-commerce Platform
**Environment:** All testing on STAGING (Web App, Mobile App, Dashboard, Database, APIs)
**Standard:** IEEE 829-2008 Test Documentation
**Integration:** 
- Jira/Atlassian (MCP plugin) - Read sprint stories, link test plans
- Confluence - Auto-create and publish test plan documents
- Skill 1 (User Story QA) - Stories must pass QA before test planning
- Skill 3 (Test Case Management) - Generate test cases from test plan

---

## Jira/Confluence Integration

### Automatic Workflow

**Step 1: Query Sprint Stories from Jira**
````
Claude queries Jira for all stories in current sprint
Filters: status = "Ready for Sprint Planning"
Validates: All stories passed User Story QA (Skill 1)
````

**Step 2: Generate Test Plan**
````
Claude analyzes all stories
Creates comprehensive IEEE 829 test plan
Includes all staging components (Web/Mobile/Dashboard/API/DB)
Adds Atlobha-specific requirements (SAR, bilingual, KSA)
````

**Step 3: Create Confluence Page**
````
Auto-create test plan page in Confluence
Space: "QA Documentation" or "Atlobha QA"
Title: "Test Plan - Sprint [Number] - [Start Date]"
Template: IEEE 829 structure
````

**Step 4: Link to Jira**
````
Add Confluence page link to:
- Jira Sprint description
- Each story in sprint (as "Test Plan" link)
- QA Dashboard (if exists)
````

**Step 5: Notify Team**
````
Post comment in Jira sprint:
"✅ Test Plan created: [Confluence link]"
Tag: QA Lead, Product Owner, Dev Lead
````

---

## Staging Environment Context

### ⚠️ All Testing on Staging

Every test plan must cover these staging components:

**1. Staging Web App**
- URL: `https://staging.atlobha.com`
- Browsers: Chrome (latest), Safari (latest), Firefox (latest)
- Devices: Desktop (1920x1080), Tablet (768x1024), Mobile (375x667)
- Languages: Arabic, English
- Test accounts: Multiple customer accounts with different states

**2. Staging Mobile Apps**
- iOS: TestFlight build or staging .ipa
- Android: Staging .apk
- Devices: iPhone 15 Pro (iOS 17+), Pixel 7 (Android API 33+)
- Languages: Arabic, English
- Test accounts: Same as web app

**3. Staging Dashboard**
- URL: `https://staging-admin.atlobha.com`
- Admin accounts: QA admin, Product admin, Support admin
- Features: Product management, Order management, User management, Reports
- Languages: English (primary), Arabic (if applicable)

**4. Staging APIs**
- Base URL: `https://staging-api.atlobha.com`
- Authentication: OAuth2 test tokens
- Endpoints: Products, Cart, Orders, Users, Payments (test mode)
- Documentation: Swagger/OpenAPI on staging
- Tools: Postman, Charles Proxy

**5. Staging Database**
- Type: PostgreSQL/MySQL (same as production structure)
- Access: Read-only for QA, Write access via APIs only
- Test data: Product catalog, Customer accounts, Order history
- Safe to: Create, modify, delete test data

---

## IEEE 829 Test Plan Structure

### 1. Test Plan Identifier
````
Format: TP-SPRINT-[NUMBER]-[YEAR]
Example: TP-SPRINT-25-2026
Version: 1.0 (increment for major changes)
Created: [YYYY-MM-DD]
````

### 2. Introduction
- Purpose of this test plan
- Sprint scope (which stories)
- Staging environment overview
- References (Jira sprint, user stories, Confluence pages)

### 3. Test Items (from Jira)
- All user stories in sprint
- Story IDs, titles, priorities
- Components affected (web/mobile/dashboard/api/db)
- Dependencies between stories

### 4. Features to be Tested
- High priority features (Critical/High stories)
- Medium priority features
- Low priority features
- Atlobha-specific features (SAR, bilingual, KSA)

### 5. Features NOT to be Tested
- Out of scope for this sprint
- Deferred to future sprints
- Production-only features (not in staging)
- Third-party integrations not available in staging

### 6. Approach
- Test levels (Integration, System, UAT)
- Test types (Functional, UI/UX, Performance, Security, Localization)
- Test techniques (Manual, Automated, Exploratory)
- Tools (Jira, Postman, Charles Proxy, Browser DevTools)

### 7. Item Pass/Fail Criteria
- Entry criteria (when to start testing)
- Exit criteria (when testing is complete)
- Success metrics (% pass rate, critical bugs)

### 8. Suspension Criteria
- When to stop testing (staging down, critical blockers)
- Resumption requirements

### 9. Test Deliverables
- Test cases (Skill 3)
- Test execution reports (daily)
- Bug reports (Skill 4)
- Test summary report (end of sprint)

### 10. Testing Tasks
- Test case creation (Days 1-2)
- Test execution (Days 3-7)
- Bug fixing (Days 4-8)
- Regression testing (Days 8-9)
- UAT (Days 9-10)

### 11. Environmental Needs
- Staging access (URLs, credentials)
- Test accounts (customer, admin)
- Test data (products, orders)
- Tools setup (Postman collections, test scripts)

### 12. Responsibilities
- QA Lead: Eslam Mamdouh
- QA Engineers: [Team members]
- Developers: [Team members]
- Product Owner: [Name]
- DevOps: [Name]

### 13. Staffing and Training
- Team assignments
- Required skills (API testing, mobile testing, Arabic language)
- Training needs (new tools, new features)

### 14. Schedule
- Sprint duration
- Testing phases and milestones
- Daily stand-ups
- Demo date

### 15. Risks and Contingencies
- Technical risks (staging instability)
- Resource risks (team availability)
- Timeline risks (scope creep)
- Mitigation strategies

### 16. Approvals
- QA Lead approval
- Product Owner approval
- Development Lead approval

---

## Confluence Test Plan Template
````markdown
# Test Plan: Sprint [Number]

**Test Plan ID:** TP-SPRINT-[XX]-2026
**Version:** 1.0
**Created:** [Date]
**Sprint:** Sprint [Number] ([Start Date] - [End Date])
**Prepared by:** Eslam Mamdouh - QA Lead
**Project:** Atlobha E-commerce Platform
**Environment:** STAGING ONLY

---

## Quick Links
- [Jira Sprint Board](link)
- [User Stories](link to Jira filter)
- [Test Cases](link to Skill 3 output)
- [Bug Reports](link to Jira bugs filter)

---

## 1. Introduction

### 1.1 Purpose
This test plan covers comprehensive testing of all features in Sprint [Number] for the Atlobha e-commerce platform in the **staging environment only**.

### 1.2 Scope

**In Scope:**
- [Total X] user stories
- Staging Web App testing
- Staging Mobile App testing (iOS & Android)
- Staging Dashboard testing
- Staging API testing
- Staging Database validation
- Arabic/English bilingual testing
- KSA-specific features

**Out of Scope:**
- Production environment testing
- Performance testing under production load
- Third-party integrations not available in staging
- [List specific excluded items]

### 1.3 References
| Document | Link |
|----------|------|
| Jira Sprint | [Sprint XX Board](link) |
| User Stories | [Story Filter](link) |
| Design Specs | [Figma](link) |
| API Docs | [Swagger Staging](https://staging-api.atlobha.com/docs) |

---

## 2. Test Items (User Stories from Jira)

| Story ID | Title | Priority | Components | Status |
|----------|-------|----------|------------|--------|
| US-2401 | Customer can filter products | High | Web, Mobile, API | Ready |
| US-2402 | Admin can bulk update inventory | High | Dashboard, API, DB | Ready |
| US-2403 | Arabic product descriptions | Medium | Web, Mobile, DB | Ready |
| ... | ... | ... | ... | ... |

**Total Stories:** [X]
- Critical: [X]
- High: [X]
- Medium: [X]
- Low: [X]

---

## 3. Features to be Tested

### 3.1 High Priority Features

#### Feature: Product Filtering (US-2401)
**Components:** Web App, Mobile Apps, API
**Description:** Customers can filter products by price range (SAR)
**Test Focus:**
- Price range selection (min/max)
- Real-time product updates
- SAR currency display
- Filter persistence
- Mobile responsiveness
- Arabic/English UI

**Staging Details:**
- API: `GET /api/products?min_price=X&max_price=Y`
- Test data: Products range SAR 10 - SAR 5,000
- Test accounts: `customer1@staging.test`, `customer2@staging.test`

---

#### Feature: Bulk Inventory Update (US-2402)
**Components:** Dashboard, API, Database
**Description:** Admin can update inventory quantities for multiple products
**Test Focus:**
- CSV upload functionality
- Bulk validation
- Database updates
- Error handling (invalid quantities, missing SKUs)
- Audit logging

**Staging Details:**
- Dashboard: `https://staging-admin.atlobha.com/inventory`
- API: `POST /api/admin/inventory/bulk-update`
- Test data: CSV with 50 test products
- Admin account: `qa-admin@staging.test`

---

### 3.2 Medium Priority Features
[Continue for all medium priority stories...]

### 3.3 Low Priority Features
[Continue for all low priority stories...]

---

## 4. Features NOT to be Tested

| Feature | Reason | Future Sprint |
|---------|--------|---------------|
| Live payment processing | Staging uses test mode only | N/A |
| Production inventory sync | Not available in staging | Sprint 26 |
| Real SMS notifications | Staging doesn't send SMS | N/A |
| [Feature X] | [Reason] | [Sprint if applicable] |

---

## 5. Test Approach

### 5.1 Test Levels

**Integration Testing** (QA Team)
- API integration testing
- Database integration testing
- Third-party service mocks

**System Testing** (QA Team)
- End-to-end workflows
- Cross-component testing
- Performance on staging data volume
- Security testing (authentication, authorization)

**User Acceptance Testing** (Product Owner + Stakeholders)
- Business workflow validation
- Arabic/English UI validation
- KSA-specific features
- Sign-off for production deployment

---

### 5.2 Test Types

#### Functional Testing
**Coverage:**
- All user stories acceptance criteria
- Business logic validation
- Error handling
- Edge cases

**Components:**
- ✅ Web App (Desktop, Tablet, Mobile browser)
- ✅ Mobile Apps (iOS, Android)
- ✅ Dashboard (Admin functions)
- ✅ APIs (All endpoints)
- ✅ Database (Data integrity)

---

#### UI/UX Testing
**Coverage:**
- Layout and design consistency
- Responsive design (multiple screen sizes)
- Bilingual support (Arabic RTL, English LTR)
- Accessibility (keyboard navigation, screen readers)
- Cross-browser compatibility

**Staging Environment:**
- Browsers: Chrome 120+, Safari 17+, Firefox 120+
- Mobile: iPhone 15 Pro (iOS 17.2), Pixel 7 (Android API 33)
- Tablets: iPad Pro, Samsung Galaxy Tab

---

#### Integration Testing
**Coverage:**
- Web App ↔ API communication
- Mobile Apps ↔ API communication
- Dashboard ↔ API communication
- API ↔ Database operations
- External service integrations (payment gateway test mode)

**Tools:**
- Postman (API testing)
- Charles Proxy (Network debugging)
- Browser DevTools (Network tab)

---

#### Performance Testing (Staging Limitations)
**Coverage:**
- Page load times (<3 seconds)
- API response times (<500ms for read, <2s for write)
- Database query performance
- Concurrent users (up to 20 in staging)

**Note:** Staging has limited resources vs production. Performance testing is indicative only.

---

#### Security Testing
**Coverage:**
- Authentication (login, logout, session management)
- Authorization (role-based access control)
- Input validation (XSS, SQL injection prevention)
- Secure data transmission (HTTPS)
- Password policies
- API token security

**Staging Context:**
- Test credentials only
- No real customer data
- Payment tokens in test mode

---

#### Localization Testing (Arabic/English)
**Coverage:**
- All UI text translated
- RTL layout for Arabic
- LTR layout for English
- Date/time formats
- Number formats (Arabic numerals vs English)
- SAR currency display (ر.س or SAR)
- Language switching

**Test Accounts:**
- Arabic-preferred user: `arabic-user@staging.test`
- English-preferred user: `english-user@staging.test`

---

#### Database Testing
**Coverage:**
- CRUD operations validation
- Data integrity constraints
- Referential integrity
- Transaction handling
- Data migration validation (if schema changes)

**Staging Database:**
- Safe to create/modify/delete test data
- Cannot affect production
- Test data reset available if needed

---

### 5.3 Test Execution Strategy

**Phase 1: Smoke Testing (Day 1)**
- Verify staging deployment successful
- Critical path testing
- Environment health check

**Phase 2: Detailed Testing (Days 2-6)**
- Execute all test cases (Skill 3)
- Log bugs in Jira (Skill 4)
- Daily status updates

**Phase 3: Bug Fixing & Retesting (Days 4-8)**
- Developers fix bugs
- QA retests fixed bugs
- Regression testing for fixes

**Phase 4: Regression Testing (Days 8-9)**
- Full regression suite
- Verify no new issues
- Cross-component validation

**Phase 5: UAT (Days 9-10)**
- Product Owner testing
- Stakeholder sign-off
- Final go/no-go decision

---

## 6. Entry Criteria

Testing can begin when:

- [ ] All user stories in sprint passed User Story QA (Skill 1)
- [ ] Development completed and code merged
- [ ] Code deployed to staging environment
- [ ] Staging environment stable and accessible
- [ ] Test plan approved by stakeholders
- [ ] Test cases created (Skill 3)
- [ ] Test data prepared in staging database
- [ ] Test accounts available (customer, admin)
- [ ] API documentation updated (if changes)
- [ ] DevOps confirms staging readiness

**Verification:**
```bash
# Staging health check
curl https://staging.atlobha.com/health
curl https://staging-api.atlobha.com/health
curl https://staging-admin.atlobha.com/health

# Expected: All return 200 OK
```

---

## 7. Exit Criteria

Testing is complete when:

- [ ] All test cases executed (100%)
- [ ] ≥95% test cases passed
- [ ] All Critical bugs resolved and verified
- [ ] All High bugs resolved or approved for deferral
- [ ] Medium/Low bugs reviewed and prioritized
- [ ] Regression testing passed (no new critical/high bugs)
- [ ] UAT completed and signed off by Product Owner
- [ ] Test summary report published
- [ ] Known issues documented
- [ ] Production deployment plan reviewed

**Metrics:**
- Total test cases: [X]
- Passed: [X] ([X]%)
- Failed: [X] ([X]%)
- Blocked: [X] ([X]%)
- Bugs found: [X] (Critical: [X], High: [X], Medium: [X], Low: [X])

---

## 8. Suspension Criteria

Testing will be suspended if:

**Environment Issues:**
- Staging environment down >2 hours
- Staging database corrupted/unavailable
- Staging API unavailable
- Critical infrastructure failure

**Blocker Bugs:**
- Critical bug blocking >50% of test cases
- Security vulnerability discovered
- Data loss or corruption issue

**Quality Thresholds:**
- >30% test failure rate
- >5 critical bugs open simultaneously
- Unable to complete basic user workflows

### Resumption Requirements

Testing resumes when:
- Environment issues resolved and verified stable
- Blocker bugs fixed and deployed to staging
- QA Lead confirms readiness to resume
- Team notified of resumption

---

## 9. Test Deliverables

### 9.1 Before Testing Begins
- [x] Test Plan (this document)
- [ ] Test Cases (Skill 3) - [Link to Confluence/Jira]
- [ ] Test Data Preparation Checklist
- [ ] Environment Setup Guide

### 9.2 During Testing
- [ ] Daily Test Execution Reports
- [ ] Bug Reports (Skill 4) - [Link to Jira bugs filter]
- [ ] Test Logs and Screenshots
- [ ] Metrics Dashboard

### 9.3 After Testing Complete
- [ ] Test Summary Report
- [ ] Test Coverage Report
- [ ] Defect Report with metrics
- [ ] Regression Test Results
- [ ] UAT Sign-off Document
- [ ] Lessons Learned Document

---

## 10. Test Environment - STAGING ONLY

### 10.1 Staging Web App

**URL:** `https://staging.atlobha.com`

**Browsers & Devices:**
| Browser | Version | OS | Screen Size |
|---------|---------|----|----|
| Chrome | 120+ | Windows 11 | 1920x1080 |
| Chrome | 120+ | macOS Sonoma | 1920x1080 |
| Safari | 17+ | macOS Sonoma | 1920x1080 |
| Safari | 17+ | iOS 17 (iPhone) | 375x667 |
| Firefox | 120+ | Windows 11 | 1920x1080 |

**Test Accounts:**
````
Customer Account 1:
Email: customer1@staging.test
Password: [See QA password manager]
State: Active, has order history

Customer Account 2:
Email: customer2@staging.test
Password: [See QA password manager]
State: New user, no orders

Customer Account 3 (Arabic):
Email: arabic-customer@staging.test
Password: [See QA password manager]
Language: Arabic preferred
````

---

### 10.2 Staging Mobile Apps

**iOS App:**
- Distribution: TestFlight
- Version: [Sprint version]
- Build: [Build number]
- Devices: iPhone 15 Pro (iOS 17.2), iPhone 14 (iOS 17.0)
- Test Apple ID: `qa-ios@atlobha.com`

**Android App:**
- Distribution: Staging APK
- Version: [Sprint version]
- Build: [Build number]
- Devices: Pixel 7 (Android API 33), Samsung Galaxy S23 (Android API 34)
- Install: `adb install atlobha-staging-v[X].apk`

**Test Accounts:** Same as web app

---

### 10.3 Staging Dashboard

**URL:** `https://staging-admin.atlobha.com`

**Admin Accounts:**
````
QA Admin (Full Access):
Email: qa-admin@staging.test
Password: [See QA password manager]
Permissions: All modules

Product Admin:
Email: product-admin@staging.test
Password: [See QA password manager]
Permissions: Products, Inventory

Support Admin:
Email: support-admin@staging.test
Password: [See QA password manager]
Permissions: Orders, Customers
````

---

### 10.4 Staging APIs

**Base URL:** `https://staging-api.atlobha.com`

**Documentation:** `https://staging-api.atlobha.com/swagger`

**Authentication:**
- Type: OAuth 2.0
- Token endpoint: `POST /api/auth/token`
- Test credentials: [See QA password manager]
- Token expiry: 24 hours

**Key Endpoints:**
````
# Products
GET    /api/products
GET    /api/products/{id}
POST   /api/admin/products
PUT    /api/admin/products/{id}
DELETE /api/admin/products/{id}

# Cart
GET    /api/cart
POST   /api/cart/items
PUT    /api/cart/items/{id}
DELETE /api/cart/items/{id}

# Orders
GET    /api/orders
POST   /api/orders
GET    /api/orders/{id}

# Users
GET    /api/users/me
PUT    /api/users/me
POST   /api/users/register
POST   /api/users/login
````

**Tools:**
- Postman Collection: [Link to shared collection]
- Environment Variables: Staging environment pre-configured

---

### 10.5 Staging Database

**Type:** PostgreSQL 15
**Host:** staging-db.atlobha.com
**Database:** atlobha_staging
**Access:** Read-only via staging DB viewer tool
**Write Access:** Only through APIs (no direct SQL)

**Test Data:**
- Products: ~500 test products (SAR 10 - SAR 5,000)
- Customers: 50 test customer accounts
- Orders: 200 test orders (various states)
- Categories: 20 product categories
- Inventory: Varies by product

**Data Reset:**
- Available if needed (contact DevOps)
- Takes ~30 minutes
- Scheduled: Weekly on Sundays 2 AM KSA time

---

### 10.6 Tools and Software

| Tool | Purpose | Access |
|------|---------|--------|
| Jira | Test case management, bug tracking | [Link] |
| Confluence | Documentation, test plans | [Link] |
| Postman | API testing | Desktop app + collections |
| Charles Proxy | Network debugging | Desktop app |
| Browser DevTools | Web debugging | Built-in |
| Figma | Design validation | [Link] |
| Slack | Team communication | #qa-testing channel |

---

## 11. Responsibilities

| Role | Name | Responsibilities |
|------|------|-----------------|
| **QA Lead** | Eslam Mamdouh | Test planning, execution oversight, reporting, sign-off |
| **QA Engineer 1** | [Name] | Web app testing, API testing, bug logging |
| **QA Engineer 2** | [Name] | Mobile app testing (iOS/Android), bug logging |
| **QA Engineer 3** | [Name] | Dashboard testing, database validation, bug logging |
| **Product Owner** | [Name] | Requirements clarification, UAT, sign-off |
| **Dev Lead** | [Name] | Bug prioritization, fix deployment, technical support |
| **Developer 1** | [Name] | Bug fixes (web app, API) |
| **Developer 2** | [Name] | Bug fixes (mobile apps) |
| **DevOps** | [Name] | Staging environment maintenance, deployments |
| **Arabic Translator** | [Name] | Arabic text validation (if needed) |

---

## 12. Schedule

**Sprint Duration:** [Start Date] - [End Date] (10 working days)

| Phase | Days | Start | End | Owner | Status |
|-------|------|-------|-----|-------|--------|
| **Planning** | 1 | Day 0 | Day 1 | QA Lead | ⏳ |
| Test Plan Creation | 0.5 | Day 0 | Day 0 | QA Lead | ⏳ |
| Test Case Creation | 1 | Day 1 | Day 1 | QA Team | ⏳ |
| **Execution** | 5 | Day 2 | Day 6 | QA Team | ⏳ |
| Smoke Testing | 0.5 | Day 2 | Day 2 | QA Team | ⏳ |
| Detailed Testing | 4 | Day 2 | Day 6 | QA Team | ⏳ |
| Daily Reporting | Daily | Day 2 | Day 10 | QA Lead | ⏳ |
| **Bug Fixing** | 4 | Day 4 | Day 8 | Dev Team | ⏳ |
| Bug Triage | Daily | Day 4 | Day 8 | All | ⏳ |
| Bug Fixes | 4 | Day 4 | Day 8 | Developers | ⏳ |
| Bug Retesting | 4 | Day 4 | Day 8 | QA Team | ⏳ |
| **Regression** | 2 | Day 8 | Day 9 | QA Team | ⏳ |
| Full Regression Suite | 2 | Day 8 | Day 9 | QA Team | ⏳ |
| **UAT** | 2 | Day 9 | Day 10 | PO + Team | ⏳ |
| Business Workflow Testing | 1 | Day 9 | Day 9 | PO | ⏳ |
| Sign-off | 1 | Day 10 | Day 10 | PO | ⏳ |

**Daily Stand-ups:** 10:00 AM KSA time
**Demo:** Day 10, 3:00 PM KSA time

---

## 13. Risk Assessment

| Risk | Probability | Impact | Mitigation Strategy | Contingency Plan |
|------|-------------|--------|---------------------|------------------|
| **Staging Environment Instability** | Medium | High | Daily health checks, DevOps monitoring | Switch to backup staging if available, extend timeline if needed |
| **Incomplete Requirements** | Low | High | User Story QA (Skill 1) before sprint, PO availability for clarifications | PO prioritizes clarifications, block story if needed |
| **Resource Unavailability** | Low | Medium | Cross-training team members, backup QA resources | Redistribute workload, extend timeline if critical |
| **Third-party API Issues** | Medium | High | Use mock services for testing, early API validation | Document limitations, test with mocks, retest when API available |
| **Timeline Delays** | Medium | High | Daily progress tracking, early escalation, prioritize critical tests | Reduce scope to critical features, request sprint extension |
| **Test Data Issues** | Medium | Medium | Prepare test data early, automate data setup scripts | Manual data creation, request DB reset if corrupted |
| **Mobile App Build Delays** | Low | Medium | Early build requests, TestFlight/APK ready before sprint | Test on previous build for non-build-specific features |
| **Critical Bug Discovery Late** | Low | High | Early smoke testing, prioritize critical path tests | Emergency fix deployment, regression focused on affected areas |
| **Arabic Translation Issues** | Low | Low | Arabic-speaking QA or translator available | English-only testing, defer Arabic to next sprint if blocker |
| **Payment Gateway Test Mode Issues** | Medium | Medium | Early payment flow testing, mock payment responses if needed | Document payment testing limitations, manual verification |

---

## 14. Test Coverage Matrix

| Feature | User Story | Web | iOS | Android | Dashboard | API | DB | Priority |
|---------|-----------|-----|-----|---------|-----------|-----|----| ---------|
| Product Filtering | US-2401 | ✅ | ✅ | ✅ | ❌ | ✅ | ✅ | Critical |
| Bulk Inventory | US-2402 | ❌ | ❌ | ❌ | ✅ | ✅ | ✅ | High |
| Arabic Descriptions | US-2403 | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | High |
| Checkout Flow | US-2404 | ✅ | ✅ | ✅ | ❌ | ✅ | ✅ | Critical |
| Order Tracking | US-2405 | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | High |
| ... | ... | ... | ... | ... | ... | ... | ... | ... |

**Legend:**
- ✅ Testing required
- ❌ Not applicable
- ⏳ Pending (if feature incomplete)

---

## 15. Atlobha-Specific Testing Requirements

### 15.1 E-commerce Features
- [ ] Product catalog browsing
- [ ] Search functionality (Arabic/English keywords)
- [ ] Shopping cart operations
- [ ] Checkout process (multi-step)
- [ ] Order confirmation
- [ ] Order tracking
- [ ] Account management

### 15.2 SAR Currency
- [ ] All prices displayed in SAR (ر.س)
- [ ] Correct decimal formatting (e.g., 99.99 ر.س)
- [ ] Currency symbol placement (before/after number based on language)
- [ ] No other currencies displayed (USD, EUR, etc.)
- [ ] Price calculations accurate (subtotal, VAT, total)

### 15.3 Bilingual Support (Arabic/English)
- [ ] Language switcher visible and functional
- [ ] All UI text translated correctly
- [ ] Arabic: RTL (Right-to-Left) layout
- [ ] English: LTR (Left-to-Right) layout
- [ ] No mixed text direction issues
- [ ] Numbers formatted correctly per language (Arabic vs English numerals)
- [ ] Date/time formats localized

### 15.4 KSA-Specific Features
- [ ] Saudi address format (with districts, postal code)
- [ ] KSA phone number format (+966)
- [ ] VAT calculation (15%)
- [ ] Saudi payment methods (Mada, STC Pay, etc. in test mode)
- [ ] Saudi national holidays consideration (if applicable)
- [ ] Regional shipping options

### 15.5 Staging-Specific Validations
- [ ] All staging URLs accessible
- [ ] No production data leakage
- [ ] Test payment mode active (no real charges)
- [ ] Test SMS/email goes to test inboxes only
- [ ] Test accounts work correctly
- [ ] Staging database separate from production

---

## 16. Approvals

| Role | Name | Signature | Date | Status |
|------|------|-----------|------|--------|
| QA Lead | Eslam Mamdouh | | | ⏳ Pending |
| Product Owner | [Name] | | | ⏳ Pending |
| Development Lead | [Name] | | | ⏳ Pending |
| Project Manager | [Name] | | | ⏳ Pending |

---

## Appendix

### A. Glossary
- **SAR:** Saudi Riyal (ر.س) - Currency of Saudi Arabia
- **KSA:** Kingdom of Saudi Arabia
- **RTL:** Right-to-Left (Arabic text direction)
- **LTR:** Left-to-Right (English text direction)
- **VAT:** Value Added Tax (15% in KSA)
- **UAT:** User Acceptance Testing
- **Staging:** Pre-production testing environment
- **Mada:** Saudi debit card payment system

### B. Test Case Reference
- Test Cases Document: [Link to Skill 3 output]
- Test Case Template: [Link to template]

### C. Bug Report Template
- Bug Reporting: Use Skill 4 (Bug Report Template)
- Jira Bug Filter: [Link to sprint bugs filter]

### D. Metrics Dashboard
- Test Execution Dashboard: [Link to Jira dashboard]
- Bug Metrics: [Link to bug report]
- Daily Status: Posted in #qa-testing Slack channel

### E. Contact Information
- QA Team Slack: #qa-testing
- Emergency Contact: Eslam Mamdouh (QA Lead) - [phone]
- DevOps On-call: [Link to rotation schedule]

---

**Document Control:**
- Created: [Date]
- Last Updated: [Date]
- Version: 1.0
- Location: Confluence > QA Documentation > Test Plans > Sprint [XX]
- Jira Link: [Sprint XX]

---

*Auto-generated by Test Plan Management Skill (Skill 2)*
*Integrated with Jira/Confluence via Atlassian MCP plugin*
