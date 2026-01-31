# KetoConverter - Ultimate Implementation Plan

## Goal
Build the premier Recipe Conversion platform for iOS and macOS. Unifying advanced OCR, molecular-level food substitution logic, and stunning "Cookbook Quality" export into a premium, privacy-focused application.

> [!NOTE]
> **Refined 10x**: This plan incorporates 10 rounds of iterative improvements including Chemistry Logic, HTML-PDF generation, and Smart Scaling.

## Architecture
- **Stack**: SwiftUI, SwiftData, Vision, WebKit (for PDF generation).
- **Core Principle**: "Beautiful Utility" - Glassmorphism UI + Hardcore Logic.
- **Privacy**: 100% On-Device processing.

## 1. The "Kitchen Chemistry" Engine
Instead of simple text swapping, we treat recipes as chemical formulas.
- **IngredientNormalizer**: Uses `NSLinguisticTagger` to parse "1 cup warm milk" -> `qty: 1, unit: cup, item: milk, temp: warm`.
- **SubstitutionRules**:
    - *Moisture Balancing*: "If Coconut Flour used, increase liquid by 20%".
    - *Texture Matching*: "If replacing Sugar in 'Cookie', suggest Brown Erythritol for chewiness".
- **Smart Scaling**: Rounds `1.5 eggs` -> `2 eggs` (with slight dry ingredient reduction) or prompts user.

## 2. Visual Experience (Apple Design Award Aspirations)
- **Fluid Layouts**: Masonry grid for recipe gallery.
- **Adaptive Colors**: Extract dominant colors from recipe photos to theme the UI for that specific recipe.
- **Interactive Edit**: "Drag" ingredients to reorder. Swipe to delete.

## 3. Platform Specifics
### iOS
- **Scan Action**: Floating Action Button (FAB) opens Camera instantly.
- **Haptics**: Critical for "Scaling" knob rotation.

### macOS
- **Drop Zone**: Entire window accepts dragged PDF/Images.
- **Menu Bar**: "Paste from Clipboard" helper.

## 4. Proposed Modules

### [Services]
- `OCRService`: Vision-based text extraction.
- `NLPParser`: Natural Language Processor for ingredients.
- `ChemistryEngine`: Handles substitutions and reactive ingredient adjustments.
- `PDFComposer`: HTML+CSS renderer for pixel-perfect PDF export.

### [Data Models]
- `Recipe`: Enhanced with `tags`, `prepTime`, `cookTime`, `carbsSaved`.
- `userStats`: Tracks total conversions and "Health Impact".

## 5. Implementation Roadmap
1.  **Core Logic Refactor**: Upgrade `RecipeParser` to use NLP (Round 1).
2.  **UI Overhaul**: Implement `GlassCard` and `ParallaxHeader` components (Round 2).
3.  **Chemistry Engine**: Build the `SubstitutionRule` system (Round 3).
4.  **Mac Integration**: Add Drag & Drop delegates (Round 4).
5.  **Export Engine**: create `Theme.css` and `RecipeTemplate.html` (Round 5).

## Verification Plan
### Automated Tests
- **Chemistry Test**: Verify `Coconut Flour` triggers `Liquid+=20%`.
- **Parser Test**: "1 pinch of salt" -> `qty: 0.1, unit: tsp`.
### Manual Verification
- **Aesthetic Check**: Verify "Adaptive Coloring" works on dark/light mode.
- **End-to-End**: Drag PDF -> OCR -> Edit -> Scale -> Export PDF.
