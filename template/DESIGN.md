# Design rules

Concrete token values live in the stylesheet/token entry (`<frontend/src/styles/tokens.css>`, Tailwind `@theme` block, or `<tokens.ts>`); this file only records usage rules.

## Colors

| token | used for |
| --- | --- |
| `primary` | primary buttons, links, selected states |
| `danger` | deletion, error messages |
| `text-muted` | secondary text, never body copy |

Text-to-background contrast is at least 4.5:1.

## Type and spacing

- Type scale: <e.g. 12/14/16/20/24>; body text <14 or 16>
- Spacing comes in multiples of 4 only: <4/8/12/16/24/32>

## Component states

Every interactive component has: default, hover, focus (a keyboard-visible focus ring), disabled, loading.

## Page states

Every data page handles: loading, empty, error, and normal.

## Responsive

Breakpoints: <e.g. 640 / 1024>, mobile first.

## Accessibility

- Icon-only buttons must carry an `aria-label`
- Form controls must have an associated label
- Every action is reachable with the keyboard alone
