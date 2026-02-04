# Test Cases — SA-2345: Create Car Pricing Order (طلب تسعير سيارة)
**Priority:** P0 - Critical | **Phase:** 2 - Customer Order | **Environment:** Staging App + API + Payment Sandbox

---

## STEP 1 — SELECT CAR DETAILS

### TC-2345-001: Select brand, model, year, trim (happy path)
**Type:** Mobile UI
**Precondition:** Customer logged in, brands/models/years/trims configured
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Open Car Pricing section | Section loads |
| 2 | Select brand: Toyota | Models filtered to Toyota models |
| 3 | Select model: Camry | Years filtered to available Camry years |
| 4 | Select year: 2025 | Trims filtered to 2025 Camry trims |
| 5 | Select trim: GLE | Trim selected, specs preview visible |

---

### TC-2345-002: Verify cascading filter — brand change resets dependent fields
**Type:** Mobile UI
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Select Toyota → Camry → 2025 → GLE | All filled |
| 2 | Change brand to Ford | Model, Year, Trim reset to empty |
| 3 | Only Ford models shown | Confirmed |

---

### TC-2345-003: Select "Other Trim" and enter manual trim name
**Type:** Mobile UI
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Select brand → model → year | Trim list shown |
| 2 | Select "Other Trim" option | Text input field appears |
| 3 | Enter "Special Edition XR" | Text accepted |
| 4 | Proceed to next step | Order includes manual trim name |

---

### TC-2345-004: View trim specifications (read-only preview)
**Type:** Mobile UI
**Precondition:** Selected trim has specs configured
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Select a trim with specs | Spec preview section appears |
| 2 | Verify specs are displayed (Engine, Transmission, etc.) | Correct data shown |
| 3 | Try to edit specs | Not editable (read-only) |

---

### TC-2345-005: Verify specs display in user's selected language
**Type:** Mobile UI
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Set app to Arabic → view specs | Arabic keys and values |
| 2 | Set app to English → view specs | English keys and values |

---

## STEP 2 — CHOOSE BUYING METHOD

### TC-2345-006: Select Cash buying method
**Type:** Mobile UI
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Complete car selection | Buying method screen appears |
| 2 | Select "Cash" (نقدًا) | Cash selected |
| 3 | Proceed | Order proceeds with buying_method = cash |

---

### TC-2345-007: Select Installments buying method
**Type:** Mobile UI
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Select "Installments" (تقسيط) | Installments selected |
| 2 | Proceed | Order proceeds with buying_method = installments |

---

## STEP 3 — REVIEW AND CHECKOUT

### TC-2345-008: Service fee auto-calculated from settings
**Type:** Mobile UI + API
**Precondition:** Dashboard General Settings has service fee configured (e.g., 50 SAR)
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Reach checkout screen | Service fee displayed |
| 2 | Verify fee matches Dashboard General Settings value | 50 SAR shown |
| 3 | Change fee in dashboard to 75 SAR | Updated |
| 4 | New order checkout | 75 SAR shown |

---

### TC-2345-009: Apply valid promo code
**Type:** Mobile UI
**Precondition:** Valid promo code exists (e.g., "CAR20" = 20% off)
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Enter promo code "CAR20" | Code applied |
| 2 | Verify discount calculated correctly | Fee reduced by 20% |
| 3 | Total updated | Correct total shown |

---

### TC-2345-010: Apply invalid promo code
**Type:** Mobile UI
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Enter promo code "INVALID123" | Error: "Invalid promo code" |
| 2 | Fee unchanged | Original amount shown |

---

### TC-2345-011: Apply expired promo code
**Type:** Mobile UI
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Enter expired promo code | Error: "Promo code expired" |
| 2 | Fee unchanged | Original amount |

---

### TC-2345-012: Pay using Atlobha wallet — full balance
**Type:** Mobile UI
**Precondition:** Wallet balance >= service fee
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Toggle "Use Wallet" | Wallet balance shown |
| 2 | Wallet covers full amount | No additional payment needed |
| 3 | Confirm | Payment from wallet, order created |

---

### TC-2345-013: Pay using Atlobha wallet — partial balance
**Type:** Mobile UI
**Precondition:** Wallet balance < service fee (e.g., wallet = 20, fee = 50)
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Toggle "Use Wallet" | 20 SAR deducted from total |
| 2 | Remaining: 30 SAR | Payment method selection for remainder |
| 3 | Pay remaining with credit card | Order created |

---

### TC-2345-014: Pay with Credit/Debit card
**Type:** Mobile UI + Payment
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Select Credit/Debit card | Card input form appears |
| 2 | Enter valid sandbox card details | Card accepted |
| 3 | Confirm payment | Payment successful, order created |

---

### TC-2345-015: Pay with Apple Pay
**Type:** Mobile UI (iOS only)
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Select Apple Pay | Apple Pay sheet appears |
| 2 | Authenticate with Face ID / Touch ID | Payment processed |
| 3 | Order created | Success |

---

### TC-2345-016: Pay with Tabby (BNPL)
**Type:** Mobile UI
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Select Tabby | Tabby flow initiated |
| 2 | Complete Tabby sandbox approval | Payment approved |
| 3 | Order created | Success |

---

### TC-2345-017: Pay with Tamara (BNPL)
**Type:** Mobile UI
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Select Tamara | Tamara flow initiated |
| 2 | Complete Tamara sandbox approval | Payment approved |
| 3 | Order created | Success |

---

### TC-2345-018: Pay with MisPay (BNPL)
**Type:** Mobile UI
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Select MisPay | MisPay flow initiated |
| 2 | Complete sandbox approval | Payment approved |
| 3 | Order created | Success |

---

### TC-2345-019: Verify order created successfully after payment
**Type:** API + DB
**Precondition:** Payment completed
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Check API: GET /pricing-orders/{id} | Order exists with correct car details, buying method, payment status |
| 2 | Check DB: pricing_orders table | Record created with all fields |
| 3 | Order status = "pending" or "awaiting_offers" | Correct initial status |

---

### TC-2345-020: Verify notification sent to assigned stores
**Type:** Integration
**Precondition:** Order created for Toyota, 2 stores assigned to Toyota
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Check Store A notifications | Push notification received about new pricing order |
| 2 | Check Store B notifications | Push notification received |
| 3 | Check Store C (not assigned to Toyota) | No notification |

---

### TC-2345-021: Verify order details include all submitted data
**Type:** API
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | GET /pricing-orders/{id} | Response includes: |
| 2 | brand, model, year, trim | All correct |
| 3 | buying_method | "cash" or "installments" |
| 4 | payment_status | "paid" |
| 5 | service_fee, discount, total_paid | Correct amounts |

---

### TC-2345-022: Promo code + Wallet combination
**Type:** Mobile UI
**Precondition:** Fee=50, promo=20% off (=40), wallet=15
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Apply promo code | Fee becomes 40 SAR |
| 2 | Toggle wallet | 15 deducted, remaining = 25 |
| 3 | Pay 25 with card | Order created, total breakdown correct |

---

## NEGATIVE TESTS

### TC-2345-023: Payment failure — declined card
**Type:** Mobile UI
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Enter sandbox declined card details | Payment rejected |
| 2 | Error message displayed | "Payment declined" |
| 3 | Order NOT created | No record in DB |
| 4 | User can retry | Retry option available |

---

### TC-2345-024: Proceed without selecting all car details
**Type:** Mobile UI
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Select brand only, try to proceed | Blocked: "Please select model" |
| 2 | Select brand + model, try to proceed | Blocked: "Please select year" |
| 3 | All fields required before checkout | Validation enforced |

---

### TC-2345-025: Proceed without selecting buying method
**Type:** Mobile UI
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Complete car selection, skip buying method | Blocked: "Please select buying method" |

---

### TC-2345-026: "Other Trim" with empty text
**Type:** Mobile UI
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Select "Other Trim" | Text field appears |
| 2 | Leave empty, try to proceed | Validation: "Please enter trim details" |

---

### TC-2345-027: Wallet with zero balance
**Type:** Mobile UI
**Precondition:** Wallet balance = 0
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Toggle "Use Wallet" | Shows 0 balance, no deduction |
| 2 | Full amount required via payment method | Correct total |

---

### TC-2345-028: Order as guest (not logged in)
**Type:** Mobile UI
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Navigate to Car Pricing without login | Login prompt appears |
| 2 | Cannot proceed to order without authentication | Blocked |

---

### TC-2345-029: Verify order in "My Orders" after creation
**Type:** Mobile UI
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Create order successfully | Order created |
| 2 | Navigate to My Orders → Car Pricing | Order visible |
| 3 | Status shown | Correct initial status |

---

### TC-2345-030: Verify order on iOS and Android
**Type:** Mobile UI (Cross-platform)
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Complete full order flow on iOS | Order created |
| 2 | Complete full order flow on Android | Order created |
| 3 | Both orders visible in backend | Confirmed |

---

### TC-2345-031: Arabic language — full order flow
**Type:** Mobile UI (Localization)
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Set app to Arabic | RTL layout |
| 2 | Complete full order creation in Arabic | All labels, buttons, specs in Arabic |
| 3 | Order created successfully | Correct data stored |

---

**Total Test Cases: 31**
