# Test Cases — SA-2339: Assign Stores to Car Pricing Section
**Priority:** P2 | **Phase:** 1 - Admin Setup | **Environment:** Staging Dashboard + API

---

## TC-2339-001: Assign a single store to Car Pricing section
**Type:** UI - Dashboard
**Precondition:** Admin logged in, stores exist
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Navigate to Car Pricing → Store Assignment | Assignment UI visible |
| 2 | Select Store A | Store A highlighted |
| 3 | Save | Success message |
| 4 | Refresh | Store A persists |

---

## TC-2339-002: Assign multiple stores
**Type:** UI - Dashboard
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Select Store A, Store B, Store C | All selected |
| 2 | Save | All three assigned |
| 3 | Verify via API | All three returned |

---

## TC-2339-003: Remove a store from Car Pricing section
**Type:** UI - Dashboard
**Precondition:** Store A, B, C assigned
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Remove Store B | Store B deselected |
| 2 | Save | Only A, C remain |
| 3 | Verify via API | Store B excluded |

---

## TC-2339-004: Verify subscribed store receives pricing requests
**Type:** Integration
**Precondition:** Store A assigned and subscribed, customer creates order for assigned brand
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Customer creates a Car Pricing Order | Order created |
| 2 | Check Store A dashboard | Order appears in Store A's pricing orders list |
| 3 | Check Store A notifications | Notification received |

---

## TC-2339-005: Verify non-subscribed store does NOT receive pricing requests
**Type:** Integration
**Precondition:** Store D exists but NOT assigned to Car Pricing
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Customer creates a Car Pricing Order | Order created |
| 2 | Check Store D dashboard | Order NOT visible |
| 3 | Check Store D notifications | No notification received |

---

## TC-2339-006: Verify store must be both linked AND subscribed
**Type:** Integration
**Precondition:** Store E is linked to a brand but NOT subscribed to Car Pricing
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Customer creates pricing order for Store E's brand | Order created |
| 2 | Check Store E dashboard | Order NOT visible |
| 3 | Store E cannot access pricing API endpoints | 403 or empty response |

---

## TC-2339-007: Verify store appears in Car Pricing workflows after subscription
**Type:** UI - Dashboard + API
**Precondition:** Store F not subscribed
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Admin assigns Store F to Car Pricing | Assigned |
| 2 | Customer creates new pricing order for Store F's brand | Order created |
| 3 | Store F receives order | Visible in dashboard |

---

## TC-2339-008: Verify admin can view all assigned stores
**Type:** UI - Dashboard
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Navigate to Car Pricing → Store Assignment | List of assigned stores visible |
| 2 | Verify count matches assigned stores | Correct count |

---

## TC-2339-009: Verify pricing requests route only to assigned stores
**Type:** API / Backend
**Precondition:** 3 stores assigned, 5 total stores exist
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Create pricing order | Order created |
| 2 | Check notification/routing logs | Only 3 assigned stores notified |
| 3 | Non-assigned stores have no record of order | Confirmed |

---

## TC-2339-010: Verify non-subscribed stores excluded from all pricing notifications
**Type:** Integration
**Precondition:** Store G unsubscribed
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Create multiple pricing orders | Orders created |
| 2 | Check Store G push notifications | Zero notifications |
| 3 | Check Store G email | Zero pricing emails |

---

## TC-2339-011: Re-assign a previously removed store
**Type:** UI - Dashboard
**Precondition:** Store B was removed
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Re-assign Store B | Assigned |
| 2 | Create new pricing order | Store B receives it |

---

## TC-2339-012: Negative — Non-admin attempts store assignment
**Type:** API / Permission
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Login as Store user or Customer | Authenticated |
| 2 | Attempt POST /car-pricing/stores/assign | 403 Forbidden |

---

## TC-2339-013: Negative — Assign non-existent store ID
**Type:** API
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | POST assign with store_id = 99999 | 400/404 error |
| 2 | No corrupt data in DB | Verified |

---

## TC-2339-014: Verify brand-store relationship is independent
**Type:** Backend
**Precondition:** Store linked to Toyota brand, but NOT subscribed to Car Pricing
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Store can still operate in other sections (marketplace, etc.) | Works normally |
| 2 | Store excluded from Car Pricing only | Confirmed |

---

**Total Test Cases: 14**
