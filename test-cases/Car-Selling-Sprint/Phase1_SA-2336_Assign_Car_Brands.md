# Test Cases — SA-2336: Assign Car Brands to Car Pricing Section
**Priority:** P2 | **Phase:** 1 - Admin Setup | **Environment:** Staging Dashboard + API + App

---

## TC-2336-001: Assign a single car brand to Car Pricing section
**Type:** UI - Dashboard
**Precondition:** Admin logged in, Car Pricing section active, brands exist
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Navigate to Car Pricing section settings | Brand assignment UI visible |
| 2 | Select one brand (e.g., Toyota) from the brand list | Brand highlighted/selected |
| 3 | Save assignment | Success message displayed |
| 4 | Refresh page | Toyota still assigned |

---

## TC-2336-002: Assign multiple car brands
**Type:** UI - Dashboard
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Open brand assignment for Car Pricing | Multi-select UI available |
| 2 | Select Toyota, Ford, BMW | All three selected |
| 3 | Save | Success, all three persist |
| 4 | Verify via API GET /car-pricing/brands | Returns Toyota, Ford, BMW |

---

## TC-2336-003: Remove a brand from Car Pricing section
**Type:** UI - Dashboard
**Precondition:** Toyota, Ford, BMW assigned
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Deselect Ford from assignment | Ford unchecked |
| 2 | Save | Only Toyota, BMW remain |
| 3 | Verify via API | Ford no longer in response |

---

## TC-2336-004: Verify only assigned brands appear in customer app
**Type:** Mobile UI
**Precondition:** Only Toyota, BMW assigned
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Open Atlobha app → Car Pricing section | Section loads |
| 2 | View available brands | Only Toyota, BMW shown |
| 3 | Ford is NOT visible | Confirmed hidden |

---

## TC-2336-005: Verify only assigned brands appear in dashboard views
**Type:** UI - Dashboard
**Precondition:** Only Toyota, BMW assigned
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Navigate to Car Pricing dashboard area | Dashboard loads |
| 2 | Check brand filters/dropdowns | Only Toyota, BMW available |

---

## TC-2336-006: Verify API filters unassigned brands from pricing endpoints
**Type:** API
**Precondition:** Toyota, BMW assigned; Ford unassigned
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | GET /car-pricing/brands | Returns Toyota, BMW only |
| 2 | GET /car-pricing/models?brand=Ford | Returns empty or 404 |
| 3 | GET /car-pricing/models?brand=Toyota | Returns Toyota models |

---

## TC-2336-007: Assign all available brands
**Type:** UI - Dashboard
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Select all brands in the list | All selected |
| 2 | Save | All brands assigned |
| 3 | Verify in app and API | All brands visible |

---

## TC-2336-008: Remove all brands from Car Pricing
**Type:** UI - Dashboard
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Deselect all brands | None selected |
| 2 | Save | No brands assigned |
| 3 | Open app → Car Pricing | Empty state / no brands shown |
| 4 | API returns empty brand list | Confirmed |

---

## TC-2336-009: Re-assign a previously removed brand
**Type:** UI - Dashboard
**Precondition:** Ford was removed earlier
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Re-select Ford | Ford checked |
| 2 | Save | Ford assigned again |
| 3 | Verify in app | Ford visible in Car Pricing |

---

## TC-2336-010: Verify brand assignment via API/config endpoint
**Type:** API
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | POST /car-pricing/brands/assign with brand IDs | 200 OK |
| 2 | GET /car-pricing/brands | Returns assigned brands |
| 3 | POST /car-pricing/brands/unassign with brand ID | 200 OK, brand removed |

---

## TC-2336-011: Negative — Non-admin user attempts brand assignment
**Type:** API / Permission
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Login as Store user | Authenticated |
| 2 | Attempt POST /car-pricing/brands/assign | 403 Forbidden |

---

## TC-2336-012: Negative — Assign non-existent brand ID
**Type:** API
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | POST /car-pricing/brands/assign with invalid brand ID 99999 | 400/404 error |
| 2 | Verify no corrupt data | No orphan assignment |

---

**Total Test Cases: 12**
