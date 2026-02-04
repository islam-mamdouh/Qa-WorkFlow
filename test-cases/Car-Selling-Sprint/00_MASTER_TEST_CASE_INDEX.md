# Master Test Case Index — CAR SELLING Sprint
## Atlobha Super App | Sprint: Atlobha Car Pricing | Epic: SA-29

---

## Summary

| # | Phase | Story | File | Test Cases | Priority |
|---|-------|-------|------|------------|----------|
| 1 | Phase 1 | SA-2333 - Create Car Pricing Section | `Phase1_SA-2333_Create_Car_Pricing_Section.md` | 10 | P2 |
| 2 | Phase 1 | SA-2336 - Assign Car Brands | `Phase1_SA-2336_Assign_Car_Brands.md` | 12 | P2 |
| 3 | Phase 1 | SA-2339 - Assign Stores | `Phase1_SA-2339_Assign_Stores.md` | 14 | P2 |
| 4 | Phase 1 | SA-2342 - Create Trims & Specs | `Phase1_SA-2342_Create_Trims_Specs.md` | 21 | P2 |
| 5 | Phase 2 | SA-2345 - Create Car Pricing Order | `Phase2_SA-2345_Create_Car_Pricing_Order.md` | 31 | P0 |
| 6 | Phase 3 | SA-2357 - Price Car Pricing Order (Store) | `Phase3_SA-2357_Price_Car_Pricing_Order.md` | 20 | P0 |
| 7 | Phase 4 | SA-2348 - Confirm Car Pricing Order | `Phase4_SA-2348_Confirm_Car_Pricing_Order.md` | 25 | P0 |
| 8 | Phase 4 | SA-2351 - Refund Car Pricing Order | `Phase4_SA-2351_Refund_Car_Pricing_Order.md` | 25 | P1 |
| 9 | Phase 5 | SA-2361 - List Pricing Orders | `Phase5_SA-2361_List_Pricing_Orders.md` | 12 | P3 |
| 10 | Phase 5 | SA-2364 - View Pricing Order Details | `Phase5_SA-2364_View_Pricing_Order_Details.md` | 15 | P3 |
| | | | **TOTAL** | **185** | |

---

## Blocked Story

| Story | Reason | Action |
|-------|--------|--------|
| SA-2354 - Reorder Pricing Car Order | No description or acceptance criteria | Escalate to PO for story definition |

---

## Test Case ID Convention

Format: `TC-{StoryNumber}-{SequenceNumber}`
Example: `TC-2345-001` = First test case for story SA-2345

---

## Test Type Distribution

| Type | Count (approx) |
|------|----------------|
| Functional (Happy Path) | ~80 |
| Negative / Edge Cases | ~40 |
| API / Backend | ~25 |
| Localization (AR/EN) | ~10 |
| Permission / Role-Based | ~15 |
| Payment Integration | ~15 |

---

## Execution Priority

**Run Order:**
1. **P0 (76 cases):** SA-2345, SA-2357, SA-2348 — Core order lifecycle
2. **P1 (25 cases):** SA-2351 — Refund flow (money)
3. **P2 (57 cases):** SA-2333, SA-2336, SA-2339, SA-2342 — Admin setup
4. **P3 (27 cases):** SA-2361, SA-2364 — Dashboard views

> Note: Phase 1 (P2) must execute FIRST as prerequisite, then P0 stories depend on setup being complete.

---

## Files Location

All test case files saved to:
```
/Users/eslammamdouh/Qa_WorkFlow/test-cases/
```

Test plan saved to:
```
/Users/eslammamdouh/Qa_WorkFlow/test-plans/CAR_SELLING_Sprint_Test_Plan.md
```

---

*Generated: 2026-02-02 | Sprint: Atlobha Car Pricing*
