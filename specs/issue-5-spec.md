# Technical Specification --- Issue #5

## 1. Issue Overview

| Field | Value |
|-------|-------|
| Title | Inside the footer, when user hovers on "Contact Us" not text being displayed |
| Description | The "Contact Us" link in the Footer lacked a tooltip on hover, unlike Privacy Policy, Terms of Service, and Cookie Policy links which all had tooltips. Users needed guidance about what the link does before clicking. |
| Labels | None |
| Priority | Low |

## 2. Problem Analysis

**Root cause (verified):** `src/components/Footer.jsx` line ~163 contained the "Contact Us" link without a `<Tooltip>` wrapper. The three sibling links (Privacy Policy, Terms of Service, Cookie Policy) were already wrapped in the shared `Tooltip` component imported at the top of the file. The omission was a simple oversight during initial development.

No logic, routing, or state changes were needed — the fix was purely presentational.

## 3. Proposed Solution

Wrap the existing "Contact Us" `<Link>` element in the same `<Tooltip>` component used by its sibling footer links, supplying a contextual `content` prop that describes the link's purpose.

**Trade-offs:** None. The pattern already exists; this is a one-to-one application of it.

## 4. Step-by-Step Implementation

1. **Open `src/components/Footer.jsx`** — locate the "Contact Us" `<Link>` block (was at ~line 163).
2. **Wrap in `<Tooltip>`** — add `<Tooltip content="Have a question or facing an issue? Send a message to our admin team and we'll get back to you as soon as possible.">` around the link, matching the pattern of adjacent links.
3. **Verify** — hover over "Contact Us" in the browser and confirm the tooltip appears.

## 5. Verification Strategy

### Manual Checks

- Hover over "Contact Us" in the footer → tooltip appears with help text
- Hover over Privacy Policy / Terms of Service / Cookie Policy → tooltips still appear (no regression)
- Click "Contact Us" → navigates to `/contact` as before

### Unit Tests

- N/A — tooltip rendering is a presentational concern covered by visual inspection; no business logic changed.

## 6. Files to Modify

| File Path | Nature of Change |
|-----------|-----------------|
| `src/components/Footer.jsx` | Wrap "Contact Us" link in `<Tooltip>` with descriptive content prop |

## 7. New Files to Create

None.

## 8. Existing Utilities to Leverage

| Utility | Benefit |
|---------|---------|
| `src/components/Tooltip.jsx` | Already used by sibling footer links; no new dependency |

## 9. Acceptance Criteria

- Hovering "Contact Us" in the footer displays a tooltip with helpful text
- No regression to other footer link tooltips
- No new components or dependencies introduced

## 10. Out of Scope

- Tooltip styling changes
- Contact page content changes
- Any backend or API work

---

> **Status:** ✅ Already fixed in commit `4f1e4ce` (merged to `main` via PR #6).
