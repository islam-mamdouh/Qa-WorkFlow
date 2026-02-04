# Test Plan - Sprint 24

## 1. Test Plan Header
| Field | Details |
|-------|---------|
| Sprint | Sprint 24 |
| Project | Atlobha E-commerce |
| Test Plan Version | 1.0 |
| Created By | Claude AI QA Assistant |
| Created Date | 2026-01-27 |

## 2. Test Objectives
- Verify product search functionality works correctly in both English and Arabic
- Validate wishlist feature for registered and guest users
- Confirm product review submission and display for customers with purchase history
- Ensure all features integrate properly with existing Atlobha platform

**Quality Goals:**
- All acceptance criteria covered by test cases
- Zero critical or high-severity defects at sprint end
- Performance: search results returned within 2 seconds

## 3. Scope

**In Scope:**
- US-2401: Product Search
- US-2402: Add to Wishlist
- US-2403: Product Reviews
- Functional, integration, regression, performance (search), and security testing
- Arabic and English bilingual testing
- Mobile and desktop browser testing

**Out of Scope:**
- Payment gateway changes
- Inventory management
- Backend infrastructure / DevOps changes
- Load/stress testing beyond search response time validation

## 4. Test Strategy

### Testing Types
| Type | US-2401 Search | US-2402 Wishlist | US-2403 Reviews |
|------|:-:|:-:|:-:|
| Functional | Yes | Yes | Yes |
| Integration | Yes | Yes | Yes |
| Regression | Yes | Yes | Yes |
| Performance | Yes | No | No |
| Security | No | Yes | Yes |
| Usability | Yes | Yes | Yes |
| Compatibility | Yes | Yes | Yes |

### Testing Levels
- **Unit testing**: Developer responsibility
- **Integration testing**: QA - API and UI integration
- **System testing**: QA - end-to-end flows
- **UAT**: Product owner sign-off

### Test Approach
- **Manual**: Exploratory testing, UI/UX validation, Arabic layout review
- **Automated**: API-level tests, regression suite
- **Tools**: Browser DevTools, Postman (API), mobile emulators
- **Test Data**: Pre-seeded product catalog, registered user accounts with order history, guest accounts

## 5. Entry and Exit Criteria

### Entry Criteria
- All three stories development-complete and deployed to QA environment
- Test data (products, user accounts with orders) prepared
- Test cases reviewed and approved
- QA environment stable and accessible

### Exit Criteria
- 100% of test cases executed
- Zero open Critical or High defects
- All acceptance criteria verified as passing
- Test summary report delivered
- PO sign-off obtained

## 6. Test Coverage by Story

### US-2401: Product Search
| Attribute | Details |
|-----------|---------|
| Priority | High |
| Testing Approach | Functional + Performance + Compatibility |
| Dependencies | Product catalog data, search index |
| Special Considerations | Arabic keyword search, RTL layout, SAR price display, 2-second SLA |

**Estimated Test Cases:**
| Category | Count |
|----------|-------|
| Positive | 6 |
| Negative | 4 |
| Edge Cases | 3 |
| Integration | 2 |
| **Total** | **15** |

**Key Scenarios:**
1. Search by English keyword - valid results
2. Search by Arabic keyword - valid results
3. Search with no matching results - "No results" message
4. Search via Enter key and Search button
5. Search bar visibility across all product pages
6. Result display: product name, image, price (SAR)
7. Response time <= 2 seconds
8. Empty search input handling
9. Special characters / SQL injection attempts
10. Very long search query

---

### US-2402: Add to Wishlist
| Attribute | Details |
|-----------|---------|
| Priority | High |
| Testing Approach | Functional + Security + Integration |
| Dependencies | User authentication, product catalog |
| Special Considerations | Session persistence, login redirect for guests |

**Estimated Test Cases:**
| Category | Count |
|----------|-------|
| Positive | 5 |
| Negative | 3 |
| Edge Cases | 2 |
| Integration | 2 |
| **Total** | **12** |

**Key Scenarios:**
1. Logged-in user adds product to wishlist
2. Heart icon toggles to filled state on add
3. Guest user clicks heart - redirected to login
4. Wishlist persists after logout/login
5. Wishlist persists across browser sessions
6. Remove item from wishlist
7. Add duplicate item to wishlist
8. Heart icon visible on every product card
9. Wishlist accessible after session timeout
10. Verify wishlist API requires authentication

---

### US-2403: Product Reviews
| Attribute | Details |
|-----------|---------|
| Priority | Medium |
| Testing Approach | Functional + Security + Integration |
| Dependencies | Order history, user authentication, product pages |
| Special Considerations | XSS prevention in review text, duplicate review prevention, 500 char limit |

**Estimated Test Cases:**
| Category | Count |
|----------|-------|
| Positive | 6 |
| Negative | 5 |
| Edge Cases | 4 |
| Integration | 3 |
| **Total** | **18** |

**Key Scenarios:**
1. Submit review with rating and comment
2. Submit review with rating only (comment optional)
3. Attempt review without rating - validation error
4. Review appears on product page after submission
5. "Write Review" button visible in order history
6. Cannot submit duplicate review for same product
7. 500-character limit enforced
8. Review with Arabic text
9. XSS / script injection in comment field
10. User without purchase history cannot review product

## 7. Test Environment
| Item | Details |
|------|---------|
| Environment | QA / Staging |
| Browsers | Chrome (latest), Safari (latest), Firefox (latest) |
| Mobile | iOS Safari, Android Chrome |
| Test Accounts | Registered user with order history, registered user without orders, guest user |
| API Testing | Postman or equivalent |
| Language | English and Arabic (RTL) |

## 8. Test Schedule
| Phase | Activities |
|-------|-----------|
| Phase 1 | Test case design and review |
| Phase 2 | Functional testing - all stories |
| Phase 3 | Integration, regression, performance, security testing |
| Phase 4 | Bug fixes retesting and sign-off |

**Buffer**: Retesting time allocated in Phase 4 for defect resolution cycles.

## 9. Risks and Mitigation
| # | Risk | Impact | Likelihood | Mitigation |
|---|------|--------|------------|------------|
| 1 | Arabic search indexing issues | High | Medium | Early testing of Arabic keywords; coordinate with dev on search engine config |
| 2 | Wishlist session persistence bugs | Medium | Medium | Test across multiple browsers and session scenarios early |
| 3 | Review moderation not defined | Medium | Low | Confirm with PO if moderation is needed before reviews go live |
| 4 | QA environment instability | High | Low | Maintain fallback environment; communicate blockers immediately |
| 5 | Incomplete test data (no order history) | High | Medium | Prepare test data scripts before testing begins |

## 10. Deliverables
- Test cases for all three user stories
- Test execution report
- Bug reports (logged in defect tracker)
- Test summary report with pass/fail metrics
- Test coverage matrix

## Test Coverage Matrix Summary
| Story ID | Story Title | Functional | Integration | Regression | Performance | Security | Est. Cases |
|----------|-------------|:----------:|:-----------:|:----------:|:-----------:|:--------:|:----------:|
| US-2401 | Product Search | Yes | Yes | Yes | Yes | No | 15 |
| US-2402 | Add to Wishlist | Yes | Yes | Yes | No | Yes | 12 |
| US-2403 | Product Reviews | Yes | Yes | Yes | No | Yes | 18 |
| **Total** | | | | | | | **45** |

---
**Version**: 1.0 | **Context**: Atlobha E-commerce QA | **Sprint**: 24
