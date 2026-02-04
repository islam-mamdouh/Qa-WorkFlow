# Test Cases — SA-2361: List Pricing Orders for Admins and Stores
**Priority:** P3 - Low | **Phase:** 5 - Dashboard Views | **Environment:** Staging Dashboard + API

---

### TC-2361-001: Admin views complete order list
**Type:** UI - Admin Dashboard
**Precondition:** Multiple pricing orders exist in system
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Login as Admin | Dashboard loads |
| 2 | Navigate to Car Pricing → Orders | Order list page loads |
| 3 | All pricing orders visible | Full list displayed |

---

### TC-2361-002: Verify all required fields displayed per order
**Type:** UI - Admin Dashboard
**Precondition:** Orders exist
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | View order list | List loaded |
| 2 | Verify Order ID column | Present and unique |
| 3 | Verify Order Reference Number | Present |
| 4 | Verify Car Details (Brand, Model, Year) | All shown |
| 5 | Verify Order Status | Shown (pending/confirmed/refunded/etc.) |
| 6 | Verify Customer Name | Shown |
| 7 | Verify Customer Phone | Shown |
| 8 | Verify Customer Email | Shown |
| 9 | Verify Payment Method | Shown (card/wallet/etc.) |
| 10 | Verify Order Creation Date | Shown with correct format |
| 11 | Verify Order Source | Shown (website/ios/android) |

---

### TC-2361-003: Store views only orders for assigned brands
**Type:** UI - Store Dashboard
**Precondition:** Store A assigned to Toyota. Orders exist for Toyota and Ford.
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Login as Store A | Dashboard loads |
| 2 | Navigate to Car Pricing → Orders | Order list loads |
| 3 | Toyota orders visible | Present |
| 4 | Ford orders NOT visible | Absent |

---

### TC-2361-004: Verify data accuracy against database
**Type:** API + DB
**Precondition:** Known order exists
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Note Order #X details from DB | Reference data |
| 2 | View Order #X in dashboard list | All fields match DB values |
| 3 | Verify via API GET /pricing-orders | API data also matches |

---

### TC-2361-005: Empty state — no orders exist
**Type:** UI - Dashboard
**Precondition:** No pricing orders in system (or new store with no matching orders)
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Navigate to pricing orders list | Page loads |
| 2 | Empty state message shown | "No pricing orders found" or similar |
| 3 | No broken UI elements | Clean empty state |

---

### TC-2361-006: Verify order source values
**Type:** UI - Dashboard
**Precondition:** Orders created from different sources
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Order created from iOS app | Source = "ios" |
| 2 | Order created from Android app | Source = "android" |
| 3 | Order created from website | Source = "website" |
| 4 | All correctly reflected in list | Verified |

---

### TC-2361-007: Verify different order statuses display correctly
**Type:** UI - Dashboard
**Precondition:** Orders in various statuses
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Pending order | Status = "Pending" |
| 2 | Confirmed order | Status = "Confirmed" |
| 3 | Refunded order | Status = "Refunded" |
| 4 | Cancelled order | Status = "Cancelled" |
| 5 | Each status has distinct visual indicator | Color/badge differentiation |

---

### TC-2361-008: Verify customer info displayed correctly
**Type:** UI - Dashboard
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | View order from known test user | -- |
| 2 | Full name matches | Correct |
| 3 | Phone number matches | Correct format |
| 4 | Email matches | Correct |

---

### TC-2361-009: Verify payment method displayed
**Type:** UI - Dashboard
**Precondition:** Orders paid with different methods
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Order paid with credit card | Shows "Credit Card" |
| 2 | Order paid with Apple Pay | Shows "Apple Pay" |
| 3 | Order paid with wallet | Shows "Wallet" |
| 4 | Order paid with Tabby | Shows "Tabby" |

---

### TC-2361-010: Negative — Store user attempts to access admin-only order data
**Type:** API
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Login as Store user | Authenticated |
| 2 | GET /admin/pricing-orders (admin endpoint) | 403 Forbidden |
| 3 | Store can only access /store/pricing-orders | Correct scoping |

---

### TC-2361-011: Negative — Unauthenticated request to order list API
**Type:** API
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | GET /pricing-orders without auth token | 401 Unauthorized |

---

### TC-2361-012: Arabic language — order list display
**Type:** UI - Dashboard (Localization)
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Set dashboard to Arabic | RTL layout |
| 2 | View order list | All column headers in Arabic |
| 3 | Status labels in Arabic | Correct translations |
| 4 | Car details in Arabic | Brand/model names in Arabic |

---

**Total Test Cases: 12**
