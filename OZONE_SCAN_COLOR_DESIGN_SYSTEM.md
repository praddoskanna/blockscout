# TASK: Ozone Scan — Global Colour Design System Implementation

## 1. Objective

Apply the Ozone Chain brand colour system throughout the existing Ozone Scan blockchain explorer frontend, which is based on Blockscout.

This task is strictly a **colour theme customization task**, not a UI redesign, frontend rebuild or functionality development task.

The final application must retain the existing Blockscout UI structure and functionality while visually adopting Ozone Chain's white, lime-green and emerald-green brand identity.

## 2. References

- Blockscout reference: https://eth.blockscout.com/
- Official Ozone Chain website: https://ozonechain.io/
- Existing Ozone Scan local application.
- Attached Ozone Scan screenshot.

The existing local project is the source of truth for all components, layouts, features and functionality.

Use Ozone Chain as the colour identity reference only.

Do not copy additional features or layouts from the Ethereum Blockscout website.

## 3. Initial codebase analysis

Before making any modifications:

- Identify the installed Blockscout frontend version.
- Identify the existing UI framework and styling architecture.
- Locate global theme files, colour palettes, semantic tokens, CSS variables and component-level colour definitions.
- Identify the existing light and dark theme implementations, if available.
- Identify hardcoded blue, purple and cyan brand colours.
- Identify chart-specific colour configurations.
- Identify existing environment-based theme customization options.

Check whether the installed Blockscout version supports:

- `NEXT_PUBLIC_COLOR_THEME_OVERRIDES`
- `NEXT_PUBLIC_HOMEPAGE_HERO_BANNER_CONFIG`
- `NEXT_PUBLIC_COLOR_THEME_DEFAULT`
- Existing Chakra UI theme configurations or equivalent design tokens.

Use only options supported by the installed version. Do not assume that the latest upstream Blockscout configuration matches this local project.

Prefer the existing native theme architecture over unnecessary custom CSS overrides.

Do not upgrade or replace the existing frontend framework.

## 4. Ozone Chain brand colour palette

Implement the following proposed brand palette.

### Primary brand colour scale

- Green 50: #F3FAF4
- Green 100: #E6F7DF
- Green 200: #DDF8D3
- Green 300: #B3E99A
- Green 400: #85DC52
- Green 500: #61CE22
- Green 600: #3CAA1C
- Green 700: #268A17
- Green 800: #176B12
- Green 900: #124E10
- Green 950: #0B3009

### Accent colours

- Electric lime: #B6ED00
- Brand lime: #91D82A
- Soft green: #DDF8D3

Electric lime is primarily a decorative accent. Do not use bright lime for small text on white backgrounds or as a button background with unreadable white text.

### Neutral colours

- Page background: #FFFFFF
- Sidebar background: #FFFFFF
- Card background: #F6F8F6
- Subtle surface: #F3FAF4
- Hover surface: #EDF6EA
- Primary text: #101810
- Secondary text: #59665B
- Muted text: #69766B
- Border: #DEE7DD
- Strong interactive border: #91AE89
- Divider: #E7EDE6

### Interactive colours

- Primary action background: #268A17
- Primary action hover: #176B12
- Primary action pressed: #124E10
- Primary action text: #FFFFFF
- Secondary action background: #E6F7DF
- Secondary action text: #176B12
- Link colour: #176B12
- Link hover: #124E10
- Active navigation background: #E6F7DF
- Active navigation text: #176B12
- Focus indicator: #268A17

### Semantic status colours

Success:

- Text: #16803C
- Background: #EAF8EE

Error / Failed:

- Text: #DC2626
- Background: #FEE2E2

Warning / Pending:

- Text: #B45309
- Background: #FFF4DB

Information:

- Text: #2563EB
- Background: #EFF6FF

Disabled:

- Text: #9CA69D
- Background: #F0F3F0

Preserve existing semantic distinctions. Do not globally replace all red, yellow, orange, blue or purple values without understanding their functional purpose.

## 5. Global design token architecture

Implement the Ozone palette through the project's existing theme system.

Create or update centralized colour tokens for:

- Brand primary
- Brand accent
- Page background
- Surface background
- Elevated surface
- Muted surface
- Primary text
- Secondary text
- Muted text
- Link
- Link hover
- Border
- Divider
- Focus ring
- Selected state
- Hover state
- Pressed state
- Disabled state
- Success
- Warning
- Error
- Information
- Chart series
- Chart gradient
- Skeleton loading

Reuse existing token names and theme interfaces wherever possible.

Avoid duplicating hexadecimal values across individual components.

Do not create a second parallel design system if the project already provides one.

Do not use broad CSS filters, global colour replacement scripts or excessive `!important` overrides.

## 6. Homepage hero banner

Replace the existing purple-to-blue hero banner gradient with an Ozone green gradient.

Recommended CSS gradient:

```css
linear-gradient(115deg, #176B12 0%, #268A17 45%, #91D82A 100%)
```

Requirements:

- Preserve existing banner dimensions.
- Preserve existing border radius.
- Preserve heading position and typography.
- Preserve search field size and position.
- Preserve existing responsive behaviour.
- Keep the search field white in light mode.
- Apply green focus and hover states.
- Maintain accessible text contrast across the gradient.
- Adjust gradient stops or foreground colours if necessary to achieve sufficient contrast.

Do not add background illustrations, logos, decorative images or new elements.

All image assets will be updated manually later.

## 7. Global component colour customization

Apply the colour system consistently to all existing components throughout the project.

### Navigation

- Sidebar
- Top navigation bar
- Sidebar menu icons
- Active navigation states
- Hover states
- Expanded and collapsed menu states
- Submenus
- Dropdown menus
- Settings menu
- Mobile navigation
- Breadcrumbs

Retain existing icons and menu structure.

Only update theme-controlled icon colours where appropriate.

### Data display components

- Statistics cards
- Latest blocks
- Latest transactions
- Transaction hash links
- Wallet address links
- Block number links
- Token links
- Tables
- Table headers
- Row hover states
- Table borders
- Dividers
- Data labels
- Metadata
- Tooltips
- Copy-to-clipboard controls
- Badges
- Status indicators
- Network utilization indicators

Maintain white and near-white surfaces. Green should be used selectively for brand interactions and emphasis.

### Form and interactive components

- Primary buttons
- Secondary buttons
- Outline buttons
- Icon buttons
- Input fields
- Search fields
- Select inputs
- Checkboxes
- Radio buttons
- Switches
- Tabs
- Pagination
- Filters
- Dropdowns
- Dialogs
- Modals
- Popovers
- Drawers
- Notifications
- Toast messages
- Loading indicators
- Skeleton components

Update default, hover, active, focused, selected, disabled and loading colour states.

Preserve all existing component sizes, spacing and behaviour.

## 8. Charts and statistics

Replace the existing primary blue and purple chart branding with Ozone green.

Recommended single-series chart tokens:

- Primary chart line: #268A17
- Chart point: #268A17
- Chart hover point: #176B12
- Gradient start: rgba(97, 206, 34, 0.25)
- Gradient end: rgba(97, 206, 34, 0.00)
- Gridlines: #E7EDE6
- Axis labels: #59665B
- Tooltip background: #FFFFFF
- Tooltip text: #101810

Apply to the daily transactions chart and all relevant charts in the existing Charts & Stats module.

For multi-series charts, preserve distinct and accessible series colours so different datasets remain distinguishable.

Do not modify:

- Chart type
- Chart dimensions
- Chart data
- Axis values
- Chart calculations
- Chart animations
- Tooltip functionality
- API data sources

## 9. Project-wide page coverage

This theme change must not be limited to the homepage.

Apply the colour system to every existing page and module, including where available:

- Explorer homepage
- Blocks listing
- Block details
- Transactions listing
- Transaction details
- Internal transactions
- Pending transactions
- Address details
- Wallet information
- Token listings
- Token details
- Token transfers
- Token holders
- NFT pages
- Smart contract pages
- Contract read/write interfaces
- Contract verification pages
- Charts and statistics
- Search results
- API documentation UI
- Account pages
- Settings pages
- Error pages
- Empty states
- Loading states
- Mobile and tablet views

Only customize modules that already exist and are enabled in the local project.

Do not introduce missing modules or additional features.

## 10. Existing dark mode and other colour modes

If the application already supports dark, dim or midnight modes, preserve those modes and their switching functionality.

Adapt brand-related interactive colours to Ozone green without converting dark surfaces into bright green.

Recommended dark-mode values, where applicable:

- Page background: #0C110D
- Surface: #141C15
- Elevated surface: #1C271E
- Border: #2C3B2D
- Primary text: #F2F7F2
- Secondary text: #A7B8A8
- Brand accent: #85DC52
- Link: #91E465
- Hover surface: #213323
- Selected surface: #263D24

Ensure sufficient contrast for all existing controls and text.

Do not introduce a new dark mode if one does not already exist.

Preserve the current default colour mode and user preference behaviour.

## 11. Images and icons — strict instructions

All existing images and logos must remain untouched.

The design team will manually replace:

- Main Ozone logo
- Collapsed sidebar brand icon
- Favicon
- Banner images
- Promotional illustrations
- Other brand-related graphical assets

Do not:

- Generate images.
- Download new stock images.
- Replace image assets.
- Recolour raster images.
- Replace logos.
- Change existing icon libraries.
- Redraw existing icons.
- Modify token logos.
- Modify wallet identicons or address avatars.
- Modify third-party brand assets.

Existing functional icons must remain identical in shape, size and position.

Only change their theme-controlled foreground colour where required.

## 12. Strict scope restrictions

This is a colour-only customization task.

DO NOT change:

- Page layouts
- Component hierarchy
- Existing typography or fonts
- Font sizes
- Font weights
- Spacing
- Margins or padding
- Border widths
- Border radius
- Component dimensions
- Navigation structure
- Responsive breakpoints
- Existing animations
- Text content
- Icons or image assets
- Routes
- Application features
- Backend logic
- API endpoints
- Blockchain configuration
- Smart contract functionality
- Database configuration
- Authentication logic
- Wallet connection behaviour
- Transaction processing
- Existing numerical values or live data

Do not rebuild the application.

Do not refactor unrelated code.

Do not install unnecessary dependencies.

Do not modify or remove required Blockscout attribution.

Keep the implementation minimal, maintainable and compatible with the existing project.

## 13. Implementation workflow

Phase 1 — Analyse:

Inspect the current frontend theme architecture and identify the minimum set of files requiring changes.

Provide a concise implementation plan, including the theme strategy, affected files and expected visual impact.

Phase 2 — Global theme implementation:

Apply centralized Ozone colour tokens and connect them to the existing component theme system.

Phase 3 — Component coverage:

Update remaining brand-specific colours that are not controlled by the global theme.

Phase 4 — Verification:

Review all enabled pages and existing colour modes.

Check for remaining default Blockscout brand colours while excluding functional semantic colours and external assets.

Phase 5 — Final testing:

Run the project's existing relevant build, lint, type-check and test commands.

Do not modify unrelated tests or functionality to force a passing result.

## 14. Acceptance criteria

The task is complete only when:

- Ozone green is the consistent primary brand colour throughout the application.
- The existing homepage hero gradient is converted to the Ozone theme.
- All enabled pages follow the centralized colour system.
- Links, buttons, navigation states and charts use the correct brand colours.
- Semantic success, failed and warning colours remain distinguishable.
- Existing typography, layout and components remain unchanged.
- Existing images, logos and icons are preserved.
- Desktop, tablet and mobile layouts remain unchanged.
- Existing light and dark modes continue to function.
- Normal text meets WCAG AA contrast requirements, including 4.5:1 for normal text and 3:1 for large text.
- Existing blockchain data and functionality remain unchanged.
- Relevant build and existing tests pass.

## 15. Final deliverables

Provide:

1. Summary of the implemented colour design system.
2. List of modified files.
3. Location of the centralized theme tokens.
4. Before-and-after screenshots of representative existing pages.
5. Relevant build and test results.
6. List of existing image asset paths and branding configuration locations for manual replacement by the design team.
7. Any unresolved limitations or remaining colour inconsistencies.

Do not deploy to production without approval.

Start with the codebase analysis and present the implementation plan before modifying any files.
