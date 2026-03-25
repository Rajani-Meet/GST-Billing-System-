# 🎨 UI / UX DESIGN RULES
## TATA GST Billing App — Visual & Interaction Standards

---

## 🎨 Design Identity

**App Name:** TATA GST Billing
**Design Language:** Material 3 — "Professional Retail"
**Personality:** Clean, trustworthy, fast, Indian business context
**Primary Color:** Deep Indigo `#1A237E` (conveys trust + corporate)
**Accent Color:** Amber `#FFB300` (Indian warmth + highlights)
**Error Color:** `#D32F2F`
**Success Color:** `#388E3C`

---

## 🎨 Color System

```dart
// Light Theme
primaryColor:       Color(0xFF1A237E)   // Deep Indigo
onPrimary:          Color(0xFFFFFFFF)
primaryContainer:   Color(0xFFE8EAF6)
secondary:          Color(0xFFFFB300)   // Amber
onSecondary:        Color(0xFF000000)
background:         Color(0xFFF5F5F5)   // Off-white
surface:            Color(0xFFFFFFFF)
error:              Color(0xFFD32F2F)

// Dark Theme
primaryColor:       Color(0xFF7986CB)   // Lighter indigo
background:         Color(0xFF121212)
surface:            Color(0xFF1E1E1E)
primaryContainer:   Color(0xFF1A237E)

// GST Slab Color Coding (ALWAYS use these)
gst5pct:    Color(0xFF43A047)   // Green
gst12pct:   Color(0xFF1976D2)   // Blue
gst18pct:   Color(0xFFFB8C00)   // Orange
gst28pct:   Color(0xFFE53935)   // Red
```

---

## 🔤 Typography

```dart
// Use Google Fonts — Noto Sans (excellent Devanagari/Indian support)
// Display: Poppins (headings)
// Body: Noto Sans (content, amounts)
// Mono: JetBrains Mono (invoice numbers, amounts in invoice)

displayLarge:  Poppins, 32sp, Bold
headlineMedium: Poppins, 24sp, SemiBold
titleLarge:    Poppins, 18sp, SemiBold
bodyLarge:     Noto Sans, 16sp, Regular
bodyMedium:    Noto Sans, 14sp, Regular
labelSmall:    Noto Sans, 11sp, Medium
// Currency amounts:
amountStyle:   JetBrains Mono, 16sp, Medium
```

Add to `pubspec.yaml`:
```yaml
  google_fonts: ^6.2.1
```

---

## 📐 Spacing & Dimensions

```dart
// Spacing Scale (8dp grid)
kSpaceXS:   4.0
kSpaceSM:   8.0
kSpaceMD:  16.0
kSpaceLG:  24.0
kSpaceXL:  32.0
kSpaceXXL: 48.0

// Border Radius
kRadiusSM:  8.0
kRadiusMD: 12.0
kRadiusLG: 16.0
kRadiusXL: 24.0

// Card Elevation
kElevationSM: 1.0
kElevationMD: 3.0
kElevationLG: 6.0

// Minimum Touch Target: 48x48dp (accessibility)
```

---

## 🧩 Component Design Rules

### Cards
```dart
// Standard Card
Card(
  elevation: kElevationMD,
  shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(kRadiusMD),
  ),
  // Always use card, never raw Container for data surfaces
)
```

### Buttons
- Primary action: `FilledButton` (e.g., Generate Invoice, Save)
- Secondary action: `OutlinedButton` (e.g., Clear Cart)
- Destructive: `TextButton` with `errorColor` (e.g., Delete)
- FAB: Only one FAB per screen
- All buttons must have `48dp` minimum height

### Input Fields
```dart
InputDecoration(
  border: OutlineInputBorder(
    borderRadius: BorderRadius.circular(kRadiusSM),
  ),
  filled: true,
  fillColor: theme.colorScheme.surfaceVariant,
  // Always include labelText AND hintText
  // Always show prefixIcon
)
```

### GST Badge
```dart
// Color-coded chip showing GST %
// Small, rounded pill shape
// Always visible on product cards and cart items
Container(
  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
  decoration: BoxDecoration(
    color: gstColor.withOpacity(0.15),
    border: Border.all(color: gstColor),
    borderRadius: BorderRadius.circular(20),
  ),
  child: Text('18% GST', style: TextStyle(color: gstColor, fontSize: 11)),
)
```

### Amount Display
- All rupee amounts: `₹ 1,234.56` format (never `Rs.`)
- Use `intl` package: `NumberFormat.currency(locale: 'en_IN', symbol: '₹')`
- Grand Total: Always **bold**, slightly larger font
- Tax amounts: Secondary color, slightly smaller

### Quantity Stepper
```dart
// Row with: [-] [quantity text] [+]
// Min quantity: 1 (never allow 0 or negative via stepper)
// Use IconButton, not raw GestureDetector
```

---

## 📱 Screen-Specific UI Rules

### Dashboard
- 4 summary cards in 2×2 grid (Sales Today, Tax Collected, Invoices, Products)
- Each card: icon + label + value + % change vs yesterday
- Revenue chart below: 7-day bar chart
- Recent transactions: `ListTile` with invoice number, customer, amount, time

### Billing Screen
- **Split layout on tablet**: Left = product catalog, Right = cart + summary
- **Phone layout**: Bottom sheet or tab for cart
- Search bar always at top, sticky
- Cart items: swipe-to-delete with confirmation
- Bill summary panel: sticky at bottom, always visible
- `Generate Invoice` button: full-width `FilledButton` with invoice icon
- Show item count badge on cart icon

### Product Cards (Quick Grid)
- 2-column grid on phone, 3-column on tablet
- Each card: product name (truncated 2 lines), price, GST badge, add (+) button
- Tap card = add 1 to cart, long-press = open product detail

### Invoice Preview
- White background (even in dark mode — it's a document)
- Company logo at top right
- Clear visual separation between sections using dividers
- Use `Table` widget for items table
- CGST and SGST columns always present, never hidden

### History Screen
- Group invoices by date (use `StickyHeader` or manual section headers)
- Each tile: Invoice No | Customer | Grand Total | Time | Status dot
- Swipe actions: View | Delete
- Pull to refresh

---

## 🎬 Animation Rules

### Standard Transitions
```dart
// Page transitions: Fade + Slide (300ms)
CustomTransitionPage(
  transitionDuration: Duration(milliseconds: 300),
  child: screen,
  transitionsBuilder: (ctx, anim, _, child) =>
    FadeTransition(opacity: anim,
      child: SlideTransition(
        position: Tween(begin: Offset(0.05, 0), end: Offset.zero).animate(anim),
        child: child,
      )
    ),
)
```

### Micro-interactions
- Cart add: item "flies" to cart icon (simple scale + fade out)
- Total update: number animates with `AnimatedSwitcher` (300ms)
- Bill summary amounts: slide up on change
- Success (invoice generated): green checkmark Lottie animation
- Loading states: use `Shimmer` from `shimmer` package

### Loading States
- **Never** show a blocking spinner for operations < 500ms
- Use `Shimmer` for list/grid loading placeholders
- Use `LinearProgressIndicator` at top for background saves

---

## 🖼️ Empty States

Every list/grid must have an empty state:
```dart
// EmptyStateWidget parameters:
icon: Icons.receipt_long_outlined
title: 'No Invoices Yet'
subtitle: 'Generate your first bill to see it here'
actionLabel: 'Create Bill'    // optional CTA button
onAction: () => ...
```

---

## ♿ Accessibility Rules

- All interactive widgets: `Semantics` label
- Color must never be the ONLY indicator of information (add text/icon)
- Minimum contrast ratio: 4.5:1 for body text, 3:1 for large text
- All amounts readable by screen reader
- Support system font scaling (`textScaleFactor`)

---

## 🌙 Dark Mode Rules

- Never hardcode `Colors.white` or `Colors.black` — use `theme.colorScheme.*`
- Test every screen in both themes before marking complete
- Invoice preview screen stays white regardless of theme (it's a printed document)
- Chart colors must have sufficient contrast in both themes

---

## 📄 PDF Invoice Design Rules

The PDF invoice must look like a **professional Indian GST invoice**:

```
┌─────────────────────────────────────────────┐
│  [LOGO]    TATA RETAIL SOLUTIONS             │
│            GSTIN: 27AABCT1332L1ZG            │
│            Address, City, PIN                │
├─────────────────────────────────────────────┤
│  TAX INVOICE                                 │
│  Invoice No: INV-20241215-0042               │
│  Date: 15 Dec 2024, 3:45 PM                  │
│  Customer: John Doe | +91 98765 43210        │
├──────┬──────────┬─────┬──────┬──────┬───────┤
│  #   │ Item     │ Qty │Rate  │ GST% │ Total │
├──────┼──────────┼─────┼──────┼──────┼───────┤
│  1   │ Product  │  2  │₹500  │  18% │₹1180  │
│      │          │     │CGST  │  9%  │  ₹90  │
│      │          │     │SGST  │  9%  │  ₹90  │
├──────┴──────────┴─────┴──────┴──────┴───────┤
│                        Subtotal:    ₹1000.00 │
│                        CGST (9%):     ₹90.00 │
│                        SGST (9%):     ₹90.00 │
│                    Grand Total:    ₹1180.00  │
├─────────────────────────────────────────────┤
│ Amount in Words: Rupees One Thousand One     │
│ Hundred and Eighty Only                      │
├─────────────────────────────────────────────┤
│    Thank you for shopping with us!           │
│    This is a computer-generated invoice.     │
└─────────────────────────────────────────────┘
```

PDF Rules:
- Page size: A4
- Font: Helvetica (built-in pdf package font, no external font needed)
- Colors: Black text, light grey table header background, company primary color for header strip
- CGST + SGST must be on **separate rows** per item
- Amounts: Right-aligned
- Grand Total: Bold, slightly larger

---

## ❌ UI Anti-Patterns

- ❌ Never use `Scaffold` without `AppBar` (except splash/invoice preview)
- ❌ Never overflow text — always `TextOverflow.ellipsis` or `maxLines`
- ❌ Never show raw exception messages to users
- ❌ Never use `AlertDialog` for success states — use `SnackBar`
- ❌ Never put more than 2 actions in a `SnackBar`
- ❌ Never hardcode screen sizes — use `MediaQuery` or `LayoutBuilder`
- ❌ Never use `Expanded` inside a `Column` inside a `SingleChildScrollView`
