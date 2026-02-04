# Test Cases — SA-2333: Create New Section for Atlobha Car Pricing
**Priority:** P2 | **Phase:** 1 - Admin Setup | **Environment:** Staging Dashboard + API

---

## TC-2333-001: Verify Car Pricing section exists in app_sections table
**Type:** Backend / DB
**Precondition:** Story deployed to staging
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Query `app_sections` table for slug `car_pricing` | Record exists |
| 2 | Verify the record has a unique ID | ID is valid and unique |
| 3 | Verify slug value | Slug = `car_pricing` |
| 4 | Verify display name (EN) | Name = "Car Pricing" |
| 5 | Verify ordering field | Order follows Atlobha convention |

---

## TC-2333-002: Verify Car Pricing section appears in Dashboard Settings
**Type:** UI - Dashboard
**Precondition:** Admin logged into staging dashboard
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Navigate to Settings → App Sections | App Sections page loads |
| 2 | Look for "Car Pricing" in the sections list | "Car Pricing" is visible |
| 3 | Verify section position follows ordering structure | Correct position |

---

## TC-2333-003: Toggle Car Pricing section to Active
**Type:** UI - Dashboard
**Precondition:** Section exists, currently inactive
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Navigate to Settings → App Sections | Section list visible |
| 2 | Locate "Car Pricing" section | Found |
| 3 | Toggle status to Active | Toggle changes to active state |
| 4 | Refresh page | Status persists as Active |
| 5 | Call GET /api/sections | `car_pricing` included in response |

---

## TC-2333-004: Toggle Car Pricing section to Inactive
**Type:** UI - Dashboard
**Precondition:** Section is currently Active
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Toggle "Car Pricing" to Inactive | Toggle changes to inactive state |
| 2 | Refresh page | Status persists as Inactive |
| 3 | Call GET /api/sections | `car_pricing` NOT in response |
| 4 | Open customer app, check sections | Car Pricing section not visible |

---

## TC-2333-005: Verify API returns Car Pricing section when active
**Type:** API
**Precondition:** Section is Active
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | GET /api/app-sections (or equivalent) | 200 OK |
| 2 | Check response body for `car_pricing` | Present with correct id, slug, name |
| 3 | Verify response structure matches other sections | Consistent schema |

---

## TC-2333-006: Verify API excludes Car Pricing section when inactive
**Type:** API
**Precondition:** Section is Inactive
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | GET /api/app-sections | 200 OK |
| 2 | Check response body | `car_pricing` NOT present |

---

## TC-2333-007: Verify section is accessible for future module linking
**Type:** API / Backend
**Precondition:** Section Active
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Attempt to reference `car_pricing` section ID from another module endpoint | Reference accepted |
| 2 | Verify foreign key or linking capability exists | Linkable |

---

## TC-2333-008: Verify naming conventions compliance
**Type:** Backend / DB
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Check slug format | snake_case: `car_pricing` |
| 2 | Check display name format | Title Case: "Car Pricing" |
| 3 | Compare with existing sections naming pattern | Consistent |

---

## TC-2333-009: Negative — Attempt to create duplicate section
**Type:** API / Backend
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Attempt to insert another record with slug `car_pricing` | Rejected / error returned |
| 2 | Verify only one `car_pricing` record exists | Count = 1 |

---

## TC-2333-010: Verify section visibility in customer mobile app
**Type:** Mobile UI
**Precondition:** Section Active
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Open Atlobha app (iOS) | App loads |
| 2 | Navigate to main sections | "Car Pricing" section visible |
| 3 | Repeat on Android | Same result |

---

**Total Test Cases: 10**
