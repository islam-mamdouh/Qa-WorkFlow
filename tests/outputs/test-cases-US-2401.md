TEST CASES FOR: US-2401 - Product Search

COVERAGE SUMMARY:
- Total Test Cases: 15
- Positive: 5 | Negative: 5 | Boundary: 3 | Integration: 2
- High Priority: 7 | Medium: 5 | Low: 3

ACCEPTANCE CRITERIA COVERAGE:
AC1: Search bar visible on all product pages → 2 test cases
AC2: Search activates on Enter key or Search button click → 2 test cases
AC3: Results display within 2 seconds → 1 test case
AC4: Shows product name, image, price in SAR → 1 test case
AC5: "No results" message if no matches found → 2 test cases
AC6: Search works in English and Arabic → 2 test cases
Cross-AC / Integration → 3 test cases

--- DETAILED TEST CASES ---

TEST CASE ID: TC-US2401-001
User Story: US-2401 - Product Search
Test Scenario: Search for product with valid English keyword using Search button

Priority: High
Type: Positive

PRECONDITIONS:
- User is on Atlobha homepage
- At least 5 products exist with keyword "laptop" in database
- Internet connection is stable

TEST STEPS:
1. Locate the search bar at top of page
2. Click inside the search field
3. Type "laptop" in the search field
4. Click the "Search" button (magnifying glass icon)

EXPECTED RESULTS:
1. Search bar is visible with placeholder text
2. Cursor appears in search field, ready for input
3. Text "laptop" appears in search field as typed
4. Search results page loads showing:
   - Products with "laptop" in name/description
   - Each result shows: product image, name, price in SAR
   - Results load within 2 seconds
   - Page title shows "Search results for: laptop"

TEST DATA:
- Search keyword: "laptop"
- Expected results: Products containing "laptop" in name or description

POSTCONDITIONS:
- User remains on search results page
- Search term remains in search field

DEPENDENCIES:
- None

---

TEST CASE ID: TC-US2401-002
User Story: US-2401 - Product Search
Test Scenario: Search for product using Enter key

Priority: High
Type: Positive

PRECONDITIONS:
- User is on Atlobha homepage
- Products with keyword "phone" exist in database

TEST STEPS:
1. Click inside the search field
2. Type "phone" in the search field
3. Press the Enter key on keyboard

EXPECTED RESULTS:
1. Cursor appears in search field
2. Text "phone" appears in search field
3. Search results page loads with matching products within 2 seconds

TEST DATA:
- Search keyword: "phone"

POSTCONDITIONS:
- User is on search results page
- Search term "phone" remains in search field

DEPENDENCIES:
- None

---

TEST CASE ID: TC-US2401-003
User Story: US-2401 - Product Search
Test Scenario: Search for product with valid Arabic keyword

Priority: High
Type: Positive

PRECONDITIONS:
- User is on Atlobha homepage
- Products with Arabic name "لابتوب" exist in database
- Browser supports Arabic input

TEST STEPS:
1. Click inside the search field
2. Switch keyboard to Arabic layout
3. Type "لابتوب" in the search field
4. Click the "Search" button

EXPECTED RESULTS:
1. Cursor appears in search field
2. Keyboard switches to Arabic
3. Arabic text "لابتوب" displays correctly in RTL direction in the search field
4. Search results page loads showing products matching "لابتوب" within 2 seconds, with product name, image, and price in SAR

TEST DATA:
- Search keyword: "لابتوب" (Arabic for laptop)
- Expected results: Arabic-named products matching the keyword

POSTCONDITIONS:
- User is on search results page
- Arabic search term remains in search field

DEPENDENCIES:
- None

---

TEST CASE ID: TC-US2401-004
User Story: US-2401 - Product Search
Test Scenario: Verify search bar is visible on all product pages

Priority: High
Type: Positive

PRECONDITIONS:
- User is on Atlobha website
- User is not logged in (guest)

TEST STEPS:
1. Navigate to Atlobha homepage
2. Verify search bar is visible
3. Navigate to a product category page (e.g., Electronics)
4. Verify search bar is visible
5. Navigate to a product detail page
6. Verify search bar is visible
7. Navigate to search results page
8. Verify search bar is visible

EXPECTED RESULTS:
1. Homepage loads successfully
2. Search bar is visible at top of page
3. Category page loads
4. Search bar is visible at top of page
5. Product detail page loads
6. Search bar is visible at top of page
7. Search results page loads
8. Search bar is visible at top of page

TEST DATA:
- Pages to visit: Homepage, Category page, Product detail page, Search results page

POSTCONDITIONS:
- None

DEPENDENCIES:
- None

---

TEST CASE ID: TC-US2401-005
User Story: US-2401 - Product Search
Test Scenario: Verify search results display product name, image, and price in SAR

Priority: High
Type: Positive

PRECONDITIONS:
- User is on Atlobha homepage
- Products with complete data (name, image, price) exist in database

TEST STEPS:
1. Type "laptop" in the search field
2. Click the "Search" button
3. Inspect the first search result card

EXPECTED RESULTS:
1. Text appears in search field
2. Search results page loads within 2 seconds
3. Each result card displays:
   - Product image (not broken/missing)
   - Product name
   - Price displayed in SAR format (e.g., "299.99 SAR")

TEST DATA:
- Search keyword: "laptop"

POSTCONDITIONS:
- User is on search results page

DEPENDENCIES:
- None

---

TEST CASE ID: TC-US2401-006
User Story: US-2401 - Product Search
Test Scenario: Search with empty input

Priority: High
Type: Negative

PRECONDITIONS:
- User is on Atlobha homepage

TEST STEPS:
1. Click inside the search field (keep it empty)
2. Click the "Search" button

EXPECTED RESULTS:
1. Search field is focused with no text entered
2. Error message appears: "Please enter a search term"
   - Error message displays in both English and Arabic
   - No search is performed
   - User remains on current page

TEST DATA:
- Search keyword: (empty string)

POSTCONDITIONS:
- User can enter valid search and proceed normally

DEPENDENCIES:
- None

---

TEST CASE ID: TC-US2401-007
User Story: US-2401 - Product Search
Test Scenario: Search with keyword that returns no results

Priority: High
Type: Negative

PRECONDITIONS:
- User is on Atlobha homepage
- No products with keyword "xyznonexistent999" exist in database

TEST STEPS:
1. Type "xyznonexistent999" in the search field
2. Click the "Search" button

EXPECTED RESULTS:
1. Text appears in search field
2. Search results page loads within 2 seconds showing:
   - "No results found" message (in English and Arabic)
   - No product cards displayed
   - Suggestion to try different keywords or browse categories

TEST DATA:
- Search keyword: "xyznonexistent999"

POSTCONDITIONS:
- User is on search results page with no results message
- User can perform a new search

DEPENDENCIES:
- None

---

TEST CASE ID: TC-US2401-008
User Story: US-2401 - Product Search
Test Scenario: Search with special characters only

Priority: Medium
Type: Negative

PRECONDITIONS:
- User is on Atlobha homepage

TEST STEPS:
1. Type "!@#$%^&*()" in the search field
2. Click the "Search" button

EXPECTED RESULTS:
1. Text appears in search field
2. Either:
   - Validation error appears indicating invalid search input, OR
   - "No results found" message displays
   - No application error or crash occurs

TEST DATA:
- Search keyword: "!@#$%^&*()"

POSTCONDITIONS:
- Application remains stable
- User can perform another search

DEPENDENCIES:
- None

---

TEST CASE ID: TC-US2401-009
User Story: US-2401 - Product Search
Test Scenario: Search with SQL injection attempt

Priority: Medium
Type: Negative

PRECONDITIONS:
- User is on Atlobha homepage

TEST STEPS:
1. Type "' OR 1=1 --" in the search field
2. Click the "Search" button

EXPECTED RESULTS:
1. Text appears in search field
2. Input is sanitized; either:
   - "No results found" message displays, OR
   - Validation error appears
   - No database error or data leak occurs
   - Application remains stable

TEST DATA:
- Search keyword: "' OR 1=1 --"

POSTCONDITIONS:
- Application remains stable and secure

DEPENDENCIES:
- None

---

TEST CASE ID: TC-US2401-010
User Story: US-2401 - Product Search
Test Scenario: Search with XSS script injection attempt

Priority: Medium
Type: Negative

PRECONDITIONS:
- User is on Atlobha homepage

TEST STEPS:
1. Type "<script>alert('xss')</script>" in the search field
2. Click the "Search" button

EXPECTED RESULTS:
1. Text appears in search field (HTML escaped)
2. No script execution occurs
3. Input is sanitized; "No results found" or validation error displays
4. On results page, the search term is displayed as plain text, not rendered as HTML

TEST DATA:
- Search keyword: "<script>alert('xss')</script>"

POSTCONDITIONS:
- Application remains stable and secure

DEPENDENCIES:
- None

---

TEST CASE ID: TC-US2401-011
User Story: US-2401 - Product Search
Test Scenario: Search with minimum input (1 character)

Priority: Medium
Type: Boundary

PRECONDITIONS:
- User is on Atlobha homepage

TEST STEPS:
1. Type "a" in the search field
2. Click the "Search" button

EXPECTED RESULTS:
1. Single character "a" appears in search field
2. Either:
   - Search executes and returns products containing "a", OR
   - Validation message requesting minimum characters (e.g., "Please enter at least 2 characters")

TEST DATA:
- Search keyword: "a"

POSTCONDITIONS:
- User can continue to search

DEPENDENCIES:
- None

---

TEST CASE ID: TC-US2401-012
User Story: US-2401 - Product Search
Test Scenario: Search with very long input (500+ characters)

Priority: Low
Type: Boundary

PRECONDITIONS:
- User is on Atlobha homepage

TEST STEPS:
1. Type a string of 500 characters (e.g., "laptop" repeated 83 times + "la") in the search field
2. Click the "Search" button

EXPECTED RESULTS:
1. Either:
   - Search field limits input to a maximum character count, OR
   - Input is accepted and search returns "No results found"
   - No application error or crash
   - Page remains responsive

TEST DATA:
- Search keyword: 500-character string of repeated "laptop"

POSTCONDITIONS:
- Application remains stable

DEPENDENCIES:
- None

---

TEST CASE ID: TC-US2401-013
User Story: US-2401 - Product Search
Test Scenario: Search with only whitespace

Priority: Low
Type: Boundary

PRECONDITIONS:
- User is on Atlobha homepage

TEST STEPS:
1. Type "   " (three spaces) in the search field
2. Click the "Search" button

EXPECTED RESULTS:
1. Spaces entered in search field
2. Either:
   - Whitespace is trimmed and treated as empty input → error message "Please enter a search term", OR
   - "No results found" message displays
   - No application error

TEST DATA:
- Search keyword: "   " (three spaces)

POSTCONDITIONS:
- User can enter a valid search

DEPENDENCIES:
- None

---

TEST CASE ID: TC-US2401-014
User Story: US-2401 - Product Search
Test Scenario: Search results load within 2 seconds under normal conditions

Priority: Medium
Type: Integration

PRECONDITIONS:
- User is on Atlobha homepage
- Stable internet connection (minimum 5 Mbps)
- Database contains at least 1000 products

TEST STEPS:
1. Type "laptop" in the search field
2. Click the "Search" button
3. Measure time from button click to full results display

EXPECTED RESULTS:
1. Text appears in search field
2. Search request is sent
3. Results page loads completely (all images, names, prices visible) within 2 seconds

TEST DATA:
- Search keyword: "laptop"
- Performance threshold: 2 seconds

POSTCONDITIONS:
- User is on search results page

DEPENDENCIES:
- None

---

TEST CASE ID: TC-US2401-015
User Story: US-2401 - Product Search
Test Scenario: Search from product detail page navigates to results page

Priority: Low
Type: Integration

PRECONDITIONS:
- User is on a product detail page (e.g., "Dell Laptop XPS 15")

TEST STEPS:
1. Locate the search bar at top of product detail page
2. Type "phone" in the search field
3. Press Enter key

EXPECTED RESULTS:
1. Search bar is visible on product detail page
2. Text "phone" appears in search field
3. User is navigated to search results page showing products matching "phone" within 2 seconds

TEST DATA:
- Starting page: Any product detail page
- Search keyword: "phone"

POSTCONDITIONS:
- User is on search results page
- Can navigate back to previous product detail page

DEPENDENCIES:
- TC-US2401-004 (search bar visibility)

---

--- TEST DATA REQUIREMENTS ---

Test Accounts Needed:
- Guest user (no login required for search)
- Registered customer account (optional, for logged-in search behavior)

Sample Data:
- English keywords: "laptop", "phone", "headphones"
- Arabic keywords: "لابتوب", "هاتف", "سماعات"
- Products in database with complete data (name, image, price in SAR)
- Minimum 1000 products for performance testing

--- EXECUTION NOTES ---

Prerequisites:
- Atlobha e-commerce application deployed and accessible
- Test database seeded with product data (English and Arabic)
- Browser: Chrome (latest), Safari (latest), Firefox (latest)
- Devices: Desktop (1920x1080), Mobile (375x812)

Execution Order:
1. TC-US2401-004 (visibility) first to confirm search bar is present
2. TC-US2401-001, TC-US2401-002 (basic positive flows)
3. TC-US2401-003 (Arabic search)
4. TC-US2401-005 (result card content)
5. TC-US2401-006 through TC-US2401-010 (negative cases)
6. TC-US2401-011 through TC-US2401-013 (boundary cases)
7. TC-US2401-014, TC-US2401-015 (integration cases)
