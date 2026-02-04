# Bug Report Template Skill

**Purpose:** Automatically generate standardized, comprehensive bug reports in Jira for issues found during Atlobha platform testing in staging environment.

**Created by:** Eslam Mamdouh - QA Engineer
**Project:** Atlobha E-commerce Platform
**Environment:** All bugs found in STAGING (Web App, Mobile App, Dashboard, Database, APIs)
**Integration:**
- Jira/Atlassian (MCP plugin) - Create bug tickets automatically
- Skill 1 (User Story QA) - Bugs for story issues
- Skill 3 (Test Case Management) - Bugs from failed test cases
- Confluence - Link to screenshots and detailed documentation

---

## Jira Integration

### Automatic Workflow

**Step 1: Identify Bug**
```
Source: Failed test case, manual testing, or story analysis
Gather: Component, severity, reproduction steps, environment
Capture: Screenshots, logs, network traces (if applicable)
```

**Step 2: Generate Bug Report**
```
Claude creates comprehensive bug report using this template
Includes all required fields for Jira
Follows Atlobha naming and categorization standards
Adds staging environment context
```

**Step 3: Create Bug in Jira**
```
Auto-create bug ticket in Jira
Link to related items (story, test case, sprint)
Assign to appropriate team/person
Add proper labels and components
Set severity/priority
```

**Step 4: Attach Evidence**
```
Upload screenshots to Jira ticket
Attach logs (if available)
Link to Confluence page for detailed documentation (if needed)
```

**Step 5: Notify Team**
```
Tag relevant people (developer, PO, QA lead)
Post in Slack #qa-bugs channel
Update related user story/test case
```

---

## Staging Environment Context

### ⚠️ All Bugs Found in Staging

Every bug report MUST specify:

**Staging Component:**
- 🌐 Staging Web App: `https://staging.atlobha.com`
- 📱 Staging Mobile App: iOS (TestFlight) or Android (APK)
- 🎛️ Staging Dashboard: `https://staging-admin.atlobha.com`
- 🔌 Staging API: `https://staging-api.atlobha.com`
- 💾 Staging Database: PostgreSQL staging instance

**Critical Note:**
- Bugs found in **STAGING ONLY** (not production)
- May or may not exist in production
- Fix must be deployed to staging first, then verified before production

---

## Bug Severity Classification

### Critical (P1 - Highest Priority)

**Definition:** Blocks core functionality, prevents testing, or causes data loss/corruption

**Examples:**
- Application crashes on launch (mobile/web)
- Cannot login (all users affected)
- Payment processing completely broken (even in test mode)
- Database data loss or corruption
- Security vulnerability (exposed credentials, unauthorized access)
- API down/returning 500 errors for critical endpoints
- Complete feature failure affecting all users

**Jira Priority:** Highest
**Expected Fix Time:** Immediate (within 4 hours)
**Blocks:** Sprint progress
**Assignment:** Immediate to dev team + escalate to lead

**Example Bug:**
```
BUG-1250: [CRITICAL] Staging web app crashes when accessing product page

Severity: Critical
Component: Staging Web App
Affects: All users, all browsers
Impact: Cannot test product browsing feature (US-2401)
```

---

### High (P2 - High Priority)

**Definition:** Major functionality broken but workaround exists, or affects critical user flow

**Examples:**
- Checkout process fails for specific payment method
- Search returns no results (but browsing works)
- Admin cannot update inventory via dashboard
- API returns incorrect data
- Mobile app: Feature works on iOS but broken on Android
- Arabic language display issues (corrupted text)
- Missing error messages (error occurs but no feedback)

**Jira Priority:** High
**Expected Fix Time:** Within 1 business day
**Blocks:** May block some test cases
**Assignment:** Assign to dev team

**Example Bug:**
```
BUG-1251: [HIGH] Product filter returns incorrect results when max price < min price

Severity: High
Component: Staging Web App, Staging API
Affects: All users
Impact: Invalid filter results, confusing user experience
Workaround: User can correct the values, but system should prevent invalid input
```

---

### Medium (P3 - Medium Priority)

**Definition:** Functionality issue with workaround, minor feature broken, or cosmetic issues affecting usability

**Examples:**
- UI alignment issues
- Slow performance (acceptable but not optimal)
- Minor text/translation errors
- Non-critical feature broken (e.g., wishlist)
- Validation messages unclear
- Missing or incorrect icons
- Date format inconsistencies

**Jira Priority:** Medium
**Expected Fix Time:** Within current sprint
**Blocks:** Does not block sprint
**Assignment:** Assign to backlog or current sprint

**Example Bug:**
```
BUG-1252: [MEDIUM] Currency symbol displays after number in English (should be before)

Severity: Medium
Component: Staging Web App
Affects: English language users
Impact: Minor UX issue, not standard formatting
Display: "100 SAR" should be "SAR 100"
```

---

### Low (P4 - Low Priority)

**Definition:** Minor cosmetic issue, suggestion for improvement, or edge case issue

**Examples:**
- Typos in non-critical text
- Minor spacing issues
- Tooltip missing or incorrect
- Rare edge case that doesn't affect normal usage
- Enhancement suggestions
- Documentation improvements

**Jira Priority:** Low
**Expected Fix Time:** Future sprint or backlog
**Blocks:** Nothing
**Assignment:** Add to backlog

**Example Bug:**
```
BUG-1253: [LOW] Footer link color slightly different from design

Severity: Low
Component: Staging Web App
Affects: All users (but barely noticeable)
Impact: Minor visual inconsistency
```

---

## Bug Type Categorization

### 1. Functional Bugs

**Definition:** Feature doesn't work as specified in requirements

**Examples:**
- Product filter not filtering correctly
- Cart not updating quantities
- Checkout process skipping steps
- API returning wrong data

**Jira Label:** `bug-functional`
**Component:** Varies (Web/Mobile/Dashboard/API/DB)

---

### 2. UI/UX Bugs

**Definition:** Visual, layout, or user experience issues

**Examples:**
- Buttons misaligned
- Text overflow
- Colors don't match design
- Responsive layout broken
- Loading states missing

**Jira Label:** `bug-ui`
**Component:** Web App, Mobile App, Dashboard

---

### 3. Performance Bugs

**Definition:** System slower than acceptable

**Examples:**
- Page load time >5 seconds (staging baseline)
- API response time >2 seconds
- Database queries slow
- Mobile app laggy

**Jira Label:** `bug-performance`
**Component:** All components

**Note:** Staging performance != Production (smaller infrastructure)

---

### 4. Security Bugs

**Definition:** Security vulnerability or authorization issue

**Examples:**
- Unauthorized access to admin functions
- XSS vulnerability
- SQL injection possible
- Sensitive data exposed in API response
- Password not hashed

**Jira Label:** `bug-security`
**Severity:** Usually Critical or High
**Priority:** Immediate fix required

---

### 5. Data/Database Bugs

**Definition:** Data integrity, validation, or database issues

**Examples:**
- Duplicate records created
- Data not saving
- Referential integrity violated
- Data format incorrect in database
- Migration script failed

**Jira Label:** `bug-data`
**Component:** Database, API

---

### 6. Integration Bugs

**Definition:** Issues with component communication or third-party services

**Examples:**
- Web app → API communication broken
- Mobile app → API timeout
- Payment gateway integration error (test mode)
- Database connection pool exhausted

**Jira Label:** `bug-integration`
**Component:** Multiple components

---

### 7. Localization Bugs

**Definition:** Arabic/English language or regional issues

**Examples:**
- Text not translated
- RTL layout broken in Arabic
- Currency symbol wrong
- Date format incorrect
- Arabic characters corrupted

**Jira Label:** `bug-localization`
**Languages:** Arabic, English
**Component:** Web App, Mobile App

---

### 8. Mobile-Specific Bugs

**Definition:** Issues specific to mobile platforms

**Examples:**
- App crashes on specific device
- Touch gestures not working
- Push notifications not received
- Offline mode broken
- iOS-specific or Android-specific issues

**Jira Label:** `bug-mobile-ios` or `bug-mobile-android`
**Component:** Mobile App

---

## Jira Bug Report Template

### Standard Jira Bug Format
```
Bug ID: BUG-[NUMBER]
Summary: [SEVERITY] [Component] Brief description (max 120 chars)

**Environment:** STAGING
**Component:** [Web App / Mobile iOS / Mobile Android / Dashboard / API / Database]
**Severity:** [Critical / High / Medium / Low]
**Priority:** [Highest / High / Medium / Low]
**Bug Type:** [Functional / UI / Performance / Security / Data / Integration / Localization / Mobile]
**Affects Version:** Sprint [Number]
**Found By:** Eslam Mamdouh (QA)
**Found During:** [Test Case Execution / Exploratory Testing / Story Review]

---

## Description

[Clear, concise description of the issue]

**What's wrong:**
[What doesn't work or what's incorrect]

**Expected behavior:**
[What should happen according to requirements]

**Actual behavior:**
[What actually happens]

---

## Staging Environment Details

**URLs:**
- Web App: [specific page URL]
- API: [specific endpoint]
- Dashboard: [specific admin page]

**Test Account Used:**
- Email: [test account email]
- Role: [Customer / Admin / etc.]

**Browser/Device:**
- Web: Chrome 120 on macOS Sonoma
- iOS: iPhone 15 Pro (iOS 17.2)
- Android: Pixel 7 (Android API 33)

**API Details (if applicable):**
- Endpoint: POST /api/endpoint
- Request headers: [relevant headers]
- Response status: 500 Internal Server Error

**Database (if applicable):**
- Table: products
- Issue: Duplicate primary key

---

## Steps to Reproduce

**Prerequisites:**
1. Staging environment accessible
2. Test account: [account details]
3. Test data: [specific data needed]

**Steps:**
1. [First action - be specific]
   → [What you see after step 1]
   
2. [Second action]
   → [What you see after step 2]
   
3. [Third action]
   → [Bug occurs at this step]

**Actual Result:**
[Describe what happened - the bug]

**Expected Result:**
[Describe what should have happened]

---

## Evidence

**Screenshots:**
- Screenshot 1: [Describe what screenshot shows]
  [Attached: bug-1250-screenshot-1.png]
  
- Screenshot 2: [Network tab showing API error]
  [Attached: bug-1250-network-error.png]

**Logs:**
- Browser console errors: [Attached: console-errors.txt]
- API response: [Attached: api-response.json]
- Server logs: [If accessible]

**Screen Recording (if applicable):**
[Link to video or attached file]

---

## Impact Assessment

**User Impact:**
[Who is affected and how]
- All users cannot complete checkout
- Only Arabic language users see corrupted text
- Only iOS users experience crash

**Business Impact:**
[How this affects business/testing]
- Blocks sprint testing (Critical)
- Affects UAT sign-off (High)
- Minor UX issue (Low)

**Test Coverage Impact:**
- Blocks test cases: TC-WEB-2401-001, TC-WEB-2401-002
- Related user story: US-2401
- Sprint: Sprint 25

---

## Workaround (if exists)

**Temporary Solution:**
[If there's a way to work around the bug]

Example: "User can manually enter the correct values instead of using the slider"

**Not applicable:** No workaround available

---

## Additional Context

**Related Items:**
- User Story: US-2401 (Product Filtering)
- Test Case: TC-WEB-2401-001 (Failed)
- Design: [Figma link]
- Previous Bug: BUG-1100 (similar issue fixed last sprint)

**Acceptance Criteria Not Met:**
[Which acceptance criteria from the story this violates]

**Atlobha-Specific Context:**
- SAR currency: Display issue
- Arabic: Translation missing
- KSA: Regional payment method affected

---

## Technical Details (for Developers)

**Suggested Investigation:**
[Help developers know where to look]
- Check API endpoint /api/products query parameters
- Review ProductFilter.tsx component line 45
- Verify database index on price_sar column

**Error Messages:**
```
TypeError: Cannot read property 'price' of undefined
  at ProductFilter.tsx:45
  at Array.map
API Request/Response (if applicable):
Request:
POST /api/products/filter
{
  "min_price": 500,
  "max_price": 100
}

Response (500):
{
  "error": "Internal server error",
  "message": "Invalid price range"
}
Database Query (if applicable):
SELECT * FROM products 
WHERE price_sar BETWEEN 500 AND 100;
-- Returns empty set but should error
```

---

## Labels

[Auto-applied in Jira]
- `bug`
- `staging`
- `sprint-25`
- `bug-functional` (or appropriate type)
- `web-app` (or appropriate component)
- `critical` (or appropriate severity)
- `blocked` (if blocks testing)

---

## Linked Issues

[Auto-linked in Jira]
- Blocks: US-2401 (User Story)
- Relates to: TC-WEB-2401-001 (Test Case)
- Relates to: TP-SPRINT-25 (Test Plan)

---

## Assignment

**Assigned To:** [Developer name or Dev Lead]
**Reported By:** Eslam Mamdouh (QA Lead)
**Watchers:** Product Owner, QA Team, Dev Lead

---

## Comments/Updates

[Auto-tracked in Jira timeline]

**Initial Report:** [Date/Time]
Bug reported, assigned to dev team

**Fix Deployed:** [Date/Time]
Fix deployed to staging, ready for retest

**Retest Result:** [Date/Time]
✅ Verified fixed, closing bug
OR
❌ Still failing, reopening with additional info

**Closed:** [Date/Time]
Bug verified fixed and closed
```

---

## Atlobha-Specific Bug Report Guidelines

### SAR Currency Bugs

**Always Include:**
```
Currency Display: [What's shown vs what should be shown]
Example: Showing "100 USD" instead of "100 SAR" or "100 ر.س"

Language Context: English or Arabic
English: Should show "SAR 100" or "100 SAR"
Arabic: Should show "100 ر.س"

Calculation Issues:
- Subtotal: SAR XX.XX
- VAT (15%): SAR XX.XX
- Total: SAR XX.XX
Expected Total: [Correct calculation]
Actual Total: [Wrong calculation]
```

---

### Bilingual (Arabic/English) Bugs

**Always Include:**
```
Language: [Arabic / English / Both]
Issue: [Text not translated / RTL broken / Mixed direction]

Screenshots:
- Arabic view: [Screenshot showing issue]
- English view: [Screenshot for comparison]

Text Location: [Where the issue appears]
- Page: Products page
- Section: Filter panel
- Element: Price range label

Expected Text:
- Arabic: "نطاق السعر"
- English: "Price Range"

Actual Text:
- Shows: "Price Range" in both languages (missing Arabic translation)
```

---

### KSA-Specific Feature Bugs

**Always Include:**
```
KSA Feature: [Payment method / Address format / Phone number / etc.]

Issue: [What's wrong]
Example: Saudi phone number validation rejects valid +966 numbers

Expected:
- Format: +966 5X XXX XXXX
- Validation: Accept 10 digits after +966

Actual:
- Validation error: "Invalid phone number"
- Accepts: Only 9 digits (incorrect)

Regional Context:
- KSA requirement: [Explain why this matters for Saudi users]
- Compliance: [If related to regulations]
```

---

### Mobile App Bugs (iOS/Android)

**Always Include:**
```
Platform: [iOS / Android / Both]

Device Details:
- iOS: iPhone 15 Pro, iOS 17.2, TestFlight build
- Android: Pixel 7, Android API 33, Staging APK v1.2.3

App Version: [Build number from app settings]

Network: [WiFi / 4G / 5G / Offline]

Issue Type: [Crash / Freeze / UI / Performance / Feature]

Crash Log (if crash):
[Paste crash stacktrace from Xcode/Android Studio]

Reproducibility: [Always / Sometimes / Rare]
```

---

### API Bugs

**Always Include:**
```
API Endpoint: POST https://staging-api.atlobha.com/api/products

Authentication: OAuth 2.0 Bearer token

Request:
[Full request with headers and body]
curl -X POST https://staging-api.atlobha.com/api/products \
  -H "Authorization: Bearer [token]" \
  -H "Content-Type: application/json" \
  -d '{"name": "Test Product", "price_sar": 100}'

Expected Response:
Status: 201 Created
Body: {"success": true, "product_id": "prod_123"}

Actual Response:
Status: 500 Internal Server Error
Body: {"error": "Database connection failed"}

Response Headers: [If relevant]
Response Time: 3.5 seconds (expected <2s)
```

---

### Dashboard/Admin Bugs

**Always Include:**
```
Dashboard Page: Inventory > Bulk Update
Admin Role: QA Admin (full access)

Action: Upload CSV file for inventory update

CSV File Details:
- Rows: 50
- Columns: SKU, Quantity
- Size: 2.3 KB
- Format: UTF-8

Issue: Upload succeeds but database not updated

Verification:
1. Upload shows "Success: 50 products updated"
2. API check: GET /api/admin/products/{sku}
   → Quantity: Still old value (not updated)
3. Database check: products table
   → updated_at timestamp not changed

Expected: Database reflects new quantities
Actual: Database unchanged despite success message
```

---

### Database Bugs

**Always Include:**
```
Database: PostgreSQL 15 (Staging)
Table: products
Issue: Duplicate products created

Steps:
1. Admin creates product via dashboard
2. Product saved: product_id = "prod_456"
3. Create another product with same SKU
4. Database check: Two rows with same SKU (should be unique)

Query Result:
SELECT * FROM products WHERE sku = 'TEST-SKU-001';
Returns: 2 rows (expected: 1 or error)

Schema Issue:
UNIQUE constraint missing on sku column

Expected: Database rejects duplicate SKU
Actual: Duplicate allowed, breaks data integrity

Impact: Cannot trust product uniqueness, inventory calculations wrong
```

---

## Bug Creation Process (Automated)

### Step 1: Gather Information

When bug is found:
```javascript
bugInfo = {
  foundDuring: "Test case execution", // or "Story review" or "Exploratory"
  source: "TC-WEB-2401-001", // Test case ID or story ID
  environment: "staging",
  component: "Web App",
  severity: "High",
  type: "Functional",
  ...
}
```

---

### Step 2: Create Bug in Jira
```javascript
// Using Atlassian MCP plugin
create_jira_bug({
  project: "ATLOBHA",
  issueType: "Bug",
  summary: "[HIGH] Web App - Product filter returns incorrect results for invalid range",
  description: `[Full bug template filled with all details]`,
  priority: "High",
  severity: "High",
  labels: [
    "bug",
    "staging",
    "sprint-25",
    "bug-functional",
    "web-app"
  ],
  components: ["Staging Web App", "Staging API"],
  affectsVersion: "Sprint 25",
  environment: "Staging",
  
  // Custom fields
  customFields: {
    "Bug Type": "Functional",
    "Severity": "High",
    "Found By": "Eslam Mamdouh",
    "Environment": "Staging Web App"
  },
  
  // Link to related items
  linkedIssues: [
    {
      type: "Blocks",
      key: "US-2401" // Blocks user story
    },
    {
      type: "Relates to",
      key: "TC-WEB-2401-001" // Related test case
    }
  ],
  
  // Assign
  assignee: "developer-username",
  reporter: "eslam-mamdouh-qa",
  
  // Watchers
  watchers: ["product-owner", "dev-lead", "qa-lead"]
})
```

---

### Step 3: Upload Attachments
```javascript
// Upload screenshots
attach_to_jira_issue("BUG-1250", {
  files: [
    "~/Qa_WorkFlow/screenshots/bug-1250-screenshot-1.png",
    "~/Qa_WorkFlow/screenshots/bug-1250-network-error.png"
  ]
})

// Upload logs
attach_to_jira_issue("BUG-1250", {
  files: [
    "~/Qa_WorkFlow/logs/console-errors.txt",
    "~/Qa_WorkFlow/logs/api-response.json"
  ]
})
```

---

### Step 4: Notify Team
```javascript
// Add comment to story
add_jira_comment("US-2401", `
❌ Bug Found: BUG-1250

**Issue:** Product filter returns incorrect results for invalid price range
**Severity:** High
**Status:** Blocks testing

**Impact:** Cannot complete test cases TC-WEB-2401-001, TC-WEB-2401-002

**Action Required:** Developer review and fix

See full details: BUG-1250
`)

// Post to Slack
post_to_slack("#qa-bugs", `
🐛 New Bug: BUG-1250 [HIGH]
**Title:** Product filter returns incorrect results
**Component:** Web App, API
**Blocks:** US-2401
**Link:** [Jira link]
@dev-lead @product-owner
`)
```

---

### Step 5: Update Test Case
```javascript
// Mark test case as failed
update_jira_issue("TC-WEB-2401-001", {
  status: "Fail",
  actualResult: "Product filter returns all products instead of error message",
  linkedBug: "BUG-1250"
})
```

---

## Bug Workflow States

### 1. Open (Initial State)
**Status:** Bug reported, awaiting triage
**Next:** Dev lead reviews and assigns

---

### 2. In Progress
**Status:** Developer working on fix
**Action:** Developer investigates and implements fix

---

### 3. Fixed - Pending Deployment
**Status:** Code fixed, awaiting deployment to staging
**Action:** DevOps deploys to staging

---

### 4. Ready for Retest
**Status:** Fix deployed to staging, ready for QA verification
**Action:** QA retests the bug

---

### 5. Reopened
**Status:** Bug still exists after fix attempt
**Action:** QA provides additional details, developer investigates again

---

### 6. Closed
**Status:** Bug verified fixed and closed
**Action:** QA confirms fix, closes bug

---

### 7. Won't Fix
**Status:** Bug acknowledged but won't be fixed
**Reason:** Working as designed / Not worth effort / Duplicate

---

## Bug Metrics and Reporting

### Track in Jira Dashboard

**Bug Counts:**
```
Total Bugs: [X]
By Severity:
  - Critical: [X]
  - High: [X]
  - Medium: [X]
  - Low: [X]

By Component:
  - Web App: [X]
  - Mobile iOS: [X]
  - Mobile Android: [X]
  - Dashboard: [X]
  - API: [X]
  - Database: [X]

By Type:
  - Functional: [X]
  - UI/UX: [X]
  - Performance: [X]
  - Security: [X]
  - Integration: [X]
  - Localization: [X]

By Status:
  - Open: [X]
  - In Progress: [X]
  - Ready for Retest: [X]
  - Closed: [X]
  - Reopened: [X]
```

---

### Bug Trends
```
Bugs Found per Day: [Chart]
Bug Resolution Time: Average X hours
Reopen Rate: X%
Critical Bugs: X (target: 0 before sprint end)
```

---

## Usage Examples

### Create Bug from Failed Test Case
```bash
claude "Read skills/4-bug-report-template/SKILL.md then create a bug report in Jira for failed test case TC-WEB-2401-001 with severity High"
```

### Create Bug from Story Review
```bash
claude "Read skills/1-user-story-qa/SKILL.md and skills/4-bug-report-template/SKILL.md then create bugs in Jira for all critical/high issues found in story US-2401"
```

### Batch Bug Creation
```bash
claude "Read skills/4-bug-report-template/SKILL.md then create bug reports in Jira for all failed test cases in Sprint 25"
```

---

## Integration with Workflow
```
Test case execution
         ↓
Test fails
         ↓
QA captures evidence (screenshots, logs)
         ↓
Use Skill 4: Generate bug report
         ↓
Auto-create in Jira with:
  - Full details
  - Evidence attached
  - Linked to story/test case
  - Assigned to dev
         ↓
Notify team (Slack, Jira comments)
         ↓
Developer fixes
         ↓
Deploy to staging
         ↓
QA retests
         ↓
Pass → Close bug
Fail → Reopen with additional info
```

---

## Best Practices

1. **Report immediately:** Don't wait, report as soon as bug found
2. **Be specific:** Exact steps, exact expected vs actual
3. **Include evidence:** Screenshots, logs always
4. **Test in staging only:** Never mix staging and production bugs
5. **One bug per ticket:** Don't combine multiple issues
6. **Search first:** Check if bug already reported (duplicate)
7. **Severity matters:** Be accurate with severity (don't over/under estimate)
8. **Verify before reporting:** Make sure it's actually a bug, not user error
9. **Include workaround:** If you found one, share it
10. **Update promptly:** Add info if you discover more

---

## Quality Checklist

Before creating bug in Jira:

- [ ] Verified it's actually a bug (not expected behavior)
- [ ] Checked for duplicates in Jira
- [ ] Reproduced at least twice
- [ ] Clear, descriptive summary (< 120 chars)
- [ ] Severity assigned correctly
- [ ] Component identified (Web/Mobile/Dashboard/API/DB)
- [ ] Environment clearly stated (STAGING)
- [ ] Steps to reproduce are clear and numbered
- [ ] Expected vs actual result stated
- [ ] Screenshots attached
- [ ] Logs included (if applicable)
- [ ] Impact assessment documented
- [ ] Linked to story/test case
- [ ] Atlobha-specific context included (SAR/Arabic/KSA if relevant)
- [ ] Technical details for developers
- [ ] Assigned to appropriate person/team

---

## Notes for Claude

When creating bug reports:

1. **Gather all information** before creating ticket
2. **Use standard template** consistently
3. **Be thorough** - developers need details to fix
4. **Include staging context** always (URLs, accounts, test data)
5. **Attach evidence** (screenshots mandatory for UI bugs)
6. **Set severity accurately** (use guidelines in this skill)
7. **Link everything** (story, test case, sprint, related bugs)
8. **Consider Atlobha specifics** (SAR, Arabic, KSA features)
9. **Help developers** (suggest where to look, include error messages)
10. **Follow up** (update bug with new info if discovered)

**Goal:** Provide developers with everything needed to understand, reproduce, and fix the bug quickly.

