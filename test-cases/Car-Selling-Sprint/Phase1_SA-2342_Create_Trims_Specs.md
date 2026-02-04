# Test Cases — SA-2342: Create Trims (فئات) for Each Car Model with Localized Specifications
**Priority:** P2 | **Phase:** 1 - Admin Setup | **Environment:** Staging Dashboard + API + App

---

## TRIM MANAGEMENT

### TC-2342-001: Create a new trim for a car model
**Type:** UI - Dashboard
**Precondition:** Admin logged in, car model exists (e.g., Ford Focus)
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Navigate to Car Models → Ford Focus → Trims | Trim management page loads |
| 2 | Click "Add Trim" | Add form appears |
| 3 | Enter Name (AR): "تيتانيوم", Name (EN): "Titanium" | Fields populated |
| 4 | Set status to Active | Active selected |
| 5 | Set display order: 1 | Order set |
| 6 | Save | Trim created, appears in list |

---

### TC-2342-002: Create multiple trims for same model
**Type:** UI - Dashboard
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Add trim "Trend" to Ford Focus | Created |
| 2 | Add trim "Sport" to Ford Focus | Created |
| 3 | Add trim "Titanium" to Ford Focus | Created |
| 4 | View trims list for Ford Focus | All 3 trims visible |

---

### TC-2342-003: Edit an existing trim
**Type:** UI - Dashboard
**Precondition:** "Titanium" trim exists
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Click edit on "Titanium" trim | Edit form loads with current data |
| 2 | Change EN name to "Titanium Plus" | Field updated |
| 3 | Save | Changes persisted |
| 4 | Refresh | "Titanium Plus" shown |

---

### TC-2342-004: Delete a trim
**Type:** UI - Dashboard
**Precondition:** "Sport" trim exists
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Click delete on "Sport" trim | Confirmation dialog appears |
| 2 | Confirm deletion | Trim removed from list |
| 3 | Verify via API | Trim no longer returned |

---

### TC-2342-005: Toggle trim active/inactive
**Type:** UI - Dashboard
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Set "Trend" trim to Inactive | Status changed |
| 2 | Open customer app → Ford Focus trims | "Trend" NOT visible |
| 3 | Set back to Active | "Trend" visible again |

---

### TC-2342-006: Verify trim shows only under its assigned model
**Type:** UI - Dashboard + App
**Precondition:** "Titanium" assigned to Ford Focus
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | View trims for Ford Focus | "Titanium" visible |
| 2 | View trims for Toyota Camry | "Titanium" NOT visible |

---

### TC-2342-007: Verify display order of trims
**Type:** UI - Dashboard + App
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Set Trend order=1, Titanium order=2, Sport order=3 | Orders saved |
| 2 | View trims in app | Displayed in order: Trend, Titanium, Sport |

---

### TC-2342-008: Retrieve trims via API
**Type:** API
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | GET /car-models/{id}/trims | 200 OK |
| 2 | Response contains all active trims with name_ar, name_en, model_id, status, order | Correct data |

---

## SPECIFICATION MANAGEMENT

### TC-2342-009: Add a specification to a trim (bilingual)
**Type:** UI - Dashboard
**Precondition:** "Titanium" trim exists
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Open Titanium → Specifications | Specs management page |
| 2 | Click "Add Specification" | Form appears |
| 3 | Key AR: "المحرك", Key EN: "Engine" | Filled |
| 4 | Value AR: "1.6 لتر", Value EN: "1.6L" | Filled |
| 5 | Save | Spec added to list |

---

### TC-2342-010: Add multiple specifications to a trim
**Type:** UI - Dashboard
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Add spec: Engine = 1.6L | Added |
| 2 | Add spec: Transmission = Automatic | Added |
| 3 | Add spec: Fuel Type = Petrol | Added |
| 4 | View spec list | All 3 specs visible with AR+EN |

---

### TC-2342-011: Edit an existing specification
**Type:** UI - Dashboard
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Edit "Engine" spec | Form pre-filled |
| 2 | Change value EN from "1.6L" to "2.0L" | Updated |
| 3 | Save | Change persisted |

---

### TC-2342-012: Delete a specification
**Type:** UI - Dashboard
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Delete "Fuel Type" spec | Confirmation dialog |
| 2 | Confirm | Spec removed |
| 3 | Verify list | Only Engine, Transmission remain |

---

### TC-2342-013: Verify specs display in English when app language is EN
**Type:** Mobile UI
**Precondition:** App language set to English, Titanium has bilingual specs
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Open Car Pricing → Ford Focus → Titanium | Trim details load |
| 2 | View specifications | Keys and values shown in English |
| 3 | "Engine: 1.6L", "Transmission: Automatic" | Correct EN display |

---

### TC-2342-014: Verify specs display in Arabic when app language is AR
**Type:** Mobile UI
**Precondition:** App language set to Arabic
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Open Car Pricing → Ford Focus → Titanium | Trim details load |
| 2 | View specifications | Keys and values shown in Arabic |
| 3 | "المحرك: 1.6 لتر", "ناقل الحركة: أوتوماتيكي" | Correct AR display, RTL layout |

---

### TC-2342-015: Verify language fallback when one language missing
**Type:** Mobile UI
**Precondition:** Spec has only EN values, AR values empty
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Set app language to Arabic | Language changed |
| 2 | View specs for trim with missing AR | EN values displayed as fallback |
| 3 | No empty/broken fields | Graceful fallback |

---

### TC-2342-016: Clone specifications from another trim
**Type:** UI - Dashboard
**Precondition:** "Titanium" has 3 specs, "Trend" has 0 specs
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Open "Trend" trim → Specifications | Empty list |
| 2 | Click "Clone from another trim" | Trim picker appears |
| 3 | Select "Titanium" | Specs previewed |
| 4 | Confirm clone | Trend now has 3 specs (copied from Titanium) |
| 5 | Verify cloned specs are independent | Editing Trend's specs doesn't affect Titanium |

---

### TC-2342-017: Verify data supports future additional languages
**Type:** Backend / DB
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Inspect DB schema for specs | Structured to allow additional language columns or JSON |
| 2 | Verify no hardcoded AR/EN limitations | Extensible design |

---

### TC-2342-018: API returns trim specs for pricing/comparison
**Type:** API
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | GET /trims/{id}/specifications | 200 OK |
| 2 | Response includes key_ar, key_en, value_ar, value_en for each spec | All fields present |
| 3 | Language parameter filters response | Correct language returned |

---

### TC-2342-019: Negative — Create trim without required fields
**Type:** UI - Dashboard
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Try to save trim with empty name_en | Validation error |
| 2 | Try to save trim with empty name_ar | Validation error |
| 3 | Try to save without selecting a model | Validation error |

---

### TC-2342-020: Negative — Create spec with empty key or value
**Type:** UI - Dashboard
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Add spec with key_en empty | Validation error |
| 2 | Add spec with value_en and value_ar both empty | Validation error |

---

### TC-2342-021: Negative — Duplicate trim name for same model
**Type:** UI - Dashboard / API
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | Create "Titanium" for Ford Focus (already exists) | Error: duplicate trim name |

---

**Total Test Cases: 21**
