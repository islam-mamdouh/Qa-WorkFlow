# Test Cases — SA-2357: Price Car Pricing Order (تسعير طلب السيارة)
**Priority:** P0 - Critical | **Phase:** 3 - Store Response | **Environment:** Staging Store Dashboard + API

---

## VISIBILITY & ACCESS

### TC-2357-001: Store sees only orders for assigned brands
**Type:** UI - Store Dashboard
**Precondition:** Store A assigned to Toyota. Orders exist for Toyota and Ford.
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Login as Store A | Dashboard loads |
| 2 | Navigate to Car Pricing Orders | Order list visible |
| 3 | Verify Toyota orders appear | Present |
| 4 | Verify Ford orders do NOT appear | Absent |

---

### TC-2357-002: Store sees only orders if subscribed to Car Pricing service
**Type:** UI - Store Dashboard
**Precondition:** Store B linked to Toyota but NOT subscribed to Car Pricing
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Login as Store B | Dashboard loads |
| 2 | Car Pricing section not accessible or empty | No orders visible |

---

### TC-2357-003: Store cannot see other stores' offers
**Type:** UI - Store Dashboard
**Precondition:** Store A and Store C both submitted offers for same order
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Login as Store A | Dashboard loads |
| 2 | Open the pricing order | Order details visible |
| 3 | View offers section | Only Store A's own offer shown |
| 4 | No reference to Store C's offer | Confirmed isolated |

---

## ORDER INFO DISPLAYED

### TC-2357-004: Verify all order info fields shown to store
**Type:** UI - Store Dashboard
**Precondition:** Pricing order exists
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Open a pricing order | Order detail loads |
| 2 | Verify Order number visible | Shown |
| 3 | Verify Order date visible | Shown |
| 4 | Verify Brand / Model / Year / Trim | All shown correctly |
| 5 | Verify Buying method (Cash/Installments) | Shown |
| 6 | Verify User region (if provided) | Shown or "N/A" |

---

## OFFER SUBMISSION

### TC-2357-005: Submit offer with all required fields (happy path)
**Type:** UI - Store Dashboard
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Open pricing order → Click "Submit Offer" | Offer form appears |
| 2 | Enter Price: 85,000 SAR | Filled |
| 3 | Enter Delivery Time: 14 days | Filled |
| 4 | Save offer | Offer submitted successfully |
| 5 | Offer status = "submitted" | Confirmed |

---

### TC-2357-006: Submit offer with all optional fields
**Type:** UI - Store Dashboard
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Enter Price: 85,000 SAR | Filled |
| 2 | Enter Price before discount: 90,000 SAR | Filled |
| 3 | Enter Delivery Time: 14 days | Filled |
| 4 | Enter Notes: "Includes free tinting" | Filled |
| 5 | Enter Additional features: "2-year warranty, free maintenance" | Filled |
| 6 | Enter Offer expiration: 7 days | Filled |
| 7 | Enter Installment details (if applicable) | Filled |
| 8 | Save | All fields persisted |

---

### TC-2357-007: Edit submitted offer before user acceptance
**Type:** UI - Store Dashboard
**Precondition:** Offer submitted, user has NOT accepted any offer
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Open submitted offer | Current offer data loaded |
| 2 | Change price from 85,000 to 82,000 | Field updated |
| 3 | Save | Offer updated |
| 4 | Verify timestamp/version updated | New version recorded |

---

### TC-2357-008: Withdraw submitted offer before user acceptance
**Type:** UI - Store Dashboard
**Precondition:** Offer submitted, not yet accepted
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Open submitted offer | Offer visible |
| 2 | Click "Withdraw Offer" | Confirmation dialog |
| 3 | Confirm withdrawal | Offer removed/status = "withdrawn" |
| 4 | User no longer sees this offer | Confirmed |

---

### TC-2357-009: Only one active offer per store per order
**Type:** UI - Store Dashboard
**Precondition:** Store A already submitted offer for Order #100
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Try to submit another offer for Order #100 | Blocked: "You already have an active offer" |
| 2 | Only edit/withdraw options available | Confirmed |

---

### TC-2357-010: Offer versioning — verify history saved
**Type:** API / Backend
**Precondition:** Offer edited 3 times
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Query offer history/versions for the offer | 3 version records exist |
| 2 | Each version has timestamp | Unique timestamps |
| 3 | Price change trail visible | 85000 → 82000 → 80000 |

---

## VALIDATION

### TC-2357-011: Negative — Submit offer without price
**Type:** UI - Store Dashboard
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Leave Price field empty | -- |
| 2 | Enter Delivery Time: 14 days | Filled |
| 3 | Try to save | Validation error: "Price is required" |

---

### TC-2357-012: Negative — Submit offer without delivery time
**Type:** UI - Store Dashboard
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Enter Price: 85,000 SAR | Filled |
| 2 | Leave Delivery Time empty | -- |
| 3 | Try to save | Validation error: "Delivery time is required" |

---

### TC-2357-013: Negative — Submit offer with zero or negative price
**Type:** UI - Store Dashboard
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Enter Price: 0 | Try to save |
| 2 | Validation error | "Price must be greater than 0" |
| 3 | Enter Price: -5000 | Validation error |

---

### TC-2357-014: Negative — Edit offer after user has accepted another offer
**Type:** UI - Store Dashboard
**Precondition:** User confirmed a different store's offer for same order
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Open Store A's offer for this order | Offer visible |
| 2 | Try to edit | Blocked: order is finalized |
| 3 | Try to withdraw | Blocked or not applicable |

---

### TC-2357-015: Negative — Unsubscribed store tries to submit offer via API
**Type:** API
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | POST /pricing-orders/{id}/offers as unsubscribed store | 403 Forbidden |

---

## MULTI-STORE SCENARIOS

### TC-2357-016: Multiple stores submit offers for same order
**Type:** Integration
**Precondition:** 3 stores assigned to brand
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Store A submits offer: 85,000 SAR | Submitted |
| 2 | Store B submits offer: 82,000 SAR | Submitted |
| 3 | Store C submits offer: 88,000 SAR | Submitted |
| 4 | User sees all 3 offers | All visible to customer |
| 5 | Each store sees only their own | Isolation confirmed |

---

### TC-2357-017: Store submits offer then order gets refunded
**Type:** Integration
**Precondition:** Store submitted offer, then user requests refund
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Store A submitted offer | Active |
| 2 | User gets refund (order status = refunded) | -- |
| 3 | Store A sees order status updated | "Refunded" or "Cancelled" |
| 4 | Offer no longer actionable | Edit/withdraw disabled |

---

### TC-2357-018: Verify offer data in API response
**Type:** API
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | GET /pricing-orders/{id}/offers (as store) | 200 OK |
| 2 | Response contains only this store's offer | Single offer object |
| 3 | Fields: price, delivery_time, notes, features, expiration, status, timestamps | All present |

---

### TC-2357-019: Arabic language — offer submission flow
**Type:** UI - Store Dashboard (Localization)
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Set dashboard to Arabic | RTL layout |
| 2 | Submit offer with Arabic notes | Saved correctly |
| 3 | All labels in Arabic | Confirmed |

---

### TC-2357-020: Offer expiration duration
**Type:** Integration
**Precondition:** Store sets offer expiration = 3 days
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Submit offer with expiration = 3 days | Saved |
| 2 | After 3 days, check offer status | Expired / no longer selectable by user |

---

**Total Test Cases: 20**
