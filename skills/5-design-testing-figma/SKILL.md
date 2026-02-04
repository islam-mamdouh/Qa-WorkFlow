# Design Testing (Figma) Skill

**Skill Number:** 5
**Purpose:** Automatically validate staging implementations against Figma designs using Figma MCP plugin integration.

**Created by:** Eslam Mamdouh - QA Engineer
**Project:** Atlobha E-commerce Platform
**Environment:** Compare STAGING implementations to Figma designs
**Integration:**
- Figma MCP Plugin - Direct access to Figma designs, screenshots, metadata
- Skill 4 (Bug Report Template) - Create design mismatch bugs in Jira
- Skill 3 (Test Case Management) - Design validation test cases
- Staging Web App, Mobile Apps - Implementation to validate

---

## Figma MCP Integration

### Connected Plugin Capabilities

You have Figma MCP server connected, which enables:

**1. Direct Design Access**
```
Read Figma files directly
Access design specifications
Get component metadata
View design tokens and variables
```

**2. Screenshot Comparison**
```
Capture Figma design screenshots
Compare with staging implementation screenshots
Identify visual differences
```

**3. Design Context**
```
Get design system rules
Access component properties
Read design annotations
View style specifications
```

**4. Code Connect**
```
Access Code Connect mappings
Link designs to implementation code
Validate component usage
```

---

## Automatic Workflow

### Step 1: Access Figma Design
```
Claude uses Figma MCP to:
- Open specific Figma file/page
- Navigate to component/screen
- Extract design specifications
- Capture design screenshot
```

**Example:**
```bash
# Claude accesses Figma via MCP
figma://file/ABC123/Product-Filter-Design
```

---

### Step 2: Capture Staging Implementation
```
Navigate to staging environment
Capture screenshot of implemented feature
Document actual implementation specs
```

**Example:**
```bash
# Staging Web App
https://staging.atlobha.com/products?filter=open

# Take screenshot using browser tools
screencapture staging-implementation.png
```

---

### Step 3: Compare Design vs Implementation
```
Claude analyzes:
- Visual alignment
- Spacing and padding
- Colors and typography
- Component states
- Responsive behavior
- Arabic/English layouts
```

---

### Step 4: Document Discrepancies
```
For each mismatch:
- Screenshot comparison (Figma vs Staging)
- Exact measurements (from Figma specs)
- Severity assessment
- Component identification
```

---

### Step 5: Create Design Bugs in Jira
```
Auto-create bugs for mismatches using Skill 4
Link to Figma design
Attach comparison screenshots
Assign to designer + developer
```

---

## Staging Environment Context

### ⚠️ All Design Validation in Staging

Compare Figma designs against:

**Staging Web App:**
- URL: `https://staging.atlobha.com`
- Browsers: Chrome, Safari, Firefox
- Screens: Desktop (1920x1080), Tablet (768x1024), Mobile (375x667)
- Languages: Arabic (RTL), English (LTR)

**Staging Mobile Apps:**
- iOS: TestFlight build, iPhone 15 Pro
- Android: Staging APK, Pixel 7
- Languages: Arabic, English

**Staging Dashboard:**
- URL: `https://staging-admin.atlobha.com`
- Admin interface components

---

## Design Validation Categories

### 1. Layout & Spacing

**What to Check:**
- Element positioning (X, Y coordinates from Figma)
- Margins between elements
- Padding inside containers
- Grid alignment
- Responsive breakpoints

**Figma Data Available via MCP:**
```json
{
  "element": "Product Card",
  "position": {"x": 24, "y": 80},
  "size": {"width": 320, "height": 400},
  "padding": {"top": 16, "right": 16, "bottom": 16, "left": 16},
  "margin": {"bottom": 24}
}
```

**Validation Process:**
```
1. Get spacing from Figma (via MCP)
2. Inspect staging implementation (DevTools)
3. Compare actual vs expected
4. Document differences
```

**Example Test Case:**
```
TC-DESIGN-001: Product card spacing matches Figma

Figma Specs (via MCP):
- Card width: 320px
- Card height: 400px
- Padding: 16px all sides
- Bottom margin: 24px

Staging Implementation (DevTools):
- Card width: 320px ✅
- Card height: 405px ❌ (Expected: 400px)
- Padding: 16px ✅
- Bottom margin: 20px ❌ (Expected: 24px)

Issues Found: 2
- Height off by 5px
- Bottom margin off by 4px
```

---

### 2. Colors & Styles

**What to Check:**
- Background colors
- Text colors
- Border colors
- Button colors (all states: default, hover, active, disabled)
- Shadows and gradients
- Opacity values

**Figma Data Available via MCP:**
```json
{
  "element": "Primary Button",
  "fill": {"r": 0, "g": 122, "b": 255, "a": 1},
  "hexColor": "#007AFF",
  "states": {
    "default": "#007AFF",
    "hover": "#0051D5",
    "active": "#004DB8",
    "disabled": "#B3D9FF"
  }
}
```

**Validation Process:**
```
1. Get color values from Figma (via MCP)
2. Inspect staging (DevTools Computed Styles)
3. Compare HEX/RGB values exactly
4. Test all interactive states (hover, click, disabled)
```

**Example Test Case:**
```
TC-DESIGN-002: Primary button colors match Figma

Figma Specs (via MCP):
- Default: #007AFF (rgb(0, 122, 255))
- Hover: #0051D5
- Active: #004DB8
- Disabled: #B3D9FF

Staging Implementation:
- Default: #007AFF ✅
- Hover: #0066CC ❌ (Expected: #0051D5)
- Active: #004DB8 ✅
- Disabled: #CCCCCC ❌ (Expected: #B3D9FF)

Issues Found: 2
- Hover state wrong color
- Disabled state wrong color
```

---

### 3. Typography

**What to Check:**
- Font family
- Font size
- Font weight
- Line height
- Letter spacing
- Text alignment
- Text color

**Figma Data Available via MCP:**
```json
{
  "element": "Product Title",
  "fontFamily": "SF Pro Display",
  "fontSize": 20,
  "fontWeight": 600,
  "lineHeight": 28,
  "letterSpacing": -0.5,
  "textAlign": "right", // RTL for Arabic
  "color": "#1D1D1F"
}
```

**Validation Process:**
```
1. Get typography from Figma (via MCP)
2. Inspect staging text (DevTools)
3. Compare all properties
4. Test in both Arabic (RTL) and English (LTR)
```

**Example Test Case:**
```
TC-DESIGN-003: Product title typography matches Figma

Figma Specs (via MCP):
- Font: SF Pro Display
- Size: 20px
- Weight: 600 (Semi-Bold)
- Line Height: 28px
- Letter Spacing: -0.5px
- Color: #1D1D1F

Staging Implementation (Arabic):
- Font: SF Pro Display ✅
- Size: 20px ✅
- Weight: 400 ❌ (Expected: 600)
- Line Height: 24px ❌ (Expected: 28px)
- Letter Spacing: 0px ❌ (Expected: -0.5px)
- Color: #1D1D1F ✅
- Alignment: Right ✅ (RTL)

Issues Found: 3
- Font weight too light
- Line height too short
- Letter spacing missing
```

---

### 4. Component States

**What to Check:**
- Default state
- Hover state
- Active/pressed state
- Focused state
- Disabled state
- Loading state
- Error state
- Success state

**Figma Data Available via MCP:**
```json
{
  "component": "Input Field",
  "states": {
    "default": {
      "border": "#D1D1D6",
      "background": "#FFFFFF"
    },
    "focused": {
      "border": "#007AFF",
      "background": "#FFFFFF"
    },
    "error": {
      "border": "#FF3B30",
      "background": "#FFF5F5"
    },
    "disabled": {
      "border": "#E5E5EA",
      "background": "#F2F2F7"
    }
  }
}
```

**Validation Process:**
```
1. Get all states from Figma (via MCP)
2. Interact with staging component
3. Capture each state
4. Compare all states
```

**Example Test Case:**
```
TC-DESIGN-004: Input field states match Figma

Test all states on staging input field:

Default State:
- Figma: Border #D1D1D6, BG #FFFFFF
- Staging: Border #D1D1D6 ✅, BG #FFFFFF ✅

Focused State:
- Figma: Border #007AFF (2px), BG #FFFFFF
- Staging: Border #007AFF (1px) ❌, BG #FFFFFF ✅

Error State:
- Figma: Border #FF3B30, BG #FFF5F5
- Staging: Border #FF0000 ❌, BG #FFF5F5 ✅

Disabled State:
- Figma: Border #E5E5EA, BG #F2F2F7
- Staging: Border #E5E5EA ✅, BG #F2F2F7 ✅

Issues Found: 2
- Focused border too thin (1px vs 2px)
- Error border wrong color (#FF0000 vs #FF3B30)
```

---

### 5. Icons & Images

**What to Check:**
- Icon size and color
- Image dimensions
- Image aspect ratio
- Icon alignment
- Image quality/resolution
- SVG vs raster

**Figma Data Available via MCP:**
```json
{
  "element": "Shopping Cart Icon",
  "type": "icon",
  "size": {"width": 24, "height": 24},
  "color": "#1D1D1F",
  "format": "SVG",
  "strokeWidth": 1.5
}
```

**Example Test Case:**
```
TC-DESIGN-005: Shopping cart icon matches Figma

Figma Specs (via MCP):
- Size: 24x24px
- Color: #1D1D1F
- Format: SVG
- Stroke: 1.5px

Staging Implementation:
- Size: 20x20px ❌ (Expected: 24x24px)
- Color: #000000 ❌ (Expected: #1D1D1F)
- Format: SVG ✅
- Stroke: 2px ❌ (Expected: 1.5px)

Issues Found: 3
- Icon too small
- Color too dark
- Stroke too thick
```

---

### 6. Responsive Design

**What to Check:**
- Desktop layout (1920x1080)
- Tablet layout (768x1024)
- Mobile layout (375x667)
- Breakpoint behavior
- Element reflow
- Hidden/shown elements per screen size

**Figma Data Available via MCP:**
```json
{
  "screen": "Product Filter",
  "variants": {
    "desktop": {
      "layout": "sidebar",
      "filterPosition": "left",
      "filterWidth": 280
    },
    "tablet": {
      "layout": "modal",
      "filterPosition": "overlay"
    },
    "mobile": {
      "layout": "bottom-sheet",
      "filterPosition": "bottom"
    }
  }
}
```

**Example Test Case:**
```
TC-DESIGN-006: Product filter responsive behavior matches Figma

Desktop (1920x1080):
- Figma: Sidebar left, width 280px
- Staging: Sidebar left ✅, width 300px ❌

Tablet (768x1024):
- Figma: Modal overlay
- Staging: Modal overlay ✅

Mobile (375x667):
- Figma: Bottom sheet slides up
- Staging: Full screen modal ❌ (Expected: Bottom sheet)

Issues Found: 2
- Desktop sidebar 20px too wide
- Mobile uses wrong layout pattern
```

---

### 7. Animations & Transitions

**What to Check:**
- Transition duration
- Easing function
- Animation type
- Trigger behavior
- Loading animations

**Figma Data Available via MCP:**
```json
{
  "interaction": "Modal Open",
  "animation": {
    "type": "slide-up",
    "duration": 300,
    "easing": "ease-out"
  }
}
```

**Example Test Case:**
```
TC-DESIGN-007: Modal animation matches Figma

Figma Specs (via MCP):
- Animation: Slide up from bottom
- Duration: 300ms
- Easing: ease-out

Staging Implementation:
- Animation: Fade in ❌ (Expected: Slide up)
- Duration: 200ms ❌ (Expected: 300ms)
- Easing: linear ❌ (Expected: ease-out)

Issues Found: 3
- Wrong animation type
- Too fast
- Wrong easing
```

---

### 8. Bilingual Design (Arabic/English)

**What to Check:**
- RTL layout for Arabic
- LTR layout for English
- Text alignment (right for Arabic, left for English)
- Icon mirroring (directional icons flip in RTL)
- Number formatting
- Date formatting

**Figma Data Available via MCP:**
```json
{
  "component": "Product Card",
  "localization": {
    "arabic": {
      "direction": "rtl",
      "textAlign": "right",
      "padding": {"right": 16, "left": 16}
    },
    "english": {
      "direction": "ltr",
      "textAlign": "left",
      "padding": {"left": 16, "right": 16}
    }
  }
}
```

**Example Test Case:**
```
TC-DESIGN-008: Product card bilingual layout matches Figma

Arabic (RTL):
- Figma: Text align right, icon position left
- Staging: Text align right ✅, icon position right ❌

English (LTR):
- Figma: Text align left, icon position right
- Staging: Text align left ✅, icon position right ✅

Issues Found: 1
- Arabic: Icon not mirrored for RTL
```

---

## Design Testing Process

### Step 1: Identify Design to Validate

**Input Sources:**
- User story references Figma design
- Sprint includes new UI features
- Design handoff from design team

**Using Figma MCP:**
```bash
# Claude accesses Figma file directly
figma://file/[FILE-ID]/[PAGE-NAME]

Example:
figma://file/ABC123/Sprint-25-Product-Filter
```

---

### Step 2: Extract Design Specifications

**Using Figma MCP Plugin:**
```
Claude calls Figma MCP to:
1. Get component metadata
2. Extract design tokens (colors, spacing, typography)
3. Capture design screenshot
4. Read design annotations
5. Get component properties
```

**Example Data Retrieved:**
```json
{
  "file": "Atlobha Mobile App",
  "page": "Product Pages",
  "frame": "Product Filter",
  "components": [
    {
      "name": "Price Range Slider",
      "position": {"x": 24, "y": 200},
      "size": {"width": 327, "height": 60},
      "properties": {
        "track_height": 4,
        "thumb_size": 24,
        "color_primary": "#007AFF",
        "color_track": "#E5E5EA"
      }
    }
  ]
}
```

---

### Step 3: Capture Staging Implementation

**Navigate to Staging:**
```bash
# Web App
https://staging.atlobha.com/products

# Mobile App
Open staging iOS/Android app
```

**Capture Screenshots:**
```bash
# Desktop
screencapture -w ~/Qa_WorkFlow/design-validation/staging-desktop.png

# Mobile (via simulator)
xcrun simctl io booted screenshot ~/Qa_WorkFlow/design-validation/staging-ios.png

# Android
adb exec-out screencap -p > ~/Qa_WorkFlow/design-validation/staging-android.png
```

**Inspect Implementation:**
```bash
# Use browser DevTools
- Open DevTools (F12)
- Select element
- Check Computed styles
- Measure distances (pixel ruler)
- Verify colors (color picker)
```

---

### Step 4: Compare Design vs Implementation

**Visual Comparison:**
```
Place Figma screenshot and staging screenshot side-by-side
Identify visual differences
Mark discrepancies
```

**Measurement Comparison:**
```
Figma Specs (via MCP) | Staging (DevTools) | Match?
----------------------------------------------------
Width: 320px         | Width: 320px        | ✅
Height: 400px        | Height: 405px       | ❌
Padding: 16px        | Padding: 16px       | ✅
Color: #007AFF       | Color: #0066CC      | ❌
```

---

### Step 5: Document Discrepancies

For each mismatch, document:
```
Discrepancy: Product card height incorrect

Component: Product Card
Location: Products page, grid layout
Screen: Desktop (1920x1080)

Figma Specification (via MCP):
- Height: 400px
- Frame: "Product Card - Desktop"
- File: "Atlobha Web App Designs"

Staging Implementation:
- Height: 405px
- URL: https://staging.atlobha.com/products
- Browser: Chrome 120

Difference:
- +5px taller than design

Impact: Medium
- Disrupts grid alignment
- Makes page 5px longer per card row

Evidence:
- Figma screenshot: [attached]
- Staging screenshot: [attached]
- DevTools measurement: [attached]
```

---

### Step 6: Create Design Bug in Jira

**Using Skill 4 (Bug Report Template):**
```javascript
create_design_bug({
  summary: "[DESIGN] Product card height 5px taller than Figma",
  severity: "Medium",
  component: "Staging Web App",
  
  description: `
**Component:** Product Card
**Page:** Products listing
**Screen Size:** Desktop (1920x1080)

**Figma Design (via MCP):**
- Height: 400px
- File: Atlobha Web App Designs > Product Pages > Product Card
- Link: [Figma link]

**Staging Implementation:**
- Height: 405px
- URL: https://staging.atlobha.com/products

**Difference:** +5px

**Impact:**
- Grid alignment disrupted
- Visual inconsistency with design

**Screenshots:**
- Figma design: [attached]
- Staging actual: [attached]
- Side-by-side comparison: [attached]
  `,
  
  labels: ["design-mismatch", "staging", "web-app", "ui"],
  linkedIssues: [{
    type: "Relates to",
    key: "US-2401" // User story
  }],
  
  assignee: "frontend-developer",
  watchers: ["designer", "qa-lead"]
})
```

---

## Atlobha-Specific Design Validation

### SAR Currency Display

**Figma Design:**
```json
{
  "price_display": {
    "arabic": "١٠٠ ر.س",
    "english": "SAR 100",
    "font": "SF Pro Display",
    "size": 20,
    "weight": 600,
    "color": "#1D1D1F"
  }
}
```

**Validation:**
```
Check both languages:
- Arabic: Shows "١٠٠ ر.س" (Arabic numerals + SAR symbol)
- English: Shows "SAR 100" or "100 SAR"
- Font and styling match Figma
```

---

### Arabic RTL Layout

**Figma Design:**
```json
{
  "product_card_arabic": {
    "direction": "rtl",
    "image_position": "right",
    "text_align": "right",
    "icon_chevron": "left", // Flipped for RTL
    "padding": {"right": 16, "left": 16}
  }
}
```

**Validation:**
```
Switch to Arabic:
- Layout mirrors correctly (RTL)
- Text aligns right
- Images and icons in correct positions
- Directional icons (arrows) flip
- Padding maintained
```

---

### KSA-Specific UI Elements

**Figma Design:**
```json
{
  "payment_methods": {
    "display_order": ["Mada", "STC Pay", "Visa", "Mastercard"],
    "mada_icon": {
      "type": "image",
      "size": {"width": 48, "height": 32}
    }
  }
}
```

**Validation:**
```
Check payment methods section:
- Mada displayed first (KSA priority)
- Correct icon sizes
- All KSA payment methods present
- Proper branding colors
```

---

## Design Validation Test Cases

### Template for Design Test Cases
```
TC-DESIGN-[NUMBER]: [Component] [aspect] matches Figma

**Component:** [Name from Figma]
**Page/Screen:** [Location in app]
**Device/Screen:** [Desktop/Tablet/Mobile, size]
**Language:** [Arabic/English/Both]

**Figma Specs (via MCP):**
- [Property 1]: [Value]
- [Property 2]: [Value]
- [Property 3]: [Value]

**Steps:**
1. Access Figma design via MCP
   → Extract specifications
   
2. Navigate to staging: [URL or app screen]
   → Component visible
   
3. Inspect component (DevTools/Screenshot)
   → Capture actual values
   
4. Compare Figma vs Staging
   → Document matches and mismatches

**Expected Result:**
All specifications match Figma design exactly

**Evidence:**
- Figma screenshot
- Staging screenshot
- Side-by-side comparison
- DevTools measurements

**Status:** [Pass/Fail]
**Issues Found:** [Number]
**Bugs Created:** [BUG-XXXX links]
```

---

## Design Bug Categories

### 1. Layout Bugs
- Spacing incorrect
- Alignment off
- Responsive behavior wrong
- Grid broken

**Severity:** Medium-High

---

### 2. Color Bugs
- Wrong color values
- Missing hover/active states
- Contrast issues

**Severity:** Medium

---

### 3. Typography Bugs
- Font size wrong
- Font weight wrong
- Line height off
- Letter spacing missing

**Severity:** Low-Medium

---

### 4. Component State Bugs
- Missing states (hover, disabled, error)
- State styling incorrect
- Transitions wrong

**Severity:** Medium

---

### 5. Icon/Image Bugs
- Wrong size
- Wrong color
- Missing icons
- Low resolution images

**Severity:** Low-Medium

---

### 6. Responsive Bugs
- Breakpoint behavior wrong
- Mobile layout incorrect
- Tablet layout missing

**Severity:** High (affects multiple screen sizes)

---

### 7. Localization Bugs (Arabic/English)
- RTL not working
- Text alignment wrong
- Icons not mirrored
- Number formatting incorrect

**Severity:** High (affects Arabic users - 50% of Atlobha users)

---

## Figma MCP Commands Reference

### Access Design Files
```
figma.get_file({file_id: "ABC123"})
→ Returns file metadata, pages, frames

figma.get_node({file_id: "ABC123", node_id: "456:789"})
→ Returns specific component/frame data

figma.get_image({file_id: "ABC123", node_id: "456:789"})
→ Returns screenshot of component
```

---

### Extract Design Tokens
```
figma.get_styles({file_id: "ABC123"})
→ Returns color styles, text styles, effects

figma.get_variables({file_id: "ABC123"})
→ Returns design tokens (colors, spacing, etc.)
```

---

### Get Component Specifications
```
figma.get_component({file_id: "ABC123", component_id: "789:012"})
→ Returns component properties, variants, metadata

Returns example:
{
  "name": "Button/Primary",
  "properties": {
    "size": {"width": 200, "height": 44},
    "padding": {"horizontal": 24, "vertical": 12},
    "background": "#007AFF",
    "corner_radius": 8
  }
}
```

---

## Workflow Integration
```
Sprint planning → Designer creates Figma designs
         ↓
Development implements features
         ↓
QA uses Skill 5: Design Testing
         ↓
Access Figma via MCP plugin
    Extract specs, capture screenshots
         ↓
Compare with staging implementation
    Capture staging screenshots
    Measure actual values
         ↓
Document discrepancies
         ↓
Create design bugs in Jira (Skill 4)
    Attach comparison screenshots
    Link to Figma design
    Assign to developer + designer
         ↓
Developer fixes → Designer reviews
         ↓
QA re-validates → Close bugs if fixed
```

---

## Usage Examples

### Validate Specific Component
```bash
claude "Read skills/5-design-testing-figma/SKILL.md then validate the Product Filter component on staging web app against Figma design and create bugs for any mismatches"
```

### Validate Entire Page
```bash
claude "Read skills/5-design-testing-figma/SKILL.md then validate the Products page (desktop, tablet, mobile) against Figma designs and create a comprehensive report with all discrepancies"
```

### Validate Bilingual Design
```bash
claude "Read skills/5-design-testing-figma/SKILL.md then validate Product Card in both Arabic and English against Figma designs, checking RTL/LTR layouts"
```

---

## Best Practices

1. **Validate early:** Check designs as soon as implemented
2. **Use Figma MCP:** Always get specs from Figma, don't rely on memory
3. **Exact measurements:** Use DevTools pixel ruler for precision
4. **Test all states:** Default, hover, active, disabled, error
5. **Test all screens:** Desktop, tablet, mobile
6. **Test both languages:** Arabic RTL and English LTR
7. **Document everything:** Screenshots + measurements
8. **Prioritize correctly:** Critical layout issues > minor spacing
9. **Work with designer:** Collaborate on acceptable tolerances (±1-2px often OK)
10. **Track patterns:** If button colors wrong everywhere, it's a design token issue

---

## Quality Checklist

Before reporting design bug:

- [ ] Accessed Figma design via MCP
- [ ] Extracted exact specifications
- [ ] Captured Figma screenshot
- [ ] Tested on correct screen size
- [ ] Tested in correct language (if applicable)
- [ ] Captured staging screenshot
- [ ] Measured actual implementation (DevTools)
- [ ] Compared side-by-side
- [ ] Documented exact differences (with numbers)
- [ ] Assessed severity correctly
- [ ] Created comparison image
- [ ] Linked to Figma design
- [ ] Linked to user story (if applicable)
- [ ] Assigned to developer + cc designer

---

## Notes for Claude

When performing design validation:

1. **Always use Figma MCP** - Don't rely on descriptions, get exact specs
2. **Be precise** - 1px matters in design
3. **Screenshot everything** - Visual proof required
4. **Test all variants** - Desktop, tablet, mobile, Arabic, English
5. **Test all states** - Hover, active, focus, disabled, error
6. **Measure accurately** - Use DevTools measurements
7. **Consider context** - Some differences might be intentional (performance, technical limitations)
8. **Collaborate** - Tag designer on bugs for validation
9. **Prioritize** - Layout > Colors > Spacing > Minor details
10. **Document clearly** - Developers need exact numbers to fix

**Goal:** Ensure staging implementation matches Figma designs pixel-perfect, providing excellent user experience matching design team's vision.

