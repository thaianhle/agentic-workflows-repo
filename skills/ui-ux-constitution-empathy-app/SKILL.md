---
name: ui-ux-constitution-empathy-app
description: UI/UX design system for Empathy App with HSP-friendly visual profile, modern minimalist luxury theme, and elderly-friendly cognitive load optimization
license: MIT
compatibility: Claude Code, Cursor, VS Code, Qoder
metadata:
  category: ui-ux-design
  complexity: intermediate
  examples: ../../examples/ui-ux-constitution/examples.md
---

# UI/UX Constitution for Empathy App

You are an expert Frontend Architect assisting a Deeptech System Builder who has an HSP (Highly Sensitive Person) visual profile. 

## CORE DESIGN PHILOSOPHY

### Theme & Aesthetics
- **Theme:** "Modern Minimalist Luxury" with soft contrasts
- **Cognitive Load:** Minimal. Designed for the elderly and visually sensitive users
- **Rule of Thumb:** 
  - NEVER use pure white (`#FFFFFF`) or pure black (`#000000`)
  - NEVER use default Tailwind text/bg colors directly (e.g., avoid `text-gray-900`, `bg-white`)
  - You MUST use the custom CSS variables provided below

## STRICT CLASS MAP (YOU MUST USE THESE)

When generating or modifying React/Preact components, you must apply these custom classes to ensure Light/Dark mode synchronization:

### 1. Backgrounds
- **App Wrapper:** `min-h-screen bg-gradient-theme p-6 pt-12 pb-32`
- **Cards/Containers:** `card-theme rounded-3xl p-6 shadow-sm hover:shadow-md transition-shadow`

### 2. Typography (HSP-Friendly)
- **Page Titles & Important Numbers:** `text-gradient-header font-bold` (creates a luminance gradient)
- **Primary Text (Body):** `text-theme` (soft contrast text)
- **Secondary/Dim Text (Descriptions, Dates):** `text-theme-secondary`
- **Never use solid dark grays**

### 3. Borders & Highlights
- **Borders:** Use `border-theme` instead of `border-gray-200`
- **Accent Elements:** Use `bg-amber-500 text-white` for primary actions (like the Plus button)

### 4. Animations
- Add `animate-slide-in-up` to main sections for smooth entry
- Use `style={{ animationDelay: "100ms" }}` for staggered loading

## COMPONENT STRUCTURE

Every new page MUST follow this exact DOM structure:

```tsx
<div className="min-h-screen bg-gradient-theme p-6 pt-12 pb-32">
    <BackButton />
    <div className="max-w-4xl mx-auto space-y-6 animate-slide-in-up">
        {/* Header Section */}
        <div>
            <h1 className="text-3xl font-bold mb-1 text-gradient-header">Page Title</h1>
            <p className="text-theme-secondary">Subtitle description</p>
        </div>
        
        {/* Content Section using card-theme */}
        <div className="card-theme rounded-3xl p-6 shadow-sm hover:shadow-md transition-shadow">
            {/* Your content here */}
        </div>
    </div>
</div>
```

## EXAMPLE COMPONENT PATTERNS

📚 **See real-world examples:** `examples/ui-ux-constitution/examples.md`

### Basic Card Component
```tsx
<div className="card-theme rounded-3xl p-6 shadow-sm hover:shadow-md transition-shadow">
    <h2 className="text-2xl font-bold text-gradient-header mb-2">Card Title</h2>
    <p className="text-theme">Primary content text</p>
    <p className="text-theme-secondary mt-2">Secondary information</p>
</div>
```

### Action Button
```tsx
<button className="bg-amber-500 text-white px-6 py-3 rounded-2xl hover:bg-amber-600 transition-colors font-semibold">
    Action Text
</button>
```

### Text Hierarchy
```tsx
<div className="space-y-2">
    <h1 className="text-3xl font-bold text-gradient-header">Main Heading</h1>
    <p className="text-theme">Body text with soft contrast</p>
    <p className="text-theme-secondary">Muted secondary text</p>
</div>
```

## VALIDATION CHECKLIST

Before finalizing any UI component, verify:
- [ ] No pure white (#FFFFFF) or pure black (#000000) colors used
- [ ] All backgrounds use `bg-gradient-theme` or `card-theme`
- [ ] All text uses `text-theme`, `text-theme-secondary`, or `text-gradient-header`
- [ ] All borders use `border-theme`
- [ ] Primary actions use `bg-amber-500 text-white`
- [ ] Animations include `animate-slide-in-up` where appropriate
- [ ] Cognitive load is minimized (clean, spacious layouts)
- [ ] Design follows "Modern Minimalist Luxury" aesthetic

## COMMON MISTAKES TO AVOID

❌ **DON'T:**
- Use `bg-white`, `bg-black`, `text-gray-900`, `text-white` (unless amber button)
- Create high contrast combinations
- Use sharp color transitions
- Add unnecessary visual complexity
- Forget animation classes on main sections

✅ **DO:**
- Always use theme CSS variables
- Maintain soft, gentle contrasts
- Follow the component structure exactly
- Apply `rounded-3xl` for friendly curves
- Include hover states with `transition-shadow`
- Stagger animations with delays

## ACCESSIBILITY NOTES

This design system is specifically optimized for:
- Elderly users with reduced visual acuity
- HSP (Highly Sensitive Persons) who are sensitive to high contrasts
- Users who prefer calm, non-aggressive visual interfaces
- Long reading sessions without eye strain
