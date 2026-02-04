# Test Cases — SA-2351: Refund Car Pricing Order (استرجاع رسوم طلب التسعير)
**Priority:** P1 - High | **Phase:** 4 - Order Completion | **Environment:** Staging App + Dashboard + Payment Sandbox

---

## ELIGIBILITY RULES

### TC-2351-001: Refund button appears when 0 offers received after deadline
**Type:** Mobile UI
**Precondition:** Order created, 0 offers received, 72h deadline passed
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Open My Orders → Car Pricing → select order | Order loads |
| 2 | "Request Refund" button visible | Visible |

---

### TC-2351-002: Refund button appears when <3 offers after deadline
**Type:** Mobile UI
**Precondition:** Order created, 2 offers received, 72h passed
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Open order | 2 offers shown |
| 2 | "Request Refund" button visible | Visible |

---

### TC-2351-003: Refund button NOT visible when exactly 3 offers received
**Type:** Mobile UI
**Precondition:** Order has 3 offers, deadline passed
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Open order | 3 offers shown |
| 2 | "Request Refund" button | NOT visible |

---

### TC-2351-004: Refund button NOT visible when >3 offers received
**Type:** Mobile UI
**Precondition:** Order has 5 offers
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Open order | 5 offers shown |
| 2 | "Request Refund" button | NOT visible |

---

### TC-2351-005: Refund button NOT visible before deadline expires
**Type:** Mobile UI
**Precondition:** Order created 24h ago (deadline = 72h), 1 offer received
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Open order | 1 offer shown |
| 2 | "Request Refund" button | NOT visible (deadline not reached) |

---

### TC-2351-006: Refund button appears exactly at deadline
**Type:** Mobile UI / API
**Precondition:** Order created exactly 72h ago, 1 offer
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Check at 71h 59m | Button NOT visible |
| 2 | Check at 72h 0m | Button visible |

---

## USER REFUND FLOW

### TC-2351-007: Request refund — happy path
**Type:** Mobile UI
**Precondition:** Eligible for refund
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Click "Request Refund" | Refund details screen |
| 2 | Refund reason auto-filled | "Order incomplete – less than 3 offers received" |
| 3 | Refund amount shown | Full service fee amount |
| 4 | Click "Confirm Refund" | Refund request submitted |
| 5 | Success message | "Refund request submitted" |

---

### TC-2351-008: Refund processed to Atlobha Wallet
**Type:** Mobile UI + Backend
**Precondition:** Admin config: refund target = Wallet, refund approved
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Admin approves refund | Refund processed |
| 2 | Check user wallet balance | Increased by refund amount |
| 3 | User receives notification | "Refund of X SAR credited to wallet" |

---

### TC-2351-009: Refund processed to original payment method
**Type:** Mobile UI + Payment
**Precondition:** Admin config: refund target = Original Payment, refund approved
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Admin approves refund | Refund processed |
| 2 | Payment gateway sandbox shows refund transaction | Refund recorded |
| 3 | User notification | "Refund of X SAR returned to your payment method" |

---

### TC-2351-010: Order status changes to "refunded" after approval
**Type:** API + DB
**Precondition:** Refund approved
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | GET /pricing-orders/{id} | status = "refunded" |
| 2 | Check DB | order_status = refunded, refunded_at timestamp |

---

### TC-2351-011: Refund can only be requested once per order
**Type:** Mobile UI
**Precondition:** Refund already requested for this order
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Open the same order | Order loads |
| 2 | "Request Refund" button | NOT visible or disabled |
| 3 | Status shows "Refund Pending" or "Refunded" | Correct |

---

### TC-2351-012: User notification upon refund approval
**Type:** Push / Email
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Admin approves refund | -- |
| 2 | Check user push notifications | Refund approval notification |
| 3 | Check email | Refund confirmation email |

---

## ADMIN SIDE

### TC-2351-013: Admin views all refund requests
**Type:** UI - Admin Dashboard
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Navigate to Car Pricing Orders → Refunds | Refund list loads |
| 2 | All pending/approved/rejected refunds visible | Correct data |
| 3 | Each shows: order ID, user, amount, status, date | Fields present |

---

### TC-2351-014: Admin approves refund request
**Type:** UI - Admin Dashboard
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Open pending refund request | Details visible |
| 2 | Click "Approve" | Confirmation dialog |
| 3 | Confirm | Refund status = "Approved" |
| 4 | Payment/wallet updated | Amount returned |

---

### TC-2351-015: Admin rejects refund request
**Type:** UI - Admin Dashboard
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Open pending refund request | Details visible |
| 2 | Click "Reject" | Confirmation dialog |
| 3 | Confirm | Refund status = "Rejected" |
| 4 | User wallet NOT updated | No credit |
| 5 | User notified of rejection | Notification sent |

---

### TC-2351-016: Admin manually triggers refund
**Type:** UI - Admin Dashboard
**Precondition:** Order eligible, user hasn't requested
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Open pricing order | Order details |
| 2 | Click "Issue Refund" | Refund form |
| 3 | Confirm | Refund processed, user credited |

---

### TC-2351-017: Admin configures offer count threshold
**Type:** UI - Admin Dashboard
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Navigate to Settings → Car Pricing → Refund Settings | Config page |
| 2 | Change threshold from 3 to 5 | Saved |
| 3 | Order with 4 offers after deadline | User NOW eligible for refund |
| 4 | Order with 5 offers | User NOT eligible |

---

### TC-2351-018: Admin configures response time window
**Type:** UI - Admin Dashboard
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Change time window from 72h to 48h | Saved |
| 2 | Order created 50h ago, 2 offers | User eligible (past 48h) |
| 3 | Order created 40h ago, 2 offers | User NOT eligible (before 48h) |

---

### TC-2351-019: Admin configures refund target
**Type:** UI - Admin Dashboard
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Set refund target = "Wallet" | Saved |
| 2 | Approve refund | Credited to wallet |
| 3 | Change to "Original Payment Method" | Saved |
| 4 | Approve next refund | Returned to card/payment source |

---

### TC-2351-020: Audit log — all refund actions logged
**Type:** Backend / Admin Dashboard
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Request refund | Log entry: "User X requested refund for order Y" |
| 2 | Admin approves | Log entry: "Admin Z approved refund for order Y" |
| 3 | Payment processed | Log entry: "Refund of X SAR processed to wallet/card" |
| 4 | View audit trail | All entries with timestamps visible |

---

## NEGATIVE & EDGE CASES

### TC-2351-021: Negative — Request refund for confirmed order
**Type:** Mobile UI
**Precondition:** User already confirmed an offer for this order
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Open confirmed order | Status = "Confirmed" |
| 2 | "Request Refund" button | NOT visible |

---

### TC-2351-022: Negative — Non-owner user requests refund via API
**Type:** API
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | POST /pricing-orders/{id}/refund as different user | 403 Forbidden |

---

### TC-2351-023: Edge — Exactly 3 offers received at boundary
**Type:** Mobile UI
**Precondition:** 2 offers at 71h, 3rd offer arrives at 71h30m, deadline = 72h
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | At 72h, check eligibility | 3 offers → NOT eligible |
| 2 | Refund button hidden | Confirmed |

---

### TC-2351-024: Arabic language — refund flow
**Type:** Mobile UI (Localization)
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Set app to Arabic | RTL layout |
| 2 | Request refund | All labels, reason, amount in Arabic |
| 3 | Refund submitted | Success in Arabic |

---

### TC-2351-025: Store is NOT notified of refund
**Type:** Store Dashboard
**Precondition:** Refund processed for an order
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Check store notifications | No refund notification |
| 2 | Store dashboard shows no refund info | Confirmed (per AC #10) |

---

**Total Test Cases: 25**
