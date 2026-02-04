# Test Plan — CAR SELLING Sprint
## Atlobha Super App | Project: SA | Epic: SA-29

---

## 1. Introduction

### 1.1 Purpose
This test plan covers the QA strategy for the **Car Pricing** feature set in the Atlobha Super App. The sprint introduces a complete car pricing workflow spanning Admin configuration, Customer order creation, Store offer submission, and Order lifecycle management (confirm, refund, reorder).

### 1.2 Scope
**In Scope (10 stories):**

| Group | Stories | Description |
|-------|---------|-------------|
| A - Admin Setup | SA-2333, SA-2336, SA-2339, SA-2342 | Section creation, brand/store assignment, trim management |
| B - Customer Orders | SA-2345, SA-2348, SA-2351 | Create order, confirm order, refund order |
| C - Store Operations | SA-2357 | Store submits price offers |
| D - Dashboard Views | SA-2361, SA-2364 | List & view order details for admins/stores |

**Out of Scope:**
- SA-2354 (Reorder) — BLOCKED, no description/AC defined
- Existing marketplace/checkout features (unless regression)
- Performance/load testing (separate plan)

### 1.3 Test Environment
| Component | Environment | URL/Details |
|-----------|-------------|-------------|
| Mobile App (iOS) | Staging | TestFlight build |
| Mobile App (Android) | Staging | Internal track APK |
| Admin Dashboard | Staging | Staging dashboard URL |
| Store Dashboard | Staging | Staging store portal URL |
| Backend APIs | Staging | Staging API gateway |
| Database | Staging DB | app_sections, pricing_orders, offers tables |
| Payment Gateway | Sandbox | Credit/Debit, Apple Pay, Tabby, Tamara, MisPay |
| Notification Service | Staging | Push + SMS + Email |

### 1.4 Roles
| Role | Responsibility |
|------|----------------|
| QA Lead | Test plan ownership, review, sign-off |
| QA Engineer(s) | Test case execution, defect reporting |
| Dev Team | Bug fixes, environment support |
| Product Owner | AC clarification, UAT sign-off |

---

## 2. Test Strategy

### 2.1 Test Levels

| Level | Coverage | Tools |
|-------|----------|-------|
| **API Testing** | All backend endpoints (CRUD, payments, offers) | Postman / REST client |
| **UI Testing - Dashboard** | Admin & Store dashboard flows | Browser (Chrome, Safari) |
| **UI Testing - Mobile** | Customer app flows | iOS + Android devices |
| **Integration Testing** | Payment gateways, notifications, wallet | End-to-end staging |
| **Regression Testing** | Existing order flows, checkout, login | Automated suite + manual |

### 2.2 Test Types

| Type | Description |
|------|-------------|
| Functional | Verify each AC per story |
| Negative | Invalid inputs, unauthorized access, edge cases |
| Boundary | Limits on fields, price values, percentage configs |
| Localization | Arabic/English display, RTL layout, bilingual data |
| Permission/Role | Admin vs Store vs Customer access control |
| Payment | All supported methods + promo + wallet combinations |
| Notification | Push/SMS/Email triggers at each lifecycle event |

### 2.3 Test Priority Matrix

| Priority | Criteria | Stories |
|----------|----------|---------|
| **P0 - Critical** | Core order flow (create → price → confirm) | SA-2345, SA-2357, SA-2348 |
| **P1 - High** | Money flows (refund, payments, fees) | SA-2351, SA-2345 (checkout) |
| **P2 - Medium** | Admin config & data management | SA-2333, SA-2336, SA-2339, SA-2342 |
| **P3 - Low** | Dashboard read-only views | SA-2361, SA-2364 |

---

## 3. Test Execution Order (Dependencies)

The stories have natural dependencies. Testing must follow this sequence:

```
Phase 1: Admin Setup (prerequisite for all)
  SA-2333 → Create Car Pricing Section
  SA-2336 → Assign Brands to Section
  SA-2339 → Assign Stores to Section
  SA-2342 → Create Trims for Car Models

Phase 2: Customer Order Flow
  SA-2345 → Create Car Pricing Order (depends on Phase 1)

Phase 3: Store Response
  SA-2357 → Store Submits Price Offer (depends on SA-2345)

Phase 4: Order Completion
  SA-2348 → Customer Confirms Offer (depends on SA-2357)
  SA-2351 → Customer Requests Refund (depends on SA-2345 + time/offer conditions)

Phase 5: Dashboard Views
  SA-2361 → List Orders (depends on orders existing)
  SA-2364 → View Order Details (depends on orders existing)
```

---

## 4. Feature Test Summaries

### 4.1 SA-2333 — Create New Section for Atlobha Car Pricing

**Objective:** Verify "Car Pricing" section is created in DB and dashboard settings.

| Area | Test Focus |
|------|------------|
| Backend | `app_sections` table entry with correct slug (`car_pricing`), ID, ordering |
| Dashboard | Section appears in Settings → App Sections |
| Toggle | Active/inactive toggle works, reflected in API |
| API | GET sections returns `car_pricing` when active, excludes when inactive |
| Naming | Follows Atlobha naming conventions |

**Estimated Test Cases:** 8-10

---

### 4.2 SA-2336 — Assign Car Brands to Car Pricing Section

**Objective:** Verify brands can be assigned/unassigned and filtering works.

| Area | Test Focus |
|------|------------|
| Dashboard | Multi-select brand assignment UI |
| Assignment | Add one brand, add multiple, remove brand |
| Filtering | Only assigned brands appear in app, API, dashboard |
| API | Pricing-related endpoints exclude unassigned brands |
| Edge Cases | Assign all brands, remove all brands, re-assign |

**Estimated Test Cases:** 10-12

---

### 4.3 SA-2339 — Assign Stores to Car Pricing Section

**Objective:** Verify store subscription model and request routing.

| Area | Test Focus |
|------|------------|
| Dashboard | Add/remove store assignment |
| Subscription | Only subscribed stores receive pricing requests |
| Routing | Pricing requests sent only to assigned+subscribed stores |
| Exclusion | Non-subscribed stores excluded from notifications/workflows |
| Independence | Store assignment is separate from brand-store relationship |

**Estimated Test Cases:** 12-15

---

### 4.4 SA-2342 — Create Trims with Localized Specifications

**Objective:** Verify trim CRUD and bilingual spec management.

| Area | Test Focus |
|------|------------|
| Trim CRUD | Create, edit, delete trims per model |
| Trim Fields | Name (AR+EN), model ID, active/inactive, display order |
| Spec CRUD | Add, edit, delete key-value specs (AR+EN) |
| Localization | Display based on user language, fallback logic |
| Clone | Clone specs from another trim |
| API | Trims retrievable for listings, comparison, pricing |

**Estimated Test Cases:** 20-25

---

### 4.5 SA-2345 — Create Car Pricing Order

**Objective:** Verify the full order creation flow from car selection to payment.

| Area | Test Focus |
|------|------------|
| Step 1 | Cascading: Brand → Model → Year → Trim selection |
| Other Trim | Manual trim entry when "Other" selected |
| Spec Preview | Read-only trim specifications shown |
| Buying Method | Cash / Installments selection |
| Service Fee | Auto-calculated from Dashboard General Settings |
| Promo Code | Apply valid, invalid, expired codes |
| Wallet | Full payment, partial payment, insufficient balance |
| Payments | Credit/Debit, Apple Pay, Tabby, Tamara, MisPay |
| Success | Order created, notification sent to eligible stores |
| Failures | Payment failure, network error, session timeout |

**Estimated Test Cases:** 30-35

---

### 4.6 SA-2348 — Confirm Car Pricing Order

**Objective:** Verify offer selection, confirmation fee payment, and status transitions.

| Area | Test Focus |
|------|------------|
| Offer Review | User sees all received offers with details |
| Fee Calculation | Confirmation amount = X% of offer price (default 2%) |
| Payment | All methods + promo + wallet |
| Status Change | Confirmed offer → "confirmed", others → "rejected" |
| Notifications | User + store receive confirmation notifications |
| Admin Config | Edit confirmation % in Settings, verify recalculation |
| Admin View | View all confirmed orders, amounts, linked data |
| Store View | Store sees "Confirmed" status + user details |

**Estimated Test Cases:** 25-30

---

### 4.7 SA-2351 — Refund Car Pricing Order

**Objective:** Verify refund eligibility, request flow, and admin management.

| Area | Test Focus |
|------|------------|
| Eligibility | Refund button appears when: 0 offers OR <3 offers after deadline |
| Timing | Configurable deadline (default 72h) |
| Threshold | Configurable offer count (default 3) |
| Request Flow | User clicks refund → sees reason + amount → confirms |
| Refund Target | Wallet refund vs original payment method (admin config) |
| Admin | View requests, approve/reject, configure settings |
| One-Time | Refund requested only once per order |
| Status | Order becomes "refunded" after approval |
| Audit | All refund actions logged |
| Edge Cases | Exactly 3 offers (no refund), 2 offers at deadline, 0 offers |

**Estimated Test Cases:** 20-25

---

### 4.8 SA-2357 — Price Car Pricing Order (Store Side)

**Objective:** Verify store can view orders and submit price offers.

| Area | Test Focus |
|------|------------|
| Visibility | Store sees only orders for assigned brands + subscribed service |
| Order Info | Order#, date, brand/model/year/trim, buying method, region |
| Offer Submit | Price (required), delivery time (required), optional fields |
| One Offer | Only one active offer per store per order |
| Edit/Withdraw | Editable until user accepts; withdraw available |
| Isolation | Store cannot see other stores' offers |
| Validation | Price + delivery required, timestamp/version saved |
| History | Version tracking on each update |

**Estimated Test Cases:** 20-25

---

### 4.9 SA-2361 — List Pricing Orders (Admin & Store)

**Objective:** Verify order list displays correct data per role.

| Area | Test Focus |
|------|------------|
| Admin View | Sees all orders with all fields |
| Store View | Sees only orders for their assigned brands |
| Fields | Order ID, reference, car details, status, customer info, payment, date, source |
| Data Accuracy | Cross-check with DB records |
| Empty State | No orders scenario |

**Estimated Test Cases:** 10-12

---

### 4.10 SA-2364 — View Pricing Order Details (Admin & Store)

**Objective:** Verify order detail page with role-based access control.

| Area | Test Focus |
|------|------------|
| Admin Access | View all orders, see all offers from all stores |
| Store Access | View only assigned brand orders, see only own offer |
| Sections | Order info, car details, user details, offer info |
| Permission | Store cannot see competitor offers |
| Data | All fields populated correctly |

**Estimated Test Cases:** 12-15

---

## 5. Cross-Cutting Test Concerns

### 5.1 Localization (AR/EN)
- All UI text displays correctly in Arabic and English
- RTL layout for Arabic
- Bilingual data (trims, specs) renders per user language
- Fallback when one language is missing

### 5.2 Payment Integration
- All 6+ payment methods tested in sandbox
- Promo code + wallet combination scenarios
- Payment failure handling and retry
- Refund processing to wallet and original method

### 5.3 Notifications
- Push notifications for: new order (store), offer received (user), confirmation (both), refund (user)
- Email and SMS where applicable
- Notification content accuracy (AR/EN)

### 5.4 Role-Based Access
- Admin: full access to all data and configurations
- Store: scoped to assigned brands + own offers only
- Customer: own orders only
- Unauthorized access attempts return proper errors

### 5.5 Data Integrity
- Order status transitions follow defined state machine
- No orphaned records on payment failure
- Concurrent offer submissions handled correctly

---

## 6. Entry & Exit Criteria

### Entry Criteria
- [ ] All Phase 1 (Admin Setup) stories deployed to staging
- [ ] Staging environment stable with test data
- [ ] Payment sandbox credentials configured
- [ ] Test accounts created (Admin, Store, Customer)

### Exit Criteria
- [ ] All P0 test cases pass (100%)
- [ ] All P1 test cases pass (100%)
- [ ] P2/P3 test cases pass (>95%)
- [ ] No open Critical or High severity bugs
- [ ] All Medium bugs triaged and accepted by PO
- [ ] Regression suite passes

---

## 7. Risk Register

| Risk | Impact | Mitigation |
|------|--------|------------|
| SA-2354 (Reorder) has no AC | Cannot test reorder flow | Escalate to PO for story definition |
| Payment sandbox instability | Blocks checkout testing | Prepare mock payment fallback |
| Race condition on offer confirm/withdraw | Data inconsistency | Test concurrent scenarios explicitly |
| Store subscription expiry mid-order | Undefined behavior | Raise question to PO, add exploratory test |
| Refund + Confirm conflict | User could try both | Verify mutual exclusion logic |

---

## 8. Test Case Estimates

| Story | Est. Test Cases | Priority |
|-------|----------------|----------|
| SA-2333 | 8-10 | P2 |
| SA-2336 | 10-12 | P2 |
| SA-2339 | 12-15 | P2 |
| SA-2342 | 20-25 | P2 |
| SA-2345 | 30-35 | P0 |
| SA-2348 | 25-30 | P0 |
| SA-2351 | 20-25 | P1 |
| SA-2357 | 20-25 | P0 |
| SA-2361 | 10-12 | P3 |
| SA-2364 | 12-15 | P3 |
| **Total** | **~170-200** | |

---

## 9. Defect Management

- **Tool:** Jira (project SA)
- **Severity Levels:** Critical / High / Medium / Low
- **Bug ticket fields:** Steps to reproduce, expected vs actual, screenshots/video, environment, story link
- **SLA:** Critical bugs fixed same day, High within 24h, Medium within sprint

---

## 10. Sign-Off

| Role | Name | Date | Status |
|------|------|------|--------|
| QA Lead | | | Pending |
| Product Owner | | | Pending |
| Dev Lead | | | Pending |

---

*Generated: 2026-02-02 | Sprint: Atlobha Car Pricing | Project: SA*
