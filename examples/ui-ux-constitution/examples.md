# UI/UX Constitution - Real World Examples

## 📖 Purpose
This file contains **real working examples** that demonstrate the UI/UX Constitution in action.

## ✅ PERFECT Example: Notes.jsx

**Location:** `app/empa/src/pages/Notes.jsx`

This is the **correct implementation** to follow:

```tsx
import { BackButton } from "@/components/BackButton";
import { StickyNote, Plus } from "lucide-preact";
import { useSignal } from "@preact/signals";
import { useEffect } from "preact/hooks";

export function Notes() {
    const notes = useSignal([]);

    useEffect(() => {
        try {
            const stored = localStorage.getItem("empa_notes");
            if (stored) {
                notes.value = JSON.parse(stored);
            }
        } catch (e) {
            console.error("Failed to load notes:", e);
        }
    }, []);

    const formatDate = (timestamp) => {
        const date = new Date(timestamp);
        return date.toLocaleString("vi-VN", {
            hour: "2-digit",
            minute: "2-digit",
            day: "2-digit",
            month: "2-digit",
            year: "numeric",
        });
    };

    return (
        // ✅ CORRECT: App wrapper with gradient theme
        <div className="min-h-screen bg-gradient-theme p-6 pt-12 pb-32">
            <BackButton />

            {/* ✅ CORRECT: Max-width container with animation */}
            <div className="max-w-4xl mx-auto space-y-6 animate-slide-in-up">
                
                {/* Header Section */}
                <div className="flex items-center justify-between mb-8">
                    <div>
                        {/* ✅ CORRECT: Gradient header for titles */}
                        <h2 className="text-3xl font-bold text-gradient-header">
                            Sổ Tay Ghi Chú
                        </h2>
                        {/* ✅ CORRECT: Secondary text for subtitle */}
                        <p className="text-theme-secondary mt-1">
                            Những việc cần nhớ
                        </p>
                    </div>
                    
                    {/* ✅ CORRECT: Amber button for primary action */}
                    <button className="w-14 h-14 bg-amber-500 rounded-full text-white shadow-lg flex items-center justify-center hover:bg-amber-600 transition-colors active:scale-95">
                        <Plus className="w-7 h-7" />
                    </button>
                </div>

                {/* Content Grid */}
                <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
                    {notes.value.length === 0 && (
                        <div className="col-span-full text-center py-20 text-theme-secondary">
                            <StickyNote className="w-16 h-16 mx-auto mb-4 opacity-20" />
                            <p className="text-xl">Chưa có ghi chú nào</p>
                            <p className="text-sm mt-2">Hãy nói "Ghi chú [nội dung]" để thêm mới</p>
                        </div>
                    )}
                    
                    {notes.value.map((note) => (
                        // ✅ CORRECT: Card theme for containers
                        <div
                            key={note.id}
                            className="card-theme rounded-3xl p-6 hover:shadow-md transition-shadow"
                        >
                            {/* ✅ CORRECT: Theme text for content */}
                            <p className="text-lg text-theme leading-relaxed mb-4">
                                {note.content}
                            </p>
                            {/* ✅ CORRECT: Secondary text for metadata */}
                            <div className="flex items-center gap-2 text-xs text-theme-secondary">
                                <StickyNote className="w-3 h-3" />
                                {formatDate(note.timestamp)}
                            </div>
                        </div>
                    ))}
                </div>
            </div>
        </div>
    );
}
```

### Why This is Perfect ✅

| Element | Class Used | Status |
|---------|-----------|--------|
| App Wrapper | `bg-gradient-theme` | ✅ Correct |
| Container | `card-theme` | ✅ Correct |
| Title | `text-gradient-header` | ✅ Correct |
| Body Text | `text-theme` | ✅ Correct |
| Secondary Text | `text-theme-secondary` | ✅ Correct |
| Button | `bg-amber-500 text-white` | ✅ Correct |
| Animation | `animate-slide-in-up` | ✅ Correct |
| Rounded Corners | `rounded-3xl` | ✅ Correct |
| No Hardcoded Colors | None | ✅ Correct |

---

## ❌ WRONG Pattern (What NOT to do)

**Example:** `empa_v2/pages/NotesPage.tsx` (old version)

```tsx
// ❌ INCORRECT - Uses hardcoded colors
export function NotesPage() {
  return (
    <div className="max-w-4xl mx-auto p-6 space-y-6">
      <h2 className="text-3xl font-bold text-slate-800">Title</h2>
      <p className="text-slate-500">Subtitle</p>
      
      <Card className="bg-white border-amber-100">
        <p className="text-lg text-slate-800">Content</p>
      </Card>
    </div>
  );
}
```

### What's Wrong ❌

| Issue | Code | Should Be |
|-------|------|-----------|
| Hardcoded Title | `text-slate-800` | `text-gradient-header` |
| Hardcoded Subtitle | `text-slate-500` | `text-theme-secondary` |
| Hardcoded Body | `text-slate-800` | `text-theme` |
| White Background | `bg-white` | `card-theme` |
| Missing Structure | No wrapper | `bg-gradient-theme` |

---

## 📋 Quick Reference

### Required Classes for ALL Pages

```tsx
// App Wrapper
<div className="min-h-screen bg-gradient-theme p-6 pt-12 pb-32">
  
  // Main Container
  <div className="max-w-4xl mx-auto space-y-6 animate-slide-in-up">
    
    // Header
    <div>
      <h1 className="text-3xl font-bold text-gradient-header">Title</h1>
      <p className="text-theme-secondary">Subtitle</p>
    </div>
    
    // Cards/Content
    <div className="card-theme rounded-3xl p-6 shadow-sm hover:shadow-md transition-shadow">
      <p className="text-theme">Body text</p>
      <p className="text-theme-secondary">Secondary info</p>
    </div>
  </div>
</div>
```

### Forbidden Colors ❌

```tsx
// NEVER USE THESE:
bg-white, bg-black, #FFFFFF, #000000
text-slate-800, text-slate-700, text-gray-900, text-white (except buttons)
border-gray-200, border-slate-200
```

### Required Theme Classes ✅

```tsx
// ALWAYS USE THESE:
bg-gradient-theme       // App background
card-theme             // Card backgrounds
text-gradient-header   // Titles
text-theme             // Body text
text-theme-secondary   // Subtitles/metadata
bg-amber-500           // Primary buttons
border-theme           // Borders
```

---

## 🎯 Usage

When creating new components:
1. Study the Notes.jsx pattern above
2. Copy the required classes structure
3. Avoid all hardcoded colors
4. Use theme variables only

---

**Last Updated:** 2026-03-28  
**Shared By:** Both `.kiro/skills/` and `.qoder/skills/` reference this file
