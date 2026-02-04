# User Story QA Skill

**Purpose:** Automatically review Jira user stories against INVEST criteria and generate bug reports for issues found.

**Created by:** Eslam Mamdouh - QA Engineer
**Project:** Atlobha E-commerce Platform
**Environment:** All testing on STAGING (Web App, Mobile App, Dashboard, Database, APIs)
**Integration:** 
- Jira/Atlassian (MCP plugin) - Read stories, create bugs automatically
- Bug Report Template (Skill 4) - Generate standardized bug reports

---

## Jira/Atlassian Integration

### Automatic Workflow

**Step 1: Fetch Stories from Jira**
```
Claude reads stories directly from Jira using Atlassian MCP plugin
- Query: Stories in current sprint
- Query: Stories in backlog with status "Ready for Review"
- Query: Specific story by ID (e.g., US-2401)
```

**Step 2: Analyze Stories**
```
Claude analyzes each story against INVEST criteria
Identifies issues automatically
Categorizes and prioritizes bugs
```

**Step 3: Create Bugs in Jira**
```
For each issue found:
- Creates bug ticket in Jira automatically
- Links bug to original user story
- Sets appropriate severity/priority
- Assigns to Product Owner
- Adds proper labels (story-qa, invest-criteria, staging)
```

**Step 4: Update Story Status**
```
If critical/high issues found:
- Add comment to original story
- Change status to "Needs Revision"
- Tag Product Owner for review

If story is clean:
- Add comment: "✅ INVEST criteria passed"
- Story ready for sprint planning
```

---

## Jira Fields Mapping

### Reading from Jira Stories

**Required Fields:**
- `key` - Story ID (e.g., US-2401)
- `summary` - Story title
- `description` - User story statement + details
- `customfield_10XXX` - Acceptance criteria (varies by Jira setup)
- `priority` - Story priority
- `labels` - Tags (web-app, mobile-app, dashboard, api, database)
- `components` - Affected staging components
- `sprint` - Current sprint info

**Optional Fields:**
- `customfield_10YYY` - Technical notes
- `assignee` - Developer assigned
- `reporter` - Product Owner
- `linked_issues` - Dependencies

---

### Writing Bugs to Jira

**Bug Ticket Structure:**
```
Project: Atlobha (same as story)
Issue Type: Bug
Summary: [Story QA Issue] [Brief description]
Description: [Detailed issue with INVEST context]
Priority: Critical/High/Medium/Low (based on severity)
Labels: 
  - story-qa
  - invest-criteria
  - [specific criteria failed: testability, ambiguity, etc.]
  - staging
Components: [Same as story + QA]
Linked Issues: 
  - "Blocks" → Original user story
Reporter: Eslam Mamdouh (QA)
Assignee: Product Owner
```

**Example Bug Created in Jira:**
```
Summary: [Story QA] US-2401 - Missing staging API endpoint specification
Description:
**Story Analyzed:** US-2401 - Customer can filter products

**INVEST Criterion Failed:** Estimable

**Issue Category:** Missing Information

**Severity:** High

**Description:**
The user story does not specify which staging API endpoint will be used for product filtering. This prevents:
- Accurate effort estimation
- API integration planning
- Staging test environment setup

**Current Story Text:**
"User can select price range and products update"

**Missing Information:**
- Staging API endpoint (e.g., GET /api/staging/products?min_price=X)
- Query parameters format
- Response structure
- Staging test data requirements

**Staging Impact:**
Cannot set up test environment or create test cases without API specification.

**Recommendation:**
Add technical notes section specifying:
```
Staging API: GET https://staging-api.atlobha.com/products
Query params: ?min_price=X&max_price=Y&currency=SAR
Test data: Products in staging DB range SAR 10-5000
```

**Affected Components:** Web App, Mobile App, APIs

**Next Steps:**
1. PO adds API specification to story
2. QA re-reviews story
3. If approved, story moves to "Ready for Development"

Priority: High
Labels: story-qa, invest-criteria, estimability, staging, api
Blocks: US-2401
```

---

## Staging Environment Context

### ⚠️ All Testing on Staging

Every user story must specify which staging components are affected:

**Jira Components/Labels:**
- `staging-web` - Staging Web App
- `staging-mobile-ios` - Staging iOS App
- `staging-mobile-android` - Staging Android App  
- `staging-dashboard` - Staging Admin Dashboard
- `staging-api` - Staging Backend APIs
- `staging-db` - Staging Database

**Required in Story:**
- Which staging components affected
- Staging test data requirements
- Staging API endpoints (if applicable)
- Staging environment configurations

---

## INVEST Criteria

### I - Independent
**Jira Check:**
- No "Blocks"/"Blocked by" links to other stories in sprint
- Can be deployed to staging separately
- No tight coupling with other features

**Common Issues:**
- Story depends on another story not yet in staging
- Requires production data not in staging
- Needs API endpoints not yet deployed to staging

---

### N - Negotiable
**Jira Check:**
- Description allows flexibility in implementation
- Not overly prescriptive on technical solution
- Comments show discussion/collaboration

**Common Issues:**
- Too specific about implementation details
- No room for technical alternatives
- Dictates exact UI/UX without flexibility

---

### V - Valuable
**Jira Check:**
- Clear business value in description
- User benefit stated in "so that" clause
- Priority matches business value
- Acceptance criteria demonstrate value delivery

**Common Issues:**
- Generic benefit ("so I can use the system")
- No clear ROI
- Priority doesn't match stated value

---

### E - Estimable
**Jira Check:**
- Story points assigned (or can be estimated)
- Acceptance criteria clear enough for sizing
- Technical approach definable
- Staging testing scope clear

**Common Issues:**
- Too vague for estimation
- Missing technical details
- Unclear staging test requirements
- No API specification for staging

---

### S - Small
**Jira Check:**
- Can complete in one sprint
- Story points ≤ 8 (or team's threshold)
- Single feature focus
- Testable in staging within 2-3 days

**Common Issues:**
- Multiple features combined
- Affects too many staging components
- Testing cycle too long for sprint

---

### T - Testable
**Jira Check:**
- Acceptance criteria field populated
- Each criterion measurable
- Success definable in staging
- Test data requirements specified

**Common Issues:**
- No acceptance criteria
- Criteria too vague ("works well")
- Cannot verify in staging
- Missing expected results

---

## Bug Categories for User Stories

### 1. Ambiguity Issues
**Jira Label:** `invest-ambiguity`
**Examples:**
- Vague language in description
- Multiple interpretations possible
- Unclear which staging component
- Undefined technical terms

**Bug Priority in Jira:** High
**Blocks Story:** Yes

---

### 2. Missing Information
**Jira Label:** `invest-missing-info`
**Examples:**
- No acceptance criteria field
- Missing staging API endpoints
- No test data requirements
- Undefined error handling
- Missing platform specification (web/mobile/dashboard)

**Bug Priority in Jira:** Critical/High
**Blocks Story:** Yes

---

### 3. Testability Issues
**Jira Label:** `invest-testability`
**Examples:**
- Cannot verify in staging
- No measurable criteria
- Missing expected results
- Unclear success definition

**Bug Priority in Jira:** High
**Blocks Story:** Yes

---

### 4. Scope Issues
**Jira Label:** `invest-scope`
**Examples:**
- Story too large (>8 points)
- Multiple features in one story
- Affects too many components
- Cannot complete in sprint

**Bug Priority in Jira:** Medium/High
**Blocks Story:** Possibly

---

### 5. Staging Environment Issues
**Jira Label:** `staging-blocker`
**Examples:**
- Requires production services not in staging
- Payment gateway not configured for test mode
- Missing staging test data
- API endpoints not deployed to staging
- Database schema not updated in staging

**Bug Priority in Jira:** Critical
**Blocks Story:** Yes

---

## Atlobha-Specific Jira Checklist

When reviewing stories, verify these fields/labels in Jira:

### Required Labels
- [ ] Platform: `web-app` or `mobile-app` or `dashboard`
- [ ] Environment: `staging`
- [ ] Localization: `bilingual` (if UI changes)
- [ ] Region: `ksa-specific` (if regional features)

### Required Components
- [ ] Staging component selected (staging-web/mobile/dashboard/api/db)

### Required Custom Fields
- [ ] **Acceptance Criteria** (custom field) - Must be populated
- [ ] **Staging Test Data** (custom field) - Test data requirements
- [ ] **API Endpoints** (custom field) - If backend changes
- [ ] **Localization Required** (checkbox) - Arabic/English needed

### E-commerce Checklist (in description/comments)
- [ ] SAR currency handling specified
- [ ] Shopping cart impact noted
- [ ] Checkout flow considered
- [ ] Order management implications
- [ ] Product catalog changes documented

---

## Automated Analysis Process

### Step 1: Query Jira for Stories
```javascript
// Using Atlassian MCP plugin
search_jql("project = ATLOBHA AND status = 'Ready for Review' AND sprint = currentSprint()")
```

Returns all stories ready for QA review in current sprint.

---

### Step 2: For Each Story, Extract Data
```javascript
story = {
  key: "US-2401",
  summary: "Customer can filter products by price",
  description: "[Full story text]",
  acceptanceCriteria: "[Custom field value]",
  components: ["staging-web", "staging-mobile", "staging-api"],
  labels: ["bilingual", "ksa-specific"],
  priority: "High",
  linkedIssues: []
}
```

---

### Step 3: INVEST Analysis
```javascript
analysis = {
  independent: checkDependencies(story.linkedIssues),
  negotiable: checkDescriptionFlexibility(story.description),
  valuable: checkBusinessValue(story.description),
  estimable: checkTechnicalClarity(story),
  small: checkStoryPoints(story) && checkScope(story),
  testable: checkAcceptanceCriteria(story.acceptanceCriteria)
}
```

---

### Step 4: Identify Issues
```javascript
issues = []
for each criterion that fails:
  issue = {
    category: "Missing Information",
    severity: "High",
    title: "[Story QA] US-2401 - Missing API specification",
    description: "[Detailed issue]",
    labels: ["story-qa", "invest-criteria", "estimability"],
    linkedIssue: story.key
  }
  issues.push(issue)
```

---

### Step 5: Create Bugs in Jira Automatically
```javascript
for each issue in issues:
  if issue.severity in ["Critical", "High"]:
    create_jira_bug({
      project: story.project,
      issueType: "Bug",
      summary: issue.title,
      description: issue.description,
      priority: issue.severity,
      labels: issue.labels,
      linkedIssues: [{
        type: "Blocks",
        key: story.key
      }],
      assignee: story.reporter, // Assign to PO
      components: story.components + ["QA"]
    })
```

---

### Step 6: Update Original Story
```javascript
add_comment(story.key, `
❌ Story QA Review Failed

**Issues Found:** ${issues.length}
- Critical: ${criticalCount}
- High: ${highCount}

**Status:** Needs Revision

**Blocking Bugs Created:**
${bugs.map(b => `- ${b.key}: ${b.summary}`).join('\n')}

**Next Steps:**
1. PO addresses blocking bugs
2. Update story with missing information
3. Re-tag for QA review

**Analyzed by:** Eslam Mamdouh (QA)
**Date:** ${today}
`)

// Update story status
transition_issue(story.key, "Needs Revision")
```

---

## Output Format (Automated)

### For Each Story Analyzed

**Jira Comment Added to Story:**
```
# Story QA Analysis - US-2401

**Analyzed by:** Eslam Mamdouh (QA)
**Date:** 2026-01-29
**Environment:** Staging

## INVEST Analysis

| Criterion | Status | Notes |
|-----------|--------|-------|
| Independent | ✅ Pass | No blocking dependencies |
| Negotiable | ✅ Pass | Implementation flexible |
| Valuable | ✅ Pass | Clear user benefit |
| Estimable | ❌ Fail | Missing API specification |
| Small | ✅ Pass | 5 story points, single sprint |
| Testable | ❌ Fail | Acceptance criteria vague |

## Issues Found: 2

### BUG-1234: [Story QA] Missing Staging API Specification
**Severity:** High
**Category:** Missing Information
**Status:** Created and linked

### BUG-1235: [Story QA] Vague Acceptance Criteria
**Severity:** High  
**Category:** Testability
**Status:** Created and linked

## Summary

**Total Issues:** 2 High
**Recommendation:** ❌ Not Ready - Needs Revision
**Status Changed:** Ready for Review → Needs Revision

## Next Steps
1. PO addresses BUG-1234 and BUG-1235
2. Add staging API endpoint specification
3. Clarify acceptance criteria with measurable results
4. Re-tag story with "qa-review" label for re-analysis

---
*Automated analysis by User Story QA Skill (Skill 1)*
```

---

## Jira Automation Rules

### Trigger: Story tagged with "qa-review"

**Actions:**
1. Claude analyzes story using this skill
2. INVEST criteria checked
3. Issues identified and bugs created
4. Original story updated with comment
5. If issues found: Status → "Needs Revision"
6. If clean: Status → "Ready for Sprint Planning"
7. Remove "qa-review" label
8. Add "qa-reviewed" label with date

---

### Trigger: Bug linked to story is resolved

**Actions:**
1. Check if all blocking QA bugs resolved
2. If yes: Re-analyze story automatically
3. Add comment with re-analysis results
4. If now passing: Status → "Ready for Sprint Planning"

---

## Integration with Workflow
```
PO creates user story in Jira
         ↓
PO adds label: "qa-review"
         ↓
[AUTOMATED] Jira triggers Claude
         ↓
Claude reads story via Atlassian MCP
         ↓
Claude analyzes with Skill 1
         ↓
Issues found?
    ├─ YES → Create bugs in Jira (Skill 4)
    │        Update story status
    │        Notify PO
    │        
    └─ NO  → Add approval comment
             Mark "Ready for Sprint Planning"
             Notify team
         ↓
PO fixes issues in Jira
         ↓
Bugs closed → Auto re-trigger analysis
         ↓
Story approved → Ready for Test Plan (Skill 2)
```

---

## Usage Examples

### Manual: Analyze Specific Story
```bash
claude "Read skills/1-user-story-qa/SKILL.md then analyze Jira story US-2401 and create bugs for any issues found"
```

### Automated: Analyze All Stories Tagged for Review
```bash
claude "Read skills/1-user-story-qa/SKILL.md then find all Jira stories with label 'qa-review' in current sprint, analyze each one, create bugs for issues, and update story status"
```

### Batch: Analyze Entire Sprint
```bash
claude "Read skills/1-user-story-qa/SKILL.md then analyze all Jira stories in Sprint 25, generate a summary report, and create bugs for critical/high issues"
```

---

## Best Practices for Jira Integration

1. **Use Consistent Labels:** Always use standard labels (story-qa, invest-criteria, staging)
2. **Link Bugs to Stories:** Use "Blocks" relationship so story cannot proceed
3. **Assign to PO:** Bugs assigned to Product Owner for resolution
4. **Automate Status Changes:** Let Claude update story status automatically
5. **Comment Thoroughly:** Add detailed analysis comments for transparency
6. **Track Metrics:** Use Jira queries to track story quality over time
7. **Re-analyze Automatically:** When bugs resolved, re-trigger analysis

---

## Jira Queries for Tracking

### Stories Needing QA Review
```
project = ATLOBHA AND labels = "qa-review" AND status != "Needs Revision"
```

### Stories Blocked by QA Issues
```
project = ATLOBHA AND status = "Needs Revision" AND labels = "qa-reviewed"
```

### QA Bugs by Severity
```
project = ATLOBHA AND issueType = Bug AND labels = "story-qa" AND priority = High
```

### Story Quality Metrics
```
project = ATLOBHA AND labels = "qa-reviewed" AND resolved >= -30d
// Check ratio of stories passing vs needing revision
```

---

## Notes for Claude

When using Jira integration:

1. **Always use Atlassian MCP plugin** to read/write Jira
2. **Extract all required fields** from story (summary, description, custom fields)
3. **Check existing linked bugs** before creating duplicates
4. **Follow Jira field mapping** exactly as specified
5. **Use proper issue relationships** (Blocks, Blocked by)
6. **Add comprehensive comments** for audit trail
7. **Update story status** based on analysis results
8. **Assign bugs to PO** automatically
9. **Use consistent labels** for tracking
10. **Consider staging environment** in every analysis

**Goal:** Fully automated story quality gate before sprint planning.

---

## Success Metrics

Track these in Jira:
- % of stories passing QA review on first analysis
- Average number of issues per story
- Time from "qa-review" to "Ready for Sprint Planning"
- Most common INVEST criteria failures
- Reduction in development rework due to story quality issues

