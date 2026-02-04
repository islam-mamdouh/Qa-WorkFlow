# Google Sheets Integration Skill

**Skill Number:** 12
**Purpose:** Automatically export QA outputs (test plans, test cases, bug reports) to Google Sheets for easy sharing and collaboration.

**Created by:** Eslam Mamdouh - QA Engineer
**Project:** Atlobha E-commerce Platform
**Environment:** Works with all staging test outputs
**Integration:**
- Google Drive/Sheets (if MCP available)
- Skills 1-11 outputs
- CSV export as fallback
- Jira data (via Skill 1, 3, 4)

---

## Core Capabilities

1. Export test plans to Google Sheets (from Skill 2)
2. Export test cases to Google Sheets (from Skill 3)
3. Export bug reports to Google Sheets (from Skill 4)
4. Export story analysis to Google Sheets (from Skill 1)
5. Export design validation results to Google Sheets (from Skill 5)
6. Create formatted, readable spreadsheets
7. Auto-update sheets as testing progresses
8. Share sheets with team members

---

## Output Formats

### 1. Test Plan Export

**Google Sheet Name:** `Test Plan - Sprint [NUMBER] - [DATE]`

**Sheet Structure:**

**Sheet 1: Overview**
```
Sprint Information
- Sprint Number: [X]
- Sprint Duration: [Start] - [End]
- Total Stories: [X]
- Total Test Cases: [X]
- QA Lead: Eslam Mamdouh
- Status: [In Progress/Complete]

Test Coverage Summary
- Web App: [X] test cases
- Mobile iOS: [X] test cases
- Mobile Android: [X] test cases
- Dashboard: [X] test cases
- API: [X] test cases
- Database: [X] test cases

By Priority
- Critical: [X]
- High: [X]
- Medium: [X]
- Low: [X]
```

**Sheet 2: Test Items (User Stories)**
```
| Story ID | Title | Priority | Component | Status | Test Cases | Bugs |
|----------|-------|----------|-----------|--------|------------|------|
| US-2401  | ...   | High     | Web, API  | Ready  | 15         | 2    |
```

**Sheet 3: Features to Test**
```
| Feature | Priority | Components | Test Approach | Risks |
|---------|----------|------------|---------------|-------|
| Product Filter | High | Web, Mobile, API | Functional + Integration | Performance on large dataset |
```

**Sheet 4: Test Schedule**
```
| Phase | Start Date | End Date | Duration | Owner | Status |
|-------|------------|----------|----------|-------|--------|
| Test Planning | Day 0 | Day 1 | 1 day | QA Lead | Complete |
| Test Case Creation | Day 1 | Day 2 | 2 days | QA Team | In Progress |
| Test Execution | Day 3 | Day 7 | 5 days | QA Team | Not Started |
```

**Sheet 5: Risk Assessment**
```
| Risk | Probability | Impact | Mitigation | Owner | Status |
|------|-------------|--------|------------|-------|--------|
| Staging instability | Medium | High | Daily health checks | DevOps | Monitoring |
```

**Sheet 6: Test Environment**
```
| Component | URL/Details | Credentials | Status |
|-----------|-------------|-------------|--------|
| Web App | https://staging.atlobha.com | customer1@staging.test | Active |
| Mobile iOS | TestFlight | qa-ios@atlobha.com | Active |
```

**Sheet 7: Approvals**
```
| Role | Name | Status | Date | Signature |
|------|------|--------|------|-----------|
| QA Lead | Eslam Mamdouh | Approved | 2026-02-02 | ✓ |
| Product Owner | [Name] | Pending | - | - |
```

---

### 2. Test Cases Export

**Google Sheet Name:** `Test Cases - Sprint [NUMBER] - [DATE]`

**Sheet Structure:**

**Sheet 1: All Test Cases**
```
| TC ID | Component | Priority | Type | User Story | Title | Status | Bug ID |
|-------|-----------|----------|------|------------|-------|--------|--------|
| TC-WEB-2401-001 | Web App | Critical | Functional | US-2401 | Filter products by valid range | Not Run | - |
| TC-API-2401-001 | API | Critical | Integration | US-2401 | API returns filtered products | Not Run | - |
```

**Sheet 2: Test Steps Detail**
```
Test Case: TC-WEB-2401-001
Component: Web App
Priority: Critical
Type: Functional

Prerequisites:
- Staging web app accessible
- Test account: customer1@staging.test

Steps:
1. Navigate to https://staging.atlobha.com/products
   Expected: Products page loads

2. Set min price: 100 SAR, max price: 500 SAR
   Expected: Filter values update

3. Click "Apply Filters"
   Expected: Products filtered correctly

Test Data:
- Min: 100 SAR
- Max: 500 SAR
- Expected products: ~50 in range

Overall Expected Result:
✓ Products filtered by price range
✓ UI updates correctly
✓ SAR currency displayed
```

**Sheet 3: By Component**
```
Web App Test Cases: [X]
Mobile iOS: [X]
Mobile Android: [X]
Dashboard: [X]
API: [X]
Database: [X]
```

**Sheet 4: By Priority**
```
Critical: [X]
High: [X]
Medium: [X]
Low: [X]
```

**Sheet 5: By Type**
```
Functional: [X]
UI/UX: [X]
Integration: [X]
Performance: [X]
Security: [X]
Localization: [X]
```

**Sheet 6: Test Execution Progress**
```
| Date | Total | Executed | Passed | Failed | Blocked | Pass Rate |
|------|-------|----------|--------|--------|---------|-----------|
| Day 1 | 100 | 20 | 18 | 2 | 0 | 90% |
| Day 2 | 100 | 45 | 40 | 3 | 2 | 89% |
```

**Sheet 7: Failed Test Cases**
```
| TC ID | Component | Failure Reason | Bug ID | Assigned To | Retest Status |
|-------|-----------|----------------|--------|-------------|---------------|
| TC-WEB-2401-002 | Web App | Error message not shown | BUG-1250 | Dev Team | Pending Fix |
```

---

### 3. Bug Report Export

**Google Sheet Name:** `Bug Reports - Sprint [NUMBER] - [DATE]`

**Sheet Structure:**

**Sheet 1: All Bugs**
```
| Bug ID | Severity | Component | Title | Status | Found Date | Fixed Date | Assigned To |
|--------|----------|-----------|-------|--------|------------|------------|-------------|
| BUG-1250 | High | Web App | Filter returns wrong results | Open | 2026-02-02 | - | Dev Team |
| BUG-1251 | Medium | Mobile iOS | Button color incorrect | In Progress | 2026-02-02 | - | Dev Team |
```

**Sheet 2: Bug Details**
```
Bug ID: BUG-1250
Severity: High
Component: Web App, API
Environment: Staging

Description:
Product filter returns incorrect results when max < min price

User Story: US-2401
Test Case: TC-WEB-2401-002

Steps to Reproduce:
1. Go to products page
2. Set min: 500, max: 100
3. Click apply
Actual: All products shown
Expected: Error message

Impact: High - Affects all users
Status: Open
Assigned: Dev Team
```

**Sheet 3: Bugs by Severity**
```
Critical: [X] bugs
High: [X] bugs
Medium: [X] bugs
Low: [X] bugs
```

**Sheet 4: Bugs by Component**
```
Web App: [X]
Mobile iOS: [X]
Mobile Android: [X]
Dashboard: [X]
API: [X]
Database: [X]
```

**Sheet 5: Bugs by Type**
```
Functional: [X]
UI/UX: [X]
Performance: [X]
Security: [X]
Integration: [X]
Localization: [X]
```

**Sheet 6: Bug Resolution Timeline**
```
| Date | Total Bugs | Open | In Progress | Fixed | Closed | Reopen Rate |
|------|------------|------|-------------|-------|--------|-------------|
| Day 1 | 10 | 10 | 0 | 0 | 0 | 0% |
| Day 2 | 15 | 8 | 5 | 2 | 0 | 0% |
```

**Sheet 7: Critical/High Priority Bugs**
```
| Bug ID | Severity | Title | Blocking | Days Open | Status |
|--------|----------|-------|----------|-----------|--------|
| BUG-1250 | High | Filter wrong results | US-2401 | 2 | Open |
```

---

### 4. Story Analysis Export (from Skill 1)

**Google Sheet Name:** `Story QA Analysis - Sprint [NUMBER]`

**Sheet Structure:**

**Sheet 1: Story Summary**
```
| Story ID | Title | INVEST Pass | Issues Found | Severity | Status |
|----------|-------|-------------|--------------|----------|--------|
| US-2401 | Filter products | Failed | 3 | 2 High, 1 Medium | Needs Revision |
| US-2402 | Bulk inventory | Passed | 0 | - | Ready |
```

**Sheet 2: INVEST Analysis Details**
```
Story: US-2401

INVEST Criteria:
✓ Independent: Pass
✓ Negotiable: Pass
✗ Valuable: Fail - Business value unclear
✓ Estimable: Pass
✗ Small: Fail - Too large for one sprint
✗ Testable: Fail - Vague acceptance criteria

Issues Found: 3
- High: Missing API specification
- High: Vague acceptance criteria
- Medium: Story too large

Recommendation: Break into smaller stories, add API details
```

**Sheet 3: Issues by Severity**
```
Critical: [X] issues across [X] stories
High: [X] issues
Medium: [X] issues
Low: [X] issues
```

**Sheet 4: Bugs Created**
```
| Story ID | Bug ID | Issue | Severity | Status |
|----------|--------|-------|----------|--------|
| US-2401 | BUG-1248 | Missing API spec | High | Open |
| US-2401 | BUG-1249 | Vague criteria | High | Open |
```

---

### 5. Design Validation Export (from Skill 5)

**Google Sheet Name:** `Design Validation - Sprint [NUMBER]`

**Sheet Structure:**

**Sheet 1: Design Mismatches**
```
| Component | Screen | Issue | Severity | Figma Spec | Staging Actual | Bug ID |
|-----------|--------|-------|----------|------------|----------------|--------|
| Product Card | Products Page | Height incorrect | Medium | 400px | 405px | BUG-1252 |
| Button | All pages | Hover color wrong | Medium | #0051D5 | #0066CC | BUG-1253 |
```

**Sheet 2: By Component**
```
Web App: [X] issues
Mobile iOS: [X] issues
Mobile Android: [X] issues
Dashboard: [X] issues
```

**Sheet 3: By Category**
```
Layout: [X]
Colors: [X]
Typography: [X]
Component States: [X]
Icons: [X]
Responsive: [X]
Localization: [X]
```

**Sheet 4: Design QA Summary**
```
Total Components Validated: [X]
Design Matches: [X] (XX%)
Design Mismatches: [X] (XX%)
Bugs Created: [X]
Critical Issues: [X]
```

---

## Export Methods

### Method 1: CSV Export (Fallback - Always Works)

**When Google Sheets MCP not available:**
```bash
# Create CSV files
claude "Export test plan to ~/Qa_WorkFlow/exports/test-plan-sprint-25.csv"
claude "Export test cases to ~/Qa_WorkFlow/exports/test-cases-sprint-25.csv"
claude "Export bugs to ~/Qa_WorkFlow/exports/bugs-sprint-25.csv"

# Then manually import to Google Sheets
```

**CSV Structure - Test Cases:**
```csv
Test Case ID,Component,Priority,Type,User Story,Title,Status,Bug ID,Executed By,Date
TC-WEB-2401-001,Web App,Critical,Functional,US-2401,Filter by valid price,Not Run,,-,-
TC-API-2401-001,API,Critical,Integration,US-2401,API filtered results,Not Run,,-,-
```

**CSV Structure - Bug Reports:**
```csv
Bug ID,Severity,Component,Title,Description,Status,Found Date,User Story,Test Case,Assigned To
BUG-1250,High,Web App,Filter wrong results,Returns all products when max < min,Open,2026-02-02,US-2401,TC-WEB-2401-002,Dev Team
```

---

### Method 2: Direct Google Sheets Creation (If MCP Available)

**Using Google Drive MCP:**
```javascript
// Create new Google Sheet
create_google_sheet({
  title: "Test Plan - Sprint 25 - 2026-02-02",
  sheets: [
    {name: "Overview", data: overview_data},
    {name: "Test Items", data: stories_data},
    {name: "Schedule", data: schedule_data},
    {name: "Risks", data: risks_data}
  ]
})

// Share with team
share_google_sheet({
  sheet_id: "abc123",
  users: ["team@atlobha.com"],
  role: "editor"
})
```

---

### Method 3: Google Sheets API (Advanced)

**If you want automatic updates:**
```python
# Python script to update Google Sheets
from google.oauth2 import service_account
from googleapiclient.discovery import build

# Authenticate
creds = service_account.Credentials.from_service_account_file('credentials.json')
service = build('sheets', 'v4', credentials=creds)

# Update test results
values = [
  ['TC-WEB-2401-001', 'Pass', 'Eslam', '2026-02-02'],
  ['TC-WEB-2401-002', 'Fail', 'Eslam', '2026-02-02', 'BUG-1250']
]

service.spreadsheets().values().update(
  spreadsheetId='YOUR_SHEET_ID',
  range='TestCases!A2:E',
  valueInputOption='RAW',
  body={'values': values}
).execute()
```

---

## Usage Examples

### Export Test Plan
```bash
claude "Read skills/2-test-plan-management/SKILL.md and skills/12-google-sheets-integration/SKILL.md then create a test plan for Sprint 25 and export it to Google Sheets"
```

### Export Test Cases
```bash
claude "Read skills/3-test-case-management/SKILL.md and skills/12-google-sheets-integration/SKILL.md then generate test cases for US-2401 and export to Google Sheets format (CSV)"
```

### Export All Sprint Outputs
```bash
claude "Read skills/12-google-sheets-integration/SKILL.md then export ALL outputs from Sprint 25 testing:
- Test plan
- Test cases (all components)
- Bug reports
- Story analysis
- Design validation results

Create CSV files in ~/Qa_WorkFlow/exports/ ready for Google Sheets import"
```

### Real-time Test Execution Updates
```bash
claude "After each test case execution, update the Google Sheet with:
- Test case ID
- Status (Pass/Fail)
- Executed by
- Date
- Bug ID (if failed)
- Notes"
```

---

## Sheet Formatting Guidelines

### Colors
- **Header Row**: Dark blue (#1A237E), white text, bold
- **Critical/High**: Light red (#FFCDD2)
- **Medium**: Light yellow (#FFF9C4)
- **Low**: Light green (#C8E6C9)
- **Pass**: Green (#4CAF50)
- **Fail**: Red (#F44336)
- **Blocked**: Gray (#9E9E9E)

### Fonts
- **Headers**: Arial, 11pt, Bold
- **Body**: Arial, 10pt, Regular
- **Monospace** (IDs): Courier New, 10pt

### Column Widths
- ID columns: 150px
- Title columns: 300px
- Component: 120px
- Priority: 80px
- Status: 100px
- Dates: 100px
- Description: 400px (wrap text)

### Conditional Formatting
```
Status = "Pass" → Green background
Status = "Fail" → Red background
Status = "Blocked" → Gray background
Priority = "Critical" → Bold, red text
Priority = "High" → Bold, orange text
Days Open > 3 → Red background (for bugs)
```

### Filters
- Enable filters on all header rows
- Create filter views for:
  * By Component
  * By Priority
  * By Status
  * By Assigned To

### Data Validation
```
Status column: Dropdown (Not Run, Pass, Fail, Blocked, Skipped)
Priority: Dropdown (Critical, High, Medium, Low)
Component: Dropdown (Web App, Mobile iOS, Mobile Android, Dashboard, API, Database)
```

---

## Automation Workflows

### Workflow 1: Daily Test Execution Report

**Trigger:** End of each testing day

**Process:**
1. Gather test execution data from day
2. Update "Test Execution Progress" sheet
3. Update individual test case statuses
4. Generate summary email/Slack message

**Output:** Updated Google Sheet + Notification

---

### Workflow 2: Bug Creation Updates

**Trigger:** New bug created (Skill 4)

**Process:**
1. Add bug to "All Bugs" sheet
2. Update bug count in test case sheet
3. Update bug metrics
4. Link bug to test case

**Output:** Real-time bug tracking

---

### Workflow 3: Sprint Summary Report

**Trigger:** Sprint end

**Process:**
1. Gather all sprint data
2. Calculate metrics:
   - Total test cases: [X]
   - Pass rate: [X]%
   - Bugs found: [X]
   - Critical bugs: [X]
3. Create summary sheet
4. Share with stakeholders

**Output:** Sprint Summary Google Sheet

---

## Integration with Workflow
```
Test Planning (Skill 2)
         ↓
Generate test plan
         ↓
Export to Google Sheets (Skill 12) → "Test Plan - Sprint XX"
         ↓
         
Test Case Generation (Skill 3)
         ↓
Generate all test cases
         ↓
Export to Google Sheets (Skill 12) → "Test Cases - Sprint XX"
         ↓
         
Test Execution (Manual/Automated)
         ↓
Update test statuses
         ↓
Real-time update Google Sheet
         ↓
         
Bug Creation (Skill 4)
         ↓
Create bugs in Jira
         ↓
Export to Google Sheets (Skill 12) → "Bug Reports - Sprint XX"
         ↓
         
Sprint End
         ↓
Generate summary
         ↓
Export final report to Google Sheets
```

---

## Best Practices

1. **Naming Convention:**
   - Format: `[Type] - Sprint [Number] - [Date]`
   - Example: `Test Cases - Sprint 25 - 2026-02-02`

2. **Sheet Organization:**
   - One Google Sheets file per sprint per output type
   - Multiple sheets (tabs) within each file for different views

3. **Access Control:**
   - QA Team: Editor access
   - Dev Team: Viewer access (can comment)
   - Product Owner: Editor access
   - Stakeholders: Viewer access

4. **Update Frequency:**
   - Test Plan: Once at sprint start, update if changes
   - Test Cases: Real-time as executed
   - Bugs: Real-time as created/updated
   - Summary: Daily + final at sprint end

5. **Backup:**
   - Google Sheets auto-saves
   - Also keep CSV exports in `~/Qa_WorkFlow/exports/`
   - Version control via Google Sheets history

6. **Sharing:**
   - Share link in Jira sprint description
   - Post in Slack #qa-testing channel
   - Email to stakeholders

---

## Quick Reference Commands

### Export Test Plan
```bash
claude "Export test plan to CSV: ~/Qa_WorkFlow/exports/test-plan.csv"
```

### Export Test Cases
```bash
claude "Export all test cases to CSV: ~/Qa_WorkFlow/exports/test-cases.csv"
```

### Export Bugs
```bash
claude "Export bug list to CSV: ~/Qa_WorkFlow/exports/bugs.csv"
```

### Export Everything
```bash
claude "Read skills/12-google-sheets-integration/SKILL.md then export all sprint outputs to CSV files in ~/Qa_WorkFlow/exports/"
```

### Import to Google Sheets
```
1. Open Google Sheets
2. File → Import → Upload
3. Select CSV file
4. Import data
5. Format as per guidelines above
```

---

## Notes for Claude

When exporting to Google Sheets format:

1. **Always use proper CSV format** with headers
2. **Escape commas** in text fields (use quotes)
3. **Use consistent date format**: YYYY-MM-DD
4. **Include all relevant columns** for context
5. **Add formulas** where useful (totals, percentages)
6. **Format data** for readability (proper column order)
7. **Include metadata** (export date, sprint, who generated)
8. **Link related data** (test cases → bugs → stories)
9. **Use sheet structure** from this skill (multiple tabs)
10. **Follow naming conventions** exactly

**Goal:** Create clean, professional, readable spreadsheets that the entire team can use to track testing progress and quality metrics.

