# Test Cases — SA-2364: View Pricing Order Details for Admins and Stores
**Priority:** P3 - Low | **Phase:** 5 - Dashboard Views | **Environment:** Staging Dashboard + API

---

## ACCESS RULES

### TC-2364-001: Admin can view any pricing order details
**Type:** UI - Admin Dashboard
**Precondition:** Orders exist for multiple brands
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Login as Admin | Dashboard loads |
| 2 | Open order for Toyota | Details load — full access |
| 3 | Open order for Ford | Details load — full access |
| 4 | All sections visible | Order info, car, user, offers |

---

### TC-2364-002: Store can view only orders for assigned brands
**Type:** UI - Store Dashboard
**Precondition:** Store A assigned to Toyota
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Login as Store A | Dashboard loads |
| 2 | Open Toyota order | Details load |
| 3 | Attempt to access Ford order (via URL manipulation) | 403 or "Access Denied" |

---

### TC-2364-003: Store can only view orders within subscribed Car Pricing service
**Type:** UI - Store Dashboard
**Precondition:** Store not subscribed to Car Pricing
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Login as unsubscribed store | Dashboard loads |
| 2 | Attempt to view pricing order | Access denied or section hidden |

---

## ORDER INFORMATION SECTION

### TC-2364-004: Verify Order Information fields
**Type:** UI - Dashboard
**Precondition:** Known order exists
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Open order detail page | Page loads |
| 2 | Order ID displayed | Correct |
| 3 | Order reference number | Correct |
| 4 | Order creation date | Correct format and value |
| 5 | Order status | Matches current status |
| 6 | Source (App/Website/Branch) | Correct |

---

## CAR DETAILS SECTION

### TC-2364-005: Verify Car Details fields
**Type:** UI - Dashboard
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Check Brand | Correct (e.g., Toyota) |
| 2 | Check Model | Correct (e.g., Camry) |
| 3 | Check Year | Correct (e.g., 2025) |
| 4 | Check Trim | Correct (e.g., GLE or "Other: Custom Trim") |
| 5 | Check Buying Method | "Cash" or "Installments" |

---

## USER DETAILS SECTION

### TC-2364-006: Verify User Details fields
**Type:** UI - Dashboard
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Check User Name | Matches customer account |
| 2 | Check Phone Number | Correct format |
| 3 | Check Email | Correct |
| 4 | Check Region (if provided) | Shown or "N/A" |

---

## OFFER INFORMATION

### TC-2364-007: Admin sees ALL offers from ALL stores
**Type:** UI - Admin Dashboard
**Precondition:** Order has 3 offers from 3 different stores
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Open order as Admin | Detail page loads |
| 2 | Offers section visible | All 3 offers displayed |
| 3 | Each offer shows: store name, price, delivery time, status | All fields present |
| 4 | Can see Store A, Store B, Store C offers | Full visibility |

---

### TC-2364-008: Store sees ONLY their own offer
**Type:** UI - Store Dashboard
**Precondition:** Order has 3 offers, viewing as Store A
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Login as Store A, open order | Detail page loads |
| 2 | Offers section | Only Store A's offer visible |
| 3 | No mention of Store B or C offers | Complete isolation |
| 4 | No offer count from other stores | Hidden |

---

### TC-2364-009: Store cannot see competitor offers via API
**Type:** API
**Precondition:** Store A authenticated
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | GET /pricing-orders/{id} as Store A | 200 OK |
| 2 | Response offers array | Contains only Store A's offer |
| 3 | No data leakage of other store offers | Verified |

---

### TC-2364-010: Order with no offers yet
**Type:** UI - Dashboard
**Precondition:** New order, no offers submitted
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Open order detail | Page loads |
| 2 | Offers section | "No offers received yet" or empty state |

---

### TC-2364-011: Order with "Other Trim" manual entry
**Type:** UI - Dashboard
**Precondition:** Customer selected "Other Trim" with manual text
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Open order detail | Page loads |
| 2 | Trim field | Shows "Other: [user entered text]" |

---

### TC-2364-012: Verify confirmed order shows confirmation details
**Type:** UI - Admin Dashboard
**Precondition:** Order has confirmed offer
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Open confirmed order | Details load |
| 2 | Winning offer highlighted | "Confirmed" badge |
| 3 | Confirmation amount shown | Correct |
| 4 | Rejected offers shown with status | "Rejected" labels |

---

### TC-2364-013: Verify refunded order shows refund info
**Type:** UI - Admin Dashboard
**Precondition:** Order was refunded
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Open refunded order | Details load |
| 2 | Refund status visible | "Refunded" |
| 3 | Refund amount and method | Shown |

---

### TC-2364-014: Negative — Customer tries to access admin order detail API
**Type:** API
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | GET /admin/pricing-orders/{id} as customer | 403 Forbidden |

---

### TC-2364-015: Arabic language — order detail page
**Type:** UI - Dashboard (Localization)
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Set dashboard to Arabic | RTL layout |
| 2 | View order detail | All section headers in Arabic |
| 3 | Car details in Arabic | Brand/model names localized |
| 4 | Offer data readable | Correct layout |

---

**Total Test Cases: 15**
