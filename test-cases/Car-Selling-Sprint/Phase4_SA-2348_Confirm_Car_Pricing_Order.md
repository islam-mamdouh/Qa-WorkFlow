# Test Cases — SA-2348: Confirm Car Pricing Order (تأكيد طلب التسعير)
**Priority:** P0 - Critical | **Phase:** 4 - Order Completion | **Environment:** Staging App + Dashboard + Payment Sandbox

---

## USER SIDE — OFFER REVIEW & CONFIRMATION

### TC-2348-001: View all received offers for a pricing order
**Type:** Mobile UI
**Precondition:** User has a pricing order with 3 store offers received
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Open My Orders → Car Pricing → select order | Order details load |
| 2 | View "Offers" section | All 3 offers listed |
| 3 | Each offer shows: store name, price, delivery time, notes | All fields visible |

---

### TC-2348-002: Confirmation fee calculated correctly (default 2%)
**Type:** Mobile UI
**Precondition:** Offer price = 100,000 SAR, admin config = 2%
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Select an offer (100,000 SAR) | Offer selected |
| 2 | Confirmation fee shown | 2,000 SAR (2% of 100,000) |
| 3 | Verify calculation is percentage-based | Correct |

---

### TC-2348-003: Confirmation fee updates when admin changes percentage
**Type:** Mobile UI + Dashboard
**Precondition:** Admin changes confirmation % from 2% to 5%
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Admin goes to Settings → General → Car Pricing Confirmation % | Current: 2% |
| 2 | Change to 5%, save | Saved |
| 3 | User selects offer of 100,000 SAR | Fee = 5,000 SAR |

---

### TC-2348-004: Confirm offer — pay with Credit/Debit card
**Type:** Mobile UI + Payment
**Precondition:** Offer selected, fee = 2,000 SAR
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Proceed to payment | Payment screen |
| 2 | Select Credit/Debit card | Card form |
| 3 | Enter valid sandbox card | Accepted |
| 4 | Confirm payment | Success |
| 5 | Offer status → "confirmed" | Status updated |

---

### TC-2348-005: Confirm offer — pay with Apple Pay
**Type:** Mobile UI (iOS)
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Select Apple Pay | Apple Pay sheet |
| 2 | Authenticate | Payment processed |
| 3 | Offer confirmed | Success |

---

### TC-2348-006: Confirm offer — pay with Tabby
**Type:** Mobile UI
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Select Tabby | Tabby flow |
| 2 | Approve in sandbox | Payment approved |
| 3 | Offer confirmed | Success |

---

### TC-2348-007: Confirm offer — pay with wallet (full)
**Type:** Mobile UI
**Precondition:** Wallet balance >= confirmation fee
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Toggle wallet | Full amount covered |
| 2 | Confirm | Payment from wallet, offer confirmed |

---

### TC-2348-008: Confirm offer — apply promo code + wallet partial
**Type:** Mobile UI
**Precondition:** Fee=2000, promo=10% (=1800), wallet=500
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Apply promo | Fee = 1,800 |
| 2 | Toggle wallet | Remaining = 1,300 |
| 3 | Pay 1,300 with card | Order confirmed |
| 4 | Breakdown: promo -200, wallet -500, card -1300 | Correct |

---

### TC-2348-009: After confirmation — selected offer status = "confirmed"
**Type:** API + DB
**Precondition:** User confirmed Store A's offer
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | GET offer for Store A | status = "confirmed" |
| 2 | Verify in DB | offer_status = confirmed, confirmed_at timestamp set |

---

### TC-2348-010: After confirmation — other offers become "rejected"
**Type:** API + DB
**Precondition:** 3 offers existed, user confirmed Store A
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | GET offer for Store B | status = "rejected" |
| 2 | GET offer for Store C | status = "rejected" |
| 3 | Only Store A = "confirmed" | Verified |

---

### TC-2348-011: User receives confirmation notification
**Type:** Mobile UI / Push
**Precondition:** Offer confirmed
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Check user push notifications | "Your pricing order has been confirmed" |
| 2 | Check email (if applicable) | Confirmation email received |

---

### TC-2348-012: Store receives confirmation notification
**Type:** Store Dashboard / Push
**Precondition:** Store A's offer confirmed
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Check Store A notifications | "Your offer has been confirmed by customer" |
| 2 | Check Store B notifications | "Your offer was not selected" or no notification |

---

## ADMIN SIDE

### TC-2348-013: Admin can view/edit confirmation percentage
**Type:** UI - Admin Dashboard
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Navigate to Settings → General → Car Pricing Confirmation % | Field visible |
| 2 | Current value shown (default 2%) | Correct |
| 3 | Change to 3%, save | Saved |
| 4 | Refresh | 3% persists |

---

### TC-2348-014: Admin views all confirmed pricing orders
**Type:** UI - Admin Dashboard
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Navigate to Car Pricing Orders | Order list |
| 2 | Filter by status = "Confirmed" | Confirmed orders shown |
| 3 | Each shows: user, store, confirmation amount, date | All fields present |

---

### TC-2348-015: Admin views paid confirmation amounts
**Type:** UI - Admin Dashboard
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Open a confirmed order | Details load |
| 2 | Confirmation fee amount visible | Correct amount |
| 3 | Payment method shown | Card/wallet/etc. |
| 4 | Linked user and store data visible | Correct |

---

## STORE SIDE

### TC-2348-016: Store sees offer status updated to "Confirmed"
**Type:** UI - Store Dashboard
**Precondition:** Store A's offer was confirmed
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Login as Store A | Dashboard loads |
| 2 | Open the pricing order | Offer status = "Confirmed" |
| 3 | User details visible (name, phone, email) | Shown |
| 4 | Order summary available for next steps | Present |

---

### TC-2348-017: Store whose offer was rejected sees updated status
**Type:** UI - Store Dashboard
**Precondition:** Store B's offer was rejected (user picked Store A)
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Login as Store B | Dashboard loads |
| 2 | Open the pricing order | Offer status = "Rejected" or "Not Selected" |
| 3 | User details NOT visible (privacy) | Hidden or limited |

---

## NEGATIVE TESTS

### TC-2348-018: Negative — Confirm without selecting an offer
**Type:** Mobile UI
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Open order with offers | Offers listed |
| 2 | Try to proceed to payment without selecting | Blocked: "Please select an offer" |

---

### TC-2348-019: Negative — Payment failure during confirmation
**Type:** Mobile UI
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Select offer, proceed to payment | Payment screen |
| 2 | Use declined sandbox card | Payment fails |
| 3 | Offer NOT confirmed | Status unchanged |
| 4 | Retry available | Yes |

---

### TC-2348-020: Negative — Confirm an expired offer
**Type:** Mobile UI
**Precondition:** Offer expiration passed
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Try to select expired offer | Blocked: "This offer has expired" |
| 2 | Cannot proceed to payment | Blocked |

---

### TC-2348-021: Negative — Confirm offer after order was refunded
**Type:** Mobile UI
**Precondition:** Order already refunded
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Open refunded order | Order details show "Refunded" status |
| 2 | Offers section | No confirmation option available |

---

### TC-2348-022: Edge — Only 1 offer received
**Type:** Mobile UI
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Order has single offer | One offer shown |
| 2 | Select and confirm | Works normally |
| 3 | No other offers to reject | No errors |

---

### TC-2348-023: Confirmation fee with decimal precision
**Type:** Mobile UI
**Precondition:** Offer = 99,999 SAR, % = 2%
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Fee calculated | 1,999.98 SAR |
| 2 | Verify rounding | Consistent (2 decimal places or rounded) |

---

### TC-2348-024: Arabic language — full confirmation flow
**Type:** Mobile UI (Localization)
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Set app to Arabic | RTL layout |
| 2 | View offers, select, confirm, pay | All labels in Arabic |
| 3 | Confirmation successful | Works correctly |

---

### TC-2348-025: Cross-platform — iOS and Android confirmation
**Type:** Mobile UI
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Confirm offer on iOS | Success |
| 2 | Confirm offer on Android | Success |
| 3 | Both reflected in backend | Correct |

---

**Total Test Cases: 25**
