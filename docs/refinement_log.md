# KetoConverter - 10-Step Iterative Refinement Log

Per your request, I have paused construction to rigorously critique and improve the plan 10 times.

## Round 1: OCR Robustness
*   **Critique**: Simple Regex parsing fails on natural language (e.g., "1 large egg", "salt to taste").
*   **Improvement**: Introduce `IngredientNormalizer` with NLP (Natural Language) tagging to identify Unit, Quantity, and Ingredient Name more reliably. Handle fractions (½) and text-numbers ("one").

## Round 2: Visual Aesthetics ("Wow Factor")
*   **Critique**: Standard lists are functional but not "premium".
*   **Improvement**: Adopt a **Card-based Glassmorphism UI**.
    *   Recipes displayed as "Recipe Cards" with hero images.
    *   Detail view uses a floating sheet over a blurred background.
    *   **Action**: Add `DesignSystem` file with custom gradients (Mint to Teal) and blurred material styles.

## Round 3: Substitution Chemistry
*   **Critique**: 1:1 swaps ruin baking (e.g., Coconut flour sucks moisture).
*   **Improvement**: Upgrade `SubstitutionEngine` to support **Molecular Rules**.
    *   *Rule*: If `Coconut Flour` is used, trigger alert: "Add 1 extra egg per 1/2 cup".
    *   *Rule*: If swapping Sugar for Erythritol, suggest "Powdered" for frostings to avoid grit.

## Round 4: macOS Native Power
*   **Critique**: iPad apps on Mac feel clunky.
*   **Improvement**: Add first-class **Drag & Drop** support.
    *   User can drag a PDF or Image from Desktop directly into the App Window to trigger instant ingestion.
    *   Add **Menu Bar App** helper for quick clipboard conversion.

## Round 5: "Cookbook Quality" PDF Export
*   **Critique**: Standard `PDFKit` dumps often look like office docs.
*   **Improvement**: Implement **HTML-Template Rendering**.
    *   Create a beautiful HTML/CSS template (resembling a high-end cookbook).
    *   Inject recipe data into HTML, then render to PDF.
    *   Include QR code on PDF linking back to App/Website.

## Round 6: Smart Scaling Logic
*   **Critique**: Scaling "1 egg" by 1.5x results in "1.5 eggs", which is impossible to measure.
*   **Improvement**: Implement **Smart Rounding**.
    *   Round eggs to nearest whole integer.
    *   Convert units dynamically (e.g., if > 4 tbsp, convert to 1/4 cup).

## Round 7: Gamification & Stats
*   **Critique**: App is just a utility, lacks stickiness.
*   **Improvement**: Add **"Carb Counter" Dashboard**.
    *   Track "Total Carbs Saved" by using the app vs original recipes.
    *   "You've saved 5kg of sugar this year!"
    *   Visual charts in Profile view.

## Round 8: Organizational Features
*   **Critique**: 100 recipes becomes a mess.
*   **Improvement**: Add **Tags & Collections**.
    *   Auto-tagging based on ingredients ("Dairy-Free", "Nut-Free").
    *   User-defined folders: "Christmas Dinner", "Weekly Prep".

## Round 9: Onboarding Experience
*   **Critique**: Empty state (0 recipes) is discouraging.
*   **Improvement**: **Pre-load 3-5 "Gold Standard" Keto Recipes**.
    *   Demonstrates the app's potential immediately.
    *   Include a "Tutorial Recipe" that guides the user through editing/scaling.

## Round 10: Monetization & Privacy
*   **Critique**: No clear path to sustainability or privacy assurance.
*   **Improvement**: 
    *   **Privacy**: Advertise "100% On-Device OCR". No images sent to cloud.
    *   **Future-Proofing**: Structure code for "Pro" features (Unlimited PDF exports? Cloud Sync?).

---
**Result**: The Implementation Plan has been updated to reflect these 10 comprehensive improvements.
