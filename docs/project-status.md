# QA Workflow Skills - Project Status

**Project**: QA Sprint Workflow Automation
**Created**: January 27, 2026
**Last Updated**: February 02, 2026
**Status**: In Progress - Phase A Complete, Phase B Started

---

## Skills Created

### ✅ Skill 1: User Story QA
- **File**: `skills/1-user-story-qa/SKILL.md`
- **Size**: 16.7 KB
- **Purpose**: Automatically review Jira user stories against INVEST criteria and generate bug reports
- **Integration**: Jira/Atlassian MCP plugin
- **Features**:
  - INVEST criteria analysis
  - Bug categorization (Ambiguity, Missing Info, Testability, Scope, Value, Staging)
  - Severity classification (Critical, High, Medium, Low)
  - Auto-create bugs in Jira for story issues
  - Link bugs to user stories
  - Staging environment context (Web/Mobile/Dashboard/API/DB)
  - Atlobha-specific validation (SAR, bilingual, KSA)
- **Workflow**: 
  - PO tags story with "qa-review" in Jira
  - Auto-analyzes story via Jira MCP
  - Creates bugs for issues found
  - Updates story status
- **Status**: ✅ Complete with full Jira automation

---

### ✅ Skill 2: Test Plan Management
- **File**: `skills/2-test-plan-management/SKILL.md`
- **Size**: [KB]
- **Purpose**: Create and manage IEEE 829 compliant test plans with Jira/Confluence integration
- **Integration**: Jira/Atlassian MCP, Confluence
- **Features**:
  - IEEE 829-2008 standard compliance
  - Auto-read sprint stories from Jira
  - Comprehensive test plan generation
  - Risk assessment and mitigation
  - Entry/exit criteria definition
  - Test coverage matrix (Web/Mobile/Dashboard/API/DB)
  - Staging environment specifications
  - Auto-publish to Confluence
  - Link to Jira sprint
- **Staging Coverage**:
  - Web App (Desktop, Tablet, Mobile browsers)
  - Mobile Apps (iOS TestFlight, Android APK)
  - Dashboard (Admin panel)
  - APIs (Staging endpoints)
  - Database (Test data)
- **Atlobha Specifics**:
  - SAR currency testing
  - Arabic/English bilingual testing
  - KSA-specific features
- **Status**: ✅ Complete with Jira/Confluence automation

---

### ✅ Skill 3: Test Case Management
- **File**: `skills/3-test-case-management/SKILL.md`
- **Size**: [KB]
- **Purpose**: Generate and manage comprehensive test cases in Jira
- **Integration**: Jira/Atlassian MCP
- **Features**:
  - Positive test case generation (happy path)
  - Negative test case generation (error handling)
  - Boundary test cases (edge cases)
  - Integration test cases (API, database, cross-component)
  - UI/Localization test cases (Arabic RTL, English LTR)
  - Mobile-specific test cases (iOS, Android)
  - Dashboard test cases (admin functions)
  - Database test cases (data integrity)
  - Security test cases (authorization, authentication)
  - Performance test cases (staging baseline)
  - Auto-create in Jira as Test issues or subtasks
  - Link to user stories and test plan
- **Test Data Management**:
  - Customer test accounts
  - Admin test accounts
  - Staging database test data
  - API test tokens
- **Status**: ✅ Complete with full Jira integration

---

### ✅ Skill 4: Bug Report Template
- **File**: `skills/4-bug-report-template/SKILL.md`
- **Size**: [KB]
- **Purpose**: Generate standardized bug reports in Jira automatically
- **Integration**: Jira/Atlassian MCP, Confluence (for detailed docs)
- **Features**:
  - Comprehensive bug report template
  - Severity classification (Critical/High/Medium/Low)
  - Bug type categorization:
    * Functional bugs
    * UI/UX bugs
    * Performance bugs
    * Security bugs
    * Data/Database bugs
    * Integration bugs
    * Localization bugs (Arabic/English)
    * Mobile-specific bugs
  - Auto-create bugs in Jira
  - Link to user stories and test cases
  - Attach evidence (screenshots, logs)
  - Staging environment details
  - Reproduction steps
  - Impact assessment
  - Notify team (Jira comments, Slack)
- **Atlobha Specifics**:
  - SAR currency bug templates
  - Arabic/English localization bug templates
  - KSA-specific feature bug templates
  - Mobile app bug templates (iOS/Android)
- **Status**: ✅ Complete with Jira automation

---

### ✅ Skill 5: Design Testing (Figma)
- **File**: `skills/5-design-testing-figma/SKILL.md`
- **Size**: [KB]
- **Purpose**: Validate staging implementations against Figma designs
- **Integration**: Figma MCP plugin, Jira (Skill 4 for bugs)
- **Features**:
  - Direct Figma design access via MCP
  - Extract design specifications automatically
  - Capture Figma screenshots
  - Compare with staging implementation
  - Validate layout & spacing
  - Validate colors & styles (all states)
  - Validate typography
  - Validate component states (default, hover, active, disabled, error)
  - Validate icons & images
  - Validate responsive design (desktop, tablet, mobile)
  - Validate animations & transitions
  - Validate bilingual design (Arabic RTL, English LTR)
  - Auto-create design mismatch bugs in Jira
  - Attach comparison screenshots
- **Validation Categories**:
  - Layout bugs
  - Color bugs
  - Typography bugs
  - Component state bugs
  - Icon/Image bugs
  - Responsive bugs
  - Localization bugs
- **Figma MCP Capabilities**:
  - Access design files directly
  - Get component metadata
  - Extract design tokens
  - Get style specifications
  - Code Connect mappings
- **Status**: ✅ Complete with Figma MCP integration

---

## Pending Skills

### ⏳ Skill 6: Web App Testing
- **Purpose**: Browser-based testing for staging web application
- **Coverage**: Chrome, Safari, Firefox
- **Features Planned**:
  - Cross-browser testing
  - Responsive design testing
  - JavaScript error detection
  - Network request monitoring
  - Performance testing
  - Accessibility testing
  - Bilingual testing (Arabic/English)
- **Status**: Not started

---

### ⏳ Skill 7: Mobile Testing (iOS/Android)
- **Purpose**: Mobile app testing on iOS and Android platforms
- **Coverage**: iOS Simulator, Android Emulator, Real devices
- **Features Planned**:
  - iOS app testing (TestFlight builds)
  - Android app testing (Staging APK)
  - Device-specific testing
  - Touch gesture testing
  - Offline mode testing
  - Push notification testing
  - App performance testing
- **Status**: Not started

---

### ⏳ Skill 8: Dashboard Testing
- **Purpose**: Admin dashboard and back-office testing
- **Coverage**: Admin panel, Reports, Settings
- **Features Planned**:
  - Admin authentication testing
  - CRUD operations testing
  - Role-based access control
  - Bulk operations testing
  - Report generation testing
  - Data export testing
- **Status**: Not started

---

### ⏳ Skill 9: API Testing
- **Purpose**: REST API testing and validation
- **Coverage**: Staging API endpoints
- **Features Planned**:
  - API endpoint testing (GET, POST, PUT, DELETE)
  - Request/response validation
  - Authentication testing (OAuth 2.0)
  - Error handling testing
  - Performance testing (response times)
  - Data validation
  - Integration testing
- **Status**: Not started

---

### ⏳ Skill 10: Database Testing
- **Purpose**: Database integrity and operations validation
- **Coverage**: Staging database (PostgreSQL)
- **Features Planned**:
  - CRUD operations validation
  - Data integrity testing
  - Referential integrity testing
  - Query performance testing
  - Data migration testing
  - Backup/restore testing (staging only)
- **Status**: Not started

---

### ⏳ Skill 11: Security Testing
- **Purpose**: Security vulnerability assessment
- **Coverage**: All staging components
- **Features Planned**:
  - Authentication testing
  - Authorization testing (RBAC)
  - Input validation testing (XSS, SQL injection)
  - Session management testing
  - Data encryption testing
  - API security testing
  - Password policy testing
- **Status**: Not started

---

## Complete Workflow
```
Step 1: User Stories (Product Owner)
   ↓
Step 2: Story QA Review (Skill 1)
   - Auto-analyze via Jira MCP
   - Create bugs for issues
   - Update story status
   ↓
Step 3: Story Fixes (Product Owner)
   - Fix bugs from Story QA
   - Re-tag for review
   ↓
Step 4: Test Plan Creation (Skill 2)
   - Read stories from Jira
   - Generate IEEE 829 test plan
   - Publish to Confluence
   - Link to sprint
   ↓
Step 5: Test Cases Generation (Skill 3)
   - For each story, generate test cases
   - Create in Jira (linked to story)
   - Cover all staging components
   - All test types (positive, negative, boundary, integration)
   ↓
Step 6: Test Execution (QA Team)
   - Execute test cases
   - Web App testing (Skill 6)
   - Mobile testing (Skill 7)
   - Dashboard testing (Skill 8)
   - API testing (Skill 9)
   - Database testing (Skill 10)
   - Security testing (Skill 11)
   - Design validation (Skill 5)
   ↓
Step 7: Bug Reporting (Skill 4)
   - For each failed test, create bug
   - Auto-create in Jira
   - Link to test case and story
   - Attach evidence
   - Notify team
   ↓
Step 8: Bug Fixes (Developers)
   - Fix bugs
   - Deploy to staging
   - Mark ready for retest
   ↓
Step 9: Retest & Regression (QA Team)
   - Retest fixed bugs
   - Run regression suite
   - Update Jira statuses
   ↓
Step 10: UAT Sign-off (Product Owner)
   - Business validation
   - Approve for production
   ↓
Step 11: Production Deployment
   - Deploy to production
   - Production smoke testing
```

---

## Environment Architecture

### Staging Environment (All Testing)

**1. Staging Web App**
- URL: `https://staging.atlobha.com`
- Browsers: Chrome 120+, Safari 17+, Firefox 120+
- Devices: Desktop (1920x1080), Tablet (768x1024), Mobile (375x667)
- Languages: Arabic (RTL), English (LTR)
- Test accounts: customer1@staging.test, arabic-customer@staging.test

**2. Staging Mobile Apps**
- iOS: TestFlight builds, iPhone 15 Pro (iOS 17.2+)
- Android: Staging APK, Pixel 7 (Android API 33+)
- Languages: Arabic, English
- Test accounts: Same as web app

**3. Staging Dashboard**
- URL: `https://staging-admin.atlobha.com`
- Admin accounts: qa-admin@staging.test (full access)
- Features: Product management, Order management, User management, Reports

**4. Staging APIs**
- Base URL: `https://staging-api.atlobha.com`
- Authentication: OAuth 2.0 (test tokens)
- Documentation: Swagger at `/docs`
- Tools: Postman collections

**5. Staging Database**
- Type: PostgreSQL 15
- Access: Via staging APIs or read-only tool
- Test data: 500 products, 50 customers, 200 orders
- Safe to: Create, modify, delete test data

---

## Project Statistics

- **Total Skills Planned**: 11
- **Skills Completed**: 5 ✅ (45%)
- **Skills In Progress**: 0 ⏳
- **Skills Remaining**: 6 ⏳ (55%)
- **Total Documentation**: ~100+ KB
- **Skills Tested**: 5/5 ✅
- **Context**: Atlobha E-commerce QA automation (STAGING ONLY)

---

## Phase Breakdown

### Phase A: Core Skills (Complete! 🎉)
- ✅ Skill 1: User Story QA (16.7 KB)
- ✅ Skill 2: Test Plan Management
- ✅ Skill 3: Test Case Management
- ✅ Skill 4: Bug Report Template
- **Status**: 4/4 Complete (100%)

### Phase B: Platform Testing Skills (20% Complete)
- ✅ Skill 5: Design Testing (Figma)
- ⏳ Skill 6: Web App Testing
- ⏳ Skill 7: Mobile Testing (iOS/Android)
- ⏳ Skill 8: Dashboard Testing
- **Status**: 1/4 Complete (25%)

### Phase C: Specialized Testing Skills (Not Started)
- ⏳ Skill 9: API Testing
- ⏳ Skill 10: Database Testing
- ⏳ Skill 11: Security Testing
- **Status**: 0/3 Complete (0%)

---

## Integration Overview

### Jira/Atlassian MCP Integration
**Connected Skills:**
- Skill 1: Read/write user stories, create bugs
- Skill 2: Read sprint data, link test plans
- Skill 3: Create test cases, link to stories
- Skill 4: Create bug tickets, link to tests/stories

**Automation Capabilities:**
- Auto-analyze stories tagged with "qa-review"
- Auto-create test plans from sprint data
- Auto-generate test cases from stories
- Auto-create bugs from failed tests
- Auto-update statuses
- Auto-notify team

---

### Figma MCP Integration
**Connected Skills:**
- Skill 5: Design Testing

**Capabilities:**
- Direct access to Figma files
- Extract design specifications
- Get component metadata
- Capture design screenshots
- Compare with staging implementation
- Create design mismatch bugs

---

### Staging Environment Integration
**All Skills Use:**
- Staging Web App URLs
- Staging Mobile Apps (iOS/Android)
- Staging Dashboard URLs
- Staging API endpoints
- Staging Database (test data)
- Staging test accounts
- Staging-specific configurations

---

## Atlobha-Specific Features

### E-commerce Testing
- Product catalog testing
- Shopping cart functionality
- Checkout process (multi-step)
- Order management
- Inventory management
- Payment processing (test mode)

### SAR Currency
- All prices in SAR (ر.س)
- Decimal formatting (XX.XX)
- Currency symbol placement
- VAT calculations (15%)
- Price accuracy

### Bilingual Support (Arabic/English)
- Language switcher
- RTL layout (Arabic)
- LTR layout (English)
- All UI text translated
- Product descriptions in both languages
- Error messages translated
- Date/time formatting

### KSA-Specific Features
- Saudi address format
- KSA phone number format (+966)
- Regional payment methods (Mada, STC Pay)
- Saudi national holidays
- VAT compliance
- Regional shipping

---

## Next Steps

### Immediate (Phase B Completion)
1. ⏳ Create Skill 6: Web App Testing
   - Cross-browser testing
   - Responsive design validation
   - JavaScript error detection
   
2. ⏳ Create Skill 7: Mobile Testing
   - iOS simulator automation
   - Android emulator automation
   - Device-specific testing
   
3. ⏳ Create Skill 8: Dashboard Testing
   - Admin function testing
   - CRUD operations
   - Role-based access

### Short-term (Phase C)
4. ⏳ Create Skill 9: API Testing
   - Postman automation
   - API validation
   - Performance testing
   
5. ⏳ Create Skill 10: Database Testing
   - Data integrity
   - Query validation
   - Migration testing
   
6. ⏳ Create Skill 11: Security Testing
   - Vulnerability scanning
   - Auth/authorization testing
   - Input validation

### Long-term (Advanced Automation)
7. Create Agents with Subagents
   - Sprint Testing Agent
   - Regression Testing Agent
   - Performance Testing Agent
   
8. Enhanced Jira Integration
   - Auto-assign based on component
   - Smart bug prioritization
   - Automated test execution tracking
   
9. CI/CD Integration
   - Trigger tests on deployment
   - Auto-run regression suite
   - Block deployment on critical bugs

---

## Success Metrics

### Story Quality (Skill 1)
- Target: >80% stories pass QA review on first attempt
- Current: Tracking starts when automation live
- Metric: % stories passing INVEST criteria

### Test Coverage (Skills 2 & 3)
- Target: 100% user stories have test cases
- Target: >95% acceptance criteria covered
- Current: Tracking per sprint

### Bug Detection (Skill 4)
- Target: Find bugs before UAT
- Target: <5 critical bugs in production per quarter
- Current: Tracking bug severity distribution

### Design Quality (Skill 5)
- Target: <10% design mismatch bugs per sprint
- Target: Resolve design bugs before UAT
- Current: Tracking design bug count

### Overall Quality
- Target: >95% test pass rate before UAT
- Target: <3 production bugs per sprint
- Target: Zero critical bugs in production

---

## Notes

- **Environment**: ALL testing on STAGING only, never production
- **Languages**: Arabic and English (50/50 user split)
- **Currency**: SAR (Saudi Riyal) only
- **Region**: KSA (Kingdom of Saudi Arabia) focused
- **Platforms**: Web (Desktop/Tablet/Mobile browser), Mobile Apps (iOS/Android), Dashboard
- **Integration**: Jira for project management, Confluence for documentation, Figma for designs
- **Automation**: Claude Code with Skills + Jira MCP + Figma MCP

---

**Status**: 🚀 Phase A Complete! Moving to Phase B
**Created by**: Eslam Mamdouh - QA Engineer
**Learning Path**: AI-QA Transformation Program - Phase 2
**Last Updated**: February 02, 2026

